extends Node

const SAVE_PATH := "user://language.cfg"
var language := "en"
var classroom_mode := true
const TEXT := {
	"en": {"deploy": "DEPLOY CAMPAIGN", "profile": "RESPONDER PROFILE", "settings": "SYSTEM SETTINGS", "classroom": "CLASSROOM MODE", "language": "LANGUAGE"},
	"hi": {"deploy": "अभियान शुरू करें", "profile": "उत्तरदाता प्रोफ़ाइल", "settings": "सिस्टम सेटिंग्स", "classroom": "कक्षा मोड", "language": "भाषा"},
	"kn": {"deploy": "ಅಭಿಯಾನ ಪ್ರಾರಂಭಿಸಿ", "profile": "ಪ್ರತಿಕ್ರಿಯೆ ಪ್ರೊಫೈಲ್", "settings": "ಸಿಸ್ಟಂ ಸೆಟ್ಟಿಂಗ್ಸ್", "classroom": "ತರಗತಿ ಮೋಡ್", "language": "ಭಾಷೆ"}
}

func _ready() -> void:
	var save := ConfigFile.new()
	if save.load(SAVE_PATH) == OK:
		language = str(save.get_value("localization", "language", language))
		classroom_mode = bool(save.get_value("localization", "classroom_mode", classroom_mode))
	if not TEXT.has(language): language = "en"

func set_language(value: String) -> void:
	if TEXT.has(value):
		language = value
		_save()

func translate(key: String) -> String:
	return str(TEXT.get(language, TEXT["en"]).get(key, TEXT["en"].get(key, key)))

func set_classroom_mode(enabled: bool) -> void:
	classroom_mode = enabled
	_save()

func _save() -> void:
	var save := ConfigFile.new()
	save.set_value("localization", "language", language)
	save.set_value("localization", "classroom_mode", classroom_mode)
	save.save(SAVE_PATH)
