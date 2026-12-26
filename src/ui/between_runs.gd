class_name BetweenRuns
extends CanvasLayer
## The screen between two hoarder runs. Banked water buys a few upgrades, then the next run
## starts. It uses Godot's own focus, so arrow keys, D-pad, stick, mouse and touch all work.

signal buy_asked(index: int)
signal redraw_asked
signal next_run_asked

const CARD := Vector2(250, 124)
const BUTTON := Vector2(250, 66)
## A thumb still on ping or a stick when the run ends must not buy or start anything.
const GUARD_SECONDS := 0.7
const DIM := Color(1, 1, 1, 0.45)

var _shop: UpgradeShop
var _offer: UpgradeOffer
var _found := Label.new()
var _bank := Label.new()
var _total := Label.new()
var _cards: Array[Button] = []
var _redraw := Button.new()
var _start := Button.new()
var _hint := Label.new()
var _guard := 0.0


func _init() -> void:
	layer = 3
	# The rest of the phase stands still while this is open.
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()


func setup(shop: UpgradeShop) -> void:
	_shop = shop
	var shade := ColorRect.new()
	shade.color = Color(0.02, 0.015, 0.01, 0.86)
	shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(shade)
	var middle := CenterContainer.new()
	middle.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(middle)
	var rows := VBoxContainer.new()
	rows.add_theme_constant_override(&"separation", 14)
	middle.add_child(rows)
	_add_label(rows, _found, 24)
	_add_label(rows, _bank, 34)
	_bank.modulate = Palette.WATER.lightened(0.35)
	_add_label(rows, _total, 15)
	_total.modulate = Color(1, 1, 1, 0.7)
	var row := _add_row(rows)
	for index: int in UpgradeOffer.COUNT:
		var card := Button.new()
		card.custom_minimum_size = CARD
		card.pressed.connect(func() -> void: buy_asked.emit(index))
		row.add_child(card)
		_cards.append(card)
	var below := _add_row(rows)
	_redraw.text = "Show three others"
	_redraw.custom_minimum_size = BUTTON
	_redraw.pressed.connect(func() -> void: redraw_asked.emit())
	below.add_child(_redraw)
	_start.text = "Start the next run"
	_start.custom_minimum_size = BUTTON
	_start.pressed.connect(func() -> void: next_run_asked.emit())
	below.add_child(_start)
	_add_label(rows, _hint, 14)
	_hint.modulate = DIM
	show_controls("")


func open(clock: RunClock, offer: UpgradeOffer) -> void:
	_offer = offer
	_found.text = "Out of energy. You brought home %d water." % floori(clock.found)
	_total.text = "Run %d   %d water gathered in this life" % [clock.runs, floori(clock.life_total)]
	_guard = GUARD_SECONDS
	show()
	refresh()


## True once a press counts.
func is_ready_for_input() -> bool:
	return visible and _guard <= 0.0


func _process(delta: float) -> void:
	if not visible or _guard <= 0.0:
		return
	_guard -= delta
	if _guard <= 0.0:
		refresh()


func refresh() -> void:
	var waiting := _guard > 0.0
	_bank.text = "Water %d" % floori(_shop.currency)
	for index: int in _cards.size():
		_cards[index].visible = index < _offer.defs.size()
		if _cards[index].visible:
			_show_card(index, waiting)
	_redraw.visible = _offer.can_redraw()
	_redraw.disabled = waiting
	_start.disabled = waiting
	if not waiting:
		_keep_focus()


## Names the buttons for a controller, or for the keyboard when the name is empty.
func show_controls(pad_name: String) -> void:
	_hint.text = InputHints.menu(pad_name)


func hide_controls() -> void:
	_hint.text = ""


func _show_card(index: int, waiting: bool) -> void:
	var def := _offer.defs[index]
	var card := _cards[index]
	var level := _shop.owned(def.id)
	var gain := roundi((def.effect(1) - 1.0) * 100.0)
	var price := "%d water" % _shop.cost(def)
	if _offer.is_bought(index):
		price = "Bought"
	card.text = "%s\n+%d%%   level %d\n%s" % [def.title, gain, level, price]
	card.disabled = waiting or not _offer.can_buy(index)


## Something that can be pressed is always chosen, starting with an upgrade.
func _keep_focus() -> void:
	var chosen := get_viewport().gui_get_focus_owner() as Button
	if chosen != null and chosen.is_visible_in_tree() and not chosen.disabled:
		return
	for card: Button in _cards:
		if card.visible and not card.disabled:
			card.grab_focus()
			return
	_start.grab_focus()


func _add_label(rows: Container, label: Label, font_size: int) -> void:
	label.add_theme_font_size_override(&"font_size", font_size)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	rows.add_child(label)


func _add_row(rows: Container) -> HBoxContainer:
	var row := HBoxContainer.new()
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override(&"separation", 16)
	rows.add_child(row)
	return row
