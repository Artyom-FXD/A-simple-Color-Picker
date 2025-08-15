extends Node2D

var mainColor = Color(160, 160, 160)
var accentFocus = false
var shadowFocus = false

var timer = true

var loc = "en"

func _process(delta: float) -> void:
	var accentColor = get_color(mainColor, true)
	var shadowColor = get_color(mainColor, false)
	$accent.color = accentColor
	$shadow.color = shadowColor
	var accentForText = accentColor.to_html(false)
	var shadowForText = shadowColor.to_html(false)
	$AccentText.text = accentForText
	$ShadowText.text = shadowForText
	
	if accentFocus and Input.is_action_pressed("click") and timer:
		mainColor = $accent.color
		$ColorPickerButton.color = mainColor
		$Color.text = mainColor.to_html()
		timer = false
	
	if shadowFocus and Input.is_action_pressed("click") and timer:
		mainColor = $shadow.color
		$ColorPickerButton.color = mainColor
		$Color.text = mainColor.to_html()
		timer = false
		
	TranslationServer.set_locale(loc)

func get_color(color: Color, is_accent: bool):
	#descrypting
	var r = color.r
	var g = color.g
	var b = color.b
	#accent
	var ra = r + get_edit()
	if ra >= 0.95:
		ra = 0.95
	var ga = g + get_edit()
	if ga >= 0.95:
		ga = 0.95
	var ba = b + get_edit()
	if ba >= 0.95:
		ba = 0.95
	var accent = Color(ra, ga, ba)
	
	#shadow
	var rs = r - get_edit()
	if rs <= 0.05:
		rs = 0.05
	var gs = g - get_edit()
	if gs <= 0.05:
		gs = 0.05
	var bs = b - get_edit()
	if bs <= 0.05:
		bs = 0.05
	var shadow = Color(rs, gs, bs)
	
	#return
	if is_accent:
		return accent
	else:
		return shadow

func get_edit(xne = 10):
	var x = xne -2.5
	var y = x*x*x*0.02+4
	return y*0.015


func _on_color_picker_button_color_changed(color: Color) -> void:
	mainColor = color
	$Color.text = mainColor.to_html(false)

func _on_color_text_changed() -> void:
	var color = "#" + $Color.text
	mainColor = Color.from_string(color, Color.DARK_CYAN)
	$ColorPickerButton.color = mainColor

func _on_accent_focus_entered() -> void:
	accentFocus = true

func _on_accent_focus_exited() -> void:
	accentFocus = false


func _on_shadow_focus_entered() -> void:
	shadowFocus = true

func _on_shadow_focus_exited() -> void:
	shadowFocus = false


func _on_timer_timeout() -> void:
	timer = true


func _on_check_box_pressed() -> void:
	loc = "ru"
