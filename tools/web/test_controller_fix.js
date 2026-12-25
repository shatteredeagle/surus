// Run with: node --test tools/web/
'use strict';
const test = require('node:test');
const assert = require('node:assert');
const { needsFix, toStandard } = require('./controller_fix.js');

const WATERFOX = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:140.0) Gecko/20100101 Firefox/140.0';
const SAFARI = 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/605.1.15 Version/18.0 Safari/605.1.15';
const REST = 9 / 7; // what the D-pad reports when it is not pressed

function pad(axes, pressed = [], id = '2dc8-301b-8BitDo Ultimate 2C') {
	const buttons = Array.from({ length: 15 }, (_, i) => ({ value: pressed.includes(i) ? 1 : 0 }));
	return { id, index: 0, connected: true, mapping: '', axes: [REST, 0, 0, 0, 0, -1, -1].map((v, i) => axes[i] ?? v), buttons };
}
const on = (p, moved = new Set()) => toStandard(p, moved).buttons.flatMap((b, i) => (b.value > 0.5 ? [i] : []));

test('sticks land on the four standard axes', () => {
	assert.deepEqual(toStandard(pad({ 1: 0.1, 2: 0.2, 3: 0.3, 4: 0.4 }), new Set()).axes, [0.1, 0.2, 0.3, 0.4]);
});
test('buttons land in the standard places', () => {
	for (const [raw, standard] of [[0, 0], [1, 1], [3, 2], [4, 3], [6, 4], [7, 5], [10, 8], [11, 9], [13, 10], [14, 11], [12, 16]]) {
		assert.deepEqual(on(pad({}, [raw])), [standard]);
	}
});
test('Nintendo lettering keeps positions, not letters', () => {
	assert.deepEqual(on(pad({}, [1], '2dc8-6006-8BitDo Pro 2')), [0]);
	assert.deepEqual(on(pad({}, [3], '2dc8-6006-8BitDo Pro 2')), [3]);
});
test('D-pad works in all eight directions and at rest', () => {
	const expected = [[12], [12, 15], [15], [13, 15], [13], [13, 14], [14], [12, 14]];
	expected.forEach((want, step) => assert.deepEqual(on(pad({ 0: (2 * step) / 7 - 1 })), want));
	assert.deepEqual(on(pad({})), []);
	assert.deepEqual(on(pad({ 0: 0 })), [], 'before the first report');
});
test('triggers are released until they really move', () => {
	const moved = new Set();
	assert.equal(toStandard(pad({ 5: 0, 6: 0 }), moved).buttons[7].value, 0);
	assert.equal(toStandard(pad({ 5: 1 }), moved).buttons[7].value, 1);
	assert.equal(toStandard(pad({ 5: 0 }), moved).buttons[7].value, 0.5);
	assert.equal(toStandard(pad({ 6: 1 }), moved).buttons[6].value, 1);
});
test('leaves every other controller and browser alone', () => {
	assert.ok(needsFix(pad({}), WATERFOX));
	assert.ok(!needsFix(pad({}), SAFARI));
	assert.ok(!needsFix({ ...pad({}), mapping: 'standard' }, WATERFOX));
	assert.ok(!needsFix(pad({}, [], '045e-0b13-Xbox Wireless Controller'), WATERFOX));
	assert.ok(!needsFix(pad({}), WATERFOX.replace('Macintosh', 'Windows')));
	assert.ok(!needsFix(null, WATERFOX));
});
