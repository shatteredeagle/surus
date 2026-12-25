// Gives 8BitDo controllers the browser's standard layout in Firefox-based browsers on a Mac.
//
// Firefox translates the controllers it knows to the W3C "standard" layout. It passes others on
// raw, numbered in the order the hardware lists them. 8BitDo pads list the D-pad first, as one
// axis, so every stick arrives one place late. Godot's mappings cannot describe a D-pad that is
// an axis, so this does what Firefox does for known pads, before Godot looks.
// The button order comes from SDL's controller database (gamecontrollerdb.txt, Mac OS X).
(function (root) {
	'use strict';

	// These have Nintendo lettering, so A is on the right and X is on top.
	const NINTENDO_LETTERS = new Set(["2865", "3101", "3102", "3103", "3104", "3230", "3810", "5103", "5104", "5109", "5111", "5112", "6001", "6002", "6006", "6009", "6101", "6102", "9000", "9001", "9015", "9020"]);
	const RELEASED = { pressed: false, touched: false, value: 0 };

	function productOf(id) {
		const match = /^([0-9a-f]{1,4})-([0-9a-f]{1,4})-/i.exec(id);
		return match ? match.slice(1).map((part) => part.toLowerCase().padStart(4, '0')) : null;
	}

	function needsFix(pad, userAgent) {
		if (!pad || pad.mapping || pad.axes.length < 5) {
			return false;
		}
		if (!/Macintosh/.test(userAgent) || /AppleWebKit/.test(userAgent)) {
			return false;
		}
		const product = productOf(pad.id);
		return Boolean(product) && (product[0] === '2dc8' || /8bitdo/i.test(pad.id));
	}

	// The D-pad counts clockwise from up in eight steps, spread over -1 to 1. Anything else
	// means that it is not pressed.
	function dpad(value) {
		const step = ((value + 1) * 7) / 2;
		const near = Math.round(step);
		if (Math.abs(step - near) > 0.1 || near < 0 || near > 7) {
			return [false, false, false, false];
		}
		return [[7, 0, 1], [3, 4, 5], [5, 6, 7], [1, 2, 3]].map((steps) => steps.includes(near));
	}

	// Firefox reports 0 for an axis until it first moves, which for a trigger would mean half
	// pressed. "moved" remembers which triggers have reported something real.
	function trigger(pad, axis, button, moved) {
		const digital = pad.buttons[button] ? pad.buttons[button].value : 0;
		if (pad.axes.length <= axis) {
			return digital;
		}
		if (pad.axes[axis] !== 0) {
			moved.add(axis);
		}
		const analog = moved.has(axis) ? Math.min(Math.max((pad.axes[axis] + 1) / 2, 0), 1) : 0;
		return Math.max(analog, digital);
	}

	function toStandard(pad, moved) {
		const raw = (index) => pad.buttons[index] || RELEASED;
		const made = (value) => ({ pressed: value > 0.5, touched: value > 0, value: value });
		const swapped = NINTENDO_LETTERS.has(productOf(pad.id)[1]);
		const face = swapped ? [1, 0, 4, 3] : [0, 1, 3, 4];
		const buttons = [
			...face.map(raw), raw(6), raw(7),
			made(trigger(pad, 6, 8, moved)), made(trigger(pad, 5, 9, moved)),
			raw(10), raw(11), raw(13), raw(14),
			...dpad(pad.axes[0]).map((on) => made(on ? 1 : 0)), raw(12),
		];
		return {
			id: pad.id, index: pad.index, connected: pad.connected, timestamp: pad.timestamp,
			mapping: 'standard', axes: pad.axes.slice(1, 5), buttons: buttons,
			vibrationActuator: pad.vibrationActuator,
		};
	}

	function install(window) {
		const navigator = window.navigator;
		if (!navigator.getGamepads) {
			return;
		}
		const original = navigator.getGamepads.bind(navigator);
		const moved = new Map();
		const fix = (pad) => {
			if (!needsFix(pad, navigator.userAgent)) {
				return pad;
			}
			if (!moved.has(pad.index)) {
				moved.set(pad.index, new Set());
			}
			return toStandard(pad, moved.get(pad.index));
		};
		navigator.getGamepads = () => Array.from(original(), fix);
		// For the controller readout page, which shows both sides of the translation.
		window.surusControllerFix = {
			rawPads: original,
			isActive: (pad) => needsFix(pad, navigator.userAgent),
		};
		// Godot picks its mapping from the connection event, so that needs the same treatment.
		window.addEventListener('gamepadconnected', (event) => {
			if (!needsFix(event.gamepad, navigator.userAgent)) {
				return;
			}
			event.stopImmediatePropagation();
			const again = new window.Event('gamepadconnected');
			again.gamepad = fix(event.gamepad);
			window.dispatchEvent(again);
		});
		window.addEventListener('gamepaddisconnected', (event) => moved.delete(event.gamepad.index));
	}

	if (typeof module !== 'undefined') {
		module.exports = { needsFix, toStandard, install };
	} else {
		install(root);
	}
}(globalThis));
