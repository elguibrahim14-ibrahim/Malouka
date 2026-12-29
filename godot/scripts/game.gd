extends Node3D

class MoroccanBrandSplash extends Control:
 func _ready() -> void:
  set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
  mouse_filter = Control.MOUSE_FILTER_IGNORE
  var bg := ColorRect.new()
  bg.color = Color(0.025,0.075,0.085,1.0)
  bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
  bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
  add_child(bg)
  var border := Panel.new()
  border.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
  border.offset_left = 18
  border.offset_top = 18
  border.offset_right = -18
  border.offset_bottom = -18
  var style := StyleBoxFlat.new()
  style.bg_color = Color(0,0,0,0)
  style.border_color = Color(0.91,0.72,0.39,1)
  style.set_border_width_all(5)
  border.add_theme_stylebox_override("panel",style)
  border.mouse_filter = Control.MOUSE_FILTER_IGNORE
  add_child(border)
  var crown := Label.new()
  crown.text = "♛"
  crown.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
  crown.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
  crown.add_theme_font_size_override("font_size",104)
  crown.add_theme_color_override("font_color",Color(0.95,0.75,0.37))
  crown.anchor_left = 0.1
  crown.anchor_right = 0.9
  crown.anchor_top = 0.17
  crown.anchor_bottom = 0.43
  add_child(crown)
  var title := Label.new()
  title.text = "MALOUKA.MR"
  title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
  title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
  title.add_theme_font_size_override("font_size",38)
  title.add_theme_color_override("font_color",Color(0.98,0.86,0.63))
  title.anchor_left = 0.05
  title.anchor_right = 0.95
  title.anchor_top = 0.48
  title.anchor_bottom = 0.62
  add_child(title)
  var subtitle := Label.new()
  subtitle.text = "رحلة في التراث المغربي"
  subtitle.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
  subtitle.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
  subtitle.add_theme_font_size_override("font_size",22)
  subtitle.add_theme_color_override("font_color",Color(0.90,0.84,0.70))
  subtitle.anchor_left = 0.05
  subtitle.anchor_right = 0.95
  subtitle.anchor_top = 0.63
  subtitle.anchor_bottom = 0.74
  add_child(subtitle)

const SAVE_PATH := "user://malouka_progress.cfg"
const WALK_SPEED := 5.0
const INTERACT_DISTANCE := 3.2
const HERITAGE := [
 {"id":"caftan","name":"القفطان المغربي","description":"القفطان لباس مغربي أنيق تتنوع أقمشته وتطريزاته، ويُنسّق مع الحزام والحلي التقليدية.","color":Color(0.10,0.43,0.55)},
 {"id":"takchita","name":"التكشيطة المغربية","description":"تتكون التكشيطة غالباً من طبقات متناسقة وتبرز مهارة الخياطة والتطريز والصنعة التقليدية.","color":Color(0.68,0.20,0.30)},
 {"id":"djellaba","name":"الجلباب المغربي","description":"الجلباب لباس مغربي معروف بقصته وغطائه للرأس، وتختلف تفاصيله حسب المناسبة والمنطقة.","color":Color(0.72,0.53,0.29)},
 {"id":"jabador","name":"الجبادور المغربي","description":"الجبادور لباس رجالي تقليدي يتكون عادة من قطع متناسقة ويزيّنه تطريز مغربي رفيع.","color":Color(0.18,0.32,0.49)}
]

const LEVELS := [
 {"name":"اختيار القفطان","goal":"اختاري القفطان المناسب للمناسبة","group":"الأزياء النسائية","difficulty":1},
 {"name":"أسرار التكشيطة","goal":"ميّزي طبقات التكشيطة وتفاصيلها","group":"الأزياء النسائية","difficulty":1},
 {"name":"فن الطرز المغربي","goal":"اكتشفي أنواع التطريز والزخارف","group":"الأزياء النسائية","difficulty":1},
 {"name":"تنسيق المضمة والحلي","goal":"نسّقي الحزام والحلي مع اللباس","group":"الأزياء النسائية","difficulty":1},
 {"name":"ألوان وأقمشة مغربية","goal":"اختاري القماش واللون المتناسقين","group":"الأزياء النسائية","difficulty":1},
 {"name":"قفطان المناسبات","goal":"حضّري إطلالة مغربية للمناسبات","group":"الأزياء النسائية","difficulty":2},
 {"name":"تفاصيل الخياطة","goal":"اكتشفي تفاصيل الصنعة والخياطة","group":"الأزياء النسائية","difficulty":2},
 {"name":"تحدي المصممة","goal":"اجمعي عناصر إطلالة متكاملة","group":"الأزياء النسائية","difficulty":2},
 {"name":"الجلباب المغربي","goal":"تعرفي على قصات الجلباب وتفاصيله","group":"الأزياء الرجالية","difficulty":2},
 {"name":"الجبادور والبلغة","goal":"اختاري تنسيق اللباس الرجالي","group":"الأزياء الرجالية","difficulty":2},
 {"name":"الطرز الرجالي","goal":"ميّزي الزخارف الرجالية التقليدية","group":"الأزياء الرجالية","difficulty":2},
 {"name":"أناقة المناسبات","goal":"أكملي إطلالة رجالية مغربية","group":"الأزياء الرجالية","difficulty":2},
 {"name":"مبادئ الزليج","goal":"تعرفي على القطع الهندسية","group":"فن الزليج","difficulty":2},
 {"name":"النجمة الثمانية","goal":"ركّبي زخرفة النجمة الثمانية","group":"فن الزليج","difficulty":2},
 {"name":"التناظر الهندسي","goal":"اكتشفي قواعد التناظر","group":"فن الزليج","difficulty":2},
 {"name":"تركيب الألوان","goal":"اختاري ألواناً متناسقة للزليج","group":"فن الزليج","difficulty":3},
 {"name":"ترتيب القطع","goal":"أكملي نمطاً هندسياً ناقصاً","group":"فن الزليج","difficulty":3},
 {"name":"معلم الزليج","goal":"تجاوزي تحدي تركيب زخرفة مركبة","group":"فن الزليج","difficulty":3},
 {"name":"مدن الصناعة التقليدية","goal":"اربطي الحرف بالمدن المغربية","group":"الثقافة المغربية","difficulty":3},
 {"name":"تاريخ الدول المغربية","goal":"رتّبي محطات من تاريخ المغرب","group":"التاريخ المغربي","difficulty":3},
 {"name":"شخصيات تاريخية","goal":"تعرفي على شخصيات مغربية بارزة","group":"التاريخ المغربي","difficulty":3},
 {"name":"المعالم التاريخية","goal":"اكتشفي معالم المغرب التاريخية","group":"التاريخ المغربي","difficulty":3},
 {"name":"العمارة المغربية","goal":"ميّزي عناصر العمارة المغربية","group":"الثقافة المغربية","difficulty":3},
 {"name":"الموسيقى والتراث","goal":"تعرّفي على ألوان الموسيقى المغربية","group":"الثقافة المغربية","difficulty":3},
 {"name":"العادات والمناسبات","goal":"اختبري معرفتك بالعادات المغربية","group":"الثقافة المغربية","difficulty":4},
 {"name":"تحدي المدن المغربية","goal":"اربطي المدن بخصوصياتها الثقافية","group":"الثقافة المغربية","difficulty":4},
 {"name":"رحلة عبر التاريخ","goal":"اجتازي أسئلة تاريخية متقدمة","group":"التاريخ المغربي","difficulty":4},
 {"name":"خبيرة التراث","goal":"اجمعي معلومات الأزياء والزليج والتاريخ","group":"تحدي شامل","difficulty":4},
 {"name":"الماستر المغربي","goal":"تجاوزي اختباراً مركباً وصعباً","group":"تحدي شامل","difficulty":5},
 {"name":"أسطورة مالوكا","goal":"أكملي التحدي النهائي لتصبحي سفيرة التراث","group":"التحدي النهائي","difficulty":5}
]

var player: CharacterBody3D
var camera: Camera3D
var move_vector := Vector2.ZERO
var joystick_origin := Vector2.ZERO
var joystick_active := false
var look_touch := -1
var yaw := 0.0
var pitch := -0.18
var collected: Dictionary = {}
var discoveries := 0
var mission_label: Label
var hint_label: Label
var progress_label: Label
var interact_button: Button
var joystick_base: ColorRect
var joystick_knob: ColorRect
var nearby_object: Area3D
var nearby_npc: Area3D
var world_root: Node3D
var left_leg: Node3D
var right_leg: Node3D
var left_arm: Node3D
var right_arm: Node3D
var walk_phase := 0.0
var quiz_panel: PanelContainer
var quiz_label: Label
var quiz_buttons: Array[Button] = []
var quiz_index := 0
var quiz_score := 0
var answer_streak := 0
var quiz_active := false
var current_level := 1
var level_passed := false
var background_music: AudioStreamPlayer
var music_button: Button
var music_enabled := true
var village_npcs: Array[Node3D] = []
var npc_idle_clock := 0.0
var player_robe_material: StandardMaterial3D
var outfit_index := 0
var outfit_button: Button
const OUTFIT_COLORS := [Color(0.10,0.34,0.42),Color(0.48,0.12,0.24),Color(0.78,0.62,0.35),Color(0.18,0.30,0.48)]
const OUTFIT_NAMES := ["قفطان أخضر","تكشيطة حمراء","قفطان ذهبي","لباس أزرق"]
const CLOTHING_QUIZ := [
 {"q":"ما القطعة التي تُستعمل غالباً لإبراز خصر التكشيطة؟","a":["المضمة","البلغة","الطاقية"],"correct":0,"why":"المضمة حزام تقليدي يزيّن التكشيطة."},
 {"q":"أي وصف أقرب إلى التكشيطة المغربية؟","a":["طبقات أو قطعتان متناسقتان","عباءة صوفية قصيرة فقط","لباس رياضي"],"correct":0,"why":"تشتهر التكشيطة بتناسق طبقاتها وتفاصيلها."},
 {"q":"ما اسم اللباس المغربي الرجالي ذي القلنسوة المدببة؟","a":["الجلباب","القفطان","الحايك"],"correct":0,"why":"الجلباب المغربي معروف بغطاء الرأس المسمى القُب."},
 {"q":"أي حرفة تزيّن القفطان بخيوط وزخارف؟","a":["الطرز","الفخار","الدباغة"],"correct":0,"why":"الطرز من فنون تزيين الألبسة التقليدية."},
 {"q":"ما اسم الحذاء التقليدي المغربي؟","a":["البلغة","المضمة","السلهام"],"correct":0,"why":"البلغة حذاء تقليدي جلدي معروف."},
 {"q":"أي لباس رجالي يتكون غالباً من سترة وسروال متناسقين؟","a":["الجبادور","التكشيطة","الحايك"],"correct":0,"why":"الجبادور طقم رجالي تقليدي متناسق."},
 {"q":"ما الذي يحدد جودة اختيار قماش القفطان للمناسبة؟","a":["الخامة والراحة وطبيعة المناسبة","اللون وحده دائماً","ثقل القماش فقط"],"correct":0,"why":"ينبغي مراعاة الخامة والراحة والمناسبة معاً."},
 {"q":"أي عنصر يكمل غالباً إطلالة القفطان التقليدية؟","a":["حزام وحلي متناسقان","خوذة رياضية","حقيبة مدرسية"],"correct":0,"why":"الحزام والحلي يكملان تنسيق الإطلالة."}
]
const ZELLIJ_QUIZ := [
 {"q":"ممّ تتكون لوحة الزليج المغربي التقليدية؟","a":["قطع خزفية صغيرة","ألواح زجاج شفافة فقط","خيوط صوف"],"correct":0,"why":"تُركّب قطع خزفية صغيرة لتكوين الزخارف."},
 {"q":"أي شكل هندسي يظهر كثيراً في الزخارف المغربية؟","a":["النجمة الثمانية","المثلث المنفرد فقط","الدائرة غير المزخرفة"],"correct":0,"why":"النجمة الثمانية من العناصر المعروفة في الزخرفة الهندسية."},
 {"q":"ما المقصود بالتناظر في الزليج؟","a":["تكرار منظم حول محور أو مركز","خلط القطع عشوائياً","استعمال لون واحد فقط"],"correct":0,"why":"التناظر ينظم تكرار الأشكال حول محور أو مركز."},
 {"q":"أي مدينة ارتبطت تاريخياً بصناعة الزليج المغربي؟","a":["فاس","الداخلة","العيون"],"correct":0,"why":"فاس من المراكز المشهورة بصناعة الزليج."},
 {"q":"ما الذي يساعد على إكمال نمط زليج ناقص؟","a":["ملاحظة تكرار الأشكال والألوان","اختيار قطعة عشوائية","تغيير جميع الألوان"],"correct":0,"why":"فهم النمط المتكرر هو مفتاح إكمال الزخرفة."},
 {"q":"ما الوظيفة الجمالية للحدود الزخرفية في لوحة الزليج؟","a":["تأطير التصميم وتنظيمه","إخفاء جميع الأشكال","زيادة حجم القطع"],"correct":0,"why":"الإطار يحدد اللوحة ويبرز تكوينها."},
 {"q":"أي مهارة أساسية يحتاجها صانع الزليج؟","a":["الدقة في القطع والتركيب","النسيج بالإبرة","نحت الخشب فقط"],"correct":0,"why":"يتطلب الزليج دقة في تشكيل القطع وتركيبها."},
 {"q":"في تحدي الزليج المركب، ما أفضل بداية؟","a":["تحديد مركز النمط ومحاوره","تركيب الأطراف دون تخطيط","اختيار القطع الأكبر فقط"],"correct":0,"why":"تحديد المركز والمحاور يساعد على بناء زخرفة متوازنة."}
]
const CULTURE_QUIZ := [
 {"q":"من ارتبط بتأسيس الدولة الإدريسية بالمغرب؟","a":["إدريس الأول","يوسف بن تاشفين","مولاي إسماعيل"],"correct":0,"why":"ارتبط تأسيس الدولة الإدريسية بإدريس الأول."},
 {"q":"أي مدينة أصبحت مركزاً سياسياً مهماً للمرابطين؟","a":["مراكش","طنجة","تطوان"],"correct":0,"why":"أسس المرابطون مراكش وجعلوها مركزاً لدولتهم."},
 {"q":"ما اسم معركة الملوك الثلاثة سنة 1578؟","a":["وادي المخازن","أنوال","إيسلي"],"correct":0,"why":"تعرف معركة الملوك الثلاثة بمعركة وادي المخازن."},
 {"q":"أي سلطان علوي اتخذ مكناس عاصمة؟","a":["مولاي إسماعيل","محمد الخامس","الحسن الأول"],"correct":0,"why":"اتخذ مولاي إسماعيل مكناس عاصمة لدولته."},
 {"q":"بماذا تشتهر مدينة الصويرة في جزء من تراثها الحرفي؟","a":["صياغة الفضة والخشب","صناعة الزليج وحدها","استخراج الثلج"],"correct":0,"why":"تشتهر الصويرة بحرف منها صياغة الفضة ونحت خشب العرعار."},
 {"q":"ما اسم الموقع الأثري الروماني المعروف قرب مكناس؟","a":["وليلي","شالة","ليكسوس"],"correct":0,"why":"وليلي موقع أثري روماني مهم قرب مكناس."},
 {"q":"أي فن موسيقي مغربي ارتبط بمدن الشمال والأندلس؟","a":["الموسيقى الأندلسية","الروك","الأوبرا الإيطالية"],"correct":0,"why":"الموسيقى الأندلسية جزء من التراث الموسيقي المغربي."},
 {"q":"ما اسم الساحة التاريخية الشهيرة في مراكش؟","a":["جامع الفنا","ساحة الأمم","باب الأحد"],"correct":0,"why":"جامع الفنا من أشهر فضاءات مراكش الثقافية."}
]
func _active_quiz() -> Array:
 var group: String = LEVELS[current_level-1].group
 if group in ["الأزياء النسائية","الأزياء الرجالية"]:
  return CLOTHING_QUIZ
 if group == "فن الزليج":
  return ZELLIJ_QUIZ
 return CULTURE_QUIZ

func _ready() -> void:
 _load_progress()
 _build_world()
 _build_player()
 _build_interface()
 _show_brand_splash()
 _start_original_music()
 _update_progress()
 _show_hint("ابدئي بعروض القفطان والتكشيطة، ثم انتقلي إلى الأزياء الرجالية والزليج والتحديات الثقافية.")
func _cycle_outfit() -> void:
 outfit_index = (outfit_index+1)%OUTFIT_COLORS.size()
 if is_instance_valid(player_robe_material):
  player_robe_material.albedo_color = OUTFIT_COLORS[outfit_index]
 if is_instance_valid(outfit_button):
  outfit_button.text = "اللباس: "+OUTFIT_NAMES[outfit_index]
 _show_hint("ملوكة ترتدي الآن: "+OUTFIT_NAMES[outfit_index]+".")

func _show_brand_splash() -> void:
 var layer := CanvasLayer.new()
 layer.layer = 30
 add_child(layer)
 var splash := MoroccanBrandSplash.new()
 layer.add_child(splash)
 var tween := create_tween()
 tween.tween_interval(2.5)
 tween.tween_property(splash,"modulate:a",0.0,0.6)
 tween.tween_callback(layer.queue_free)

func _toggle_music() -> void:
 music_enabled = not music_enabled
 if is_instance_valid(background_music):
  background_music.volume_db = -10.0 if music_enabled else -80.0
 if is_instance_valid(music_button):
  music_button.text = "♫ الموسيقى: تعمل" if music_enabled else "♫ الموسيقى: متوقفة"

func _start_original_music() -> void:
 # Original, gentle Moroccan-inspired children's instrumental.
 # Plucked oud-like notes, soft qanun-like shimmer and a quiet bendir pulse.
 # Entirely synthesized here: no recordings or copyrighted melodies.
 var sample_rate := 22050
 var beat_seconds := 0.72
 var melody := [293.66,349.23,392.00,440.0,392.00,349.23,329.63,293.66,261.63,293.66,349.23,392.00,440.0,493.88,440.0,392.00,349.23,392.00,440.0,523.25,493.88,440.0,392.0,349.23,329.63,349.23,392.0,440.0,392.0,349.23,293.66,261.63]
 var sample_count := int(sample_rate*beat_seconds*melody.size())
 var wav := AudioStreamWAV.new()
 wav.format = AudioStreamWAV.FORMAT_16_BITS
 wav.mix_rate = sample_rate
 wav.stereo = false
 wav.loop_mode = AudioStreamWAV.LOOP_FORWARD
 wav.loop_begin = 0
 wav.loop_end = sample_count
 var pcm := PackedByteArray()
 pcm.resize(sample_count*2)
 for i in range(sample_count):
  var t := float(i)/sample_rate
  var beat_position := fposmod(t,beat_seconds)
  var beat_index := int(t/beat_seconds)%melody.size()
  var note_frequency: float = melody[beat_index]
  var pluck_envelope := exp(-beat_position*3.2)
  var oud_like := (sin(TAU*note_frequency*beat_position)+0.24*sin(TAU*note_frequency*2.0*beat_position)+0.07*sin(TAU*note_frequency*3.0*beat_position))*pluck_envelope*0.075
  var qanun_shimmer := sin(TAU*note_frequency*2.0*beat_position+0.18)*exp(-beat_position*5.0)*0.012
  var warm_strings := sin(TAU*146.83*t)*0.018+sin(TAU*196.0*t)*0.014+sin(TAU*220.0*t)*0.010
  var bass_note := sin(TAU*(73.42 if beat_index%8 < 4 else 98.0)*t)*0.012
  var pulse_envelope := exp(-beat_position*10.0)
  var bendir_tap := sin(TAU*74.0*beat_position)*pulse_envelope*(0.009 if beat_index%2 == 0 else 0.004)
  var bell_position := fposmod(t,beat_seconds*4.0)
  var bell_frequency := 587.33 if (beat_index/4)%2 == 0 else 659.25
  var soft_bell := sin(TAU*bell_frequency*bell_position)*exp(-bell_position*5.8)*0.008
  var sample_value: float = clampf(oud_like+qanun_shimmer+warm_strings+bass_note+bendir_tap+soft_bell,-0.55,0.55)
  pcm.encode_s16(i*2,int(sample_value*27000.0))
 wav.data = pcm
 background_music = AudioStreamPlayer.new()
 background_music.name = "OriginalMoroccanChildFriendlyMusic"
 background_music.stream = wav
 background_music.volume_db = -14.0
 add_child(background_music)
 background_music.play()


func _play_ui_chime(success: bool = true) -> void:
 # Short original synthesized feedback tones; no external recordings.
 var sample_rate := 22050
 var duration := 0.34 if success else 0.22
 var sample_count := int(sample_rate*duration)
 var wav := AudioStreamWAV.new()
 wav.format = AudioStreamWAV.FORMAT_16_BITS
 wav.mix_rate = sample_rate
 wav.stereo = false
 var pcm := PackedByteArray()
 pcm.resize(sample_count*2)
 for i in range(sample_count):
  var t := float(i)/sample_rate
  var envelope := exp(-t*(7.0 if success else 11.0))
  var frequency := (660.0+220.0*clampf(t/0.20,0.0,1.0)) if success else 220.0
  var tone := sin(TAU*frequency*t)*0.16
  var overtone := sin(TAU*frequency*2.0*t)*0.035
  var sample_value := clampf((tone+overtone)*envelope,-0.8,0.8)
  pcm.encode_s16(i*2,int(sample_value*30000.0))
 wav.data = pcm
 var player_sound := AudioStreamPlayer.new()
 player_sound.stream = wav
 player_sound.volume_db = -7.0
 add_child(player_sound)
 player_sound.finished.connect(player_sound.queue_free)
 player_sound.play()


func _process(delta: float) -> void:
 _update_camera(delta)
 _find_nearby_object()
 _animate_village_npcs(delta)

func _physics_process(delta: float) -> void:
 if not is_instance_valid(player): return
 var direction := Vector3.ZERO
 direction += -camera.global_basis.z * move_vector.y
 direction += camera.global_basis.x * move_vector.x
 direction.y = 0
 direction = direction.normalized()
 var target := direction * WALK_SPEED
 player.velocity.x = move_toward(player.velocity.x,target.x,22.0*delta)
 player.velocity.z = move_toward(player.velocity.z,target.z,22.0*delta)
 if not player.is_on_floor(): player.velocity.y -= 20.0*delta
 else: player.velocity.y = -0.2
 player.move_and_slide()
 if direction.length() > 0.12:
  player.rotation.y = lerp_angle(player.rotation.y,atan2(-direction.x,-direction.z),9.0*delta)
  walk_phase += delta*10.0
  left_leg.rotation.x = sin(walk_phase)*0.48
  right_leg.rotation.x = -sin(walk_phase)*0.48
  left_arm.rotation.x = -sin(walk_phase)*0.32
  right_arm.rotation.x = sin(walk_phase)*0.32
 else:
  left_leg.rotation.x = lerp(left_leg.rotation.x,0.0,delta*8.0)
  right_leg.rotation.x = lerp(right_leg.rotation.x,0.0,delta*8.0)
  left_arm.rotation.x = lerp(left_arm.rotation.x,0.0,delta*8.0)
  right_arm.rotation.x = lerp(right_arm.rotation.x,0.0,delta*8.0)

func _build_world() -> void:
 world_root = Node3D.new()
 world_root.name = "MALOUKA_FashionAndHeritageWorld"
 add_child(world_root)
 var env := WorldEnvironment.new()
 var environment := Environment.new()
 environment.background_mode = Environment.BG_SKY
 environment.sky = Sky.new()
 var sky_mat := ProceduralSkyMaterial.new()
 sky_mat.sky_top_color = Color(0.035,0.055,0.12)
 sky_mat.sky_horizon_color = Color(0.30,0.20,0.19)
 sky_mat.ground_bottom_color = Color(0.035,0.045,0.065)
 sky_mat.ground_horizon_color = Color(0.20,0.13,0.12)
 environment.sky.sky_material = sky_mat
 environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
 environment.ambient_light_color = Color(0.72,0.69,0.78)
 environment.ambient_light_energy = 0.78
 environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
 env.environment = environment
 add_child(env)
 var sun := DirectionalLight3D.new()
 sun.rotation_degrees = Vector3(-38,-24,0)
 sun.light_energy = 1.15
 sun.shadow_enabled = true
 sun.directional_shadow_mode = DirectionalLight3D.SHADOW_PARALLEL_4_SPLITS
 sun.directional_shadow_max_distance = 65.0
 sun.shadow_blur = 2.2
 add_child(sun)

 # A premium Moroccan fashion atelier and exhibition runway, not a village.
 _make_box("Atelier polished dark floor",Vector3(0,-0.48,0),Vector3(76,0.8,76),Color(0.075,0.085,0.12),true)
 _make_box("Golden fashion runway",Vector3(0,0.02,-3),Vector3(8,0.18,48),Color(0.54,0.38,0.22))
 _make_box("Runway center carpet",Vector3(0,0.13,-3),Vector3(5.8,0.06,46),Color(0.20,0.075,0.13))
 for side in [-1.0,1.0]:
  for z in [-21.0,-12.0,-3.0,6.0,15.0]:
   _make_box("Runway brass edge light",Vector3(side*3.25,0.20,z),Vector3(0.10,0.10,0.8),Color(0.95,0.69,0.32))
 # Tall gallery walls with repeating Moroccan geometric panels.
 for side in [-1.0,1.0]:
  _make_box("Atelier side gallery wall",Vector3(side*17.5,3.0,-2),Vector3(0.55,6.0,48),Color(0.16,0.19,0.27))
  for z in range(-20,21,5):
   var panel := _make_box("Zellij geometric wall panel",Vector3(side*17.15,3.0,float(z)),Vector3(0.18,2.5,3.4),Color(0.08,0.38,0.43))
   panel.rotation.y = 0.0
 # Fashion display platforms on both sides of the runway.
 for i in range(4):
  var z := -16.0+float(i)*9.0
  _make_box("Caftan exhibition podium",Vector3(-10,0.55,z),Vector3(4.0,1.1,4.0),Color(0.20,0.24,0.32))
  _make_box("Menswear exhibition podium",Vector3(10,0.55,z),Vector3(4.0,1.1,4.0),Color(0.20,0.24,0.32))
 # Ceiling beams and theatrical spotlights.
 for z in [-18.0,-6.0,6.0,18.0]:
  _make_box("Atelier ceiling beam",Vector3(0,7.0,z),Vector3(36,0.35,0.45),Color(0.20,0.17,0.19))
  for x in [-10.0,0.0,10.0]:
   var spot := SpotLight3D.new()
   spot.position = Vector3(x,6.6,z)
   spot.rotation_degrees = Vector3(-90,0,0)
   spot.light_color = Color(1.0,0.79,0.56)
   spot.light_energy = 2.2
   spot.spot_range = 16.0
   spot.spot_angle = 38.0
   world_root.add_child(spot)
 _build_fountain()
 _build_gallery()
 _build_lanterns()
 _build_fashion_guide()


func _build_riad_house(pos: Vector3) -> void:
 var asset := load("res://assets/architecture/moroccan_riad_house.glb") as PackedScene
 if asset == null:
  _build_house(pos)
  return
 var instance := asset.instantiate() as Node3D
 instance.name = "AuthenticMoroccanRiadHouse"
 instance.position = pos
 instance.scale = Vector3(5.5,5.5,5.5)
 world_root.add_child(instance)

func _build_real_riad_courtyard() -> void:
 var asset := load("res://assets/architecture/moroccan_riad_courtyard.glb") as PackedScene
 if asset == null:
  return
 var instance := asset.instantiate() as Node3D
 instance.name = "AuthenticMoroccanRiadCourtyard"
 instance.position = Vector3(0,0.02,-26)
 instance.scale = Vector3(7.0,7.0,7.0)
 world_root.add_child(instance)

func _build_riad_details() -> void:
 # A more deliberate Moroccan riad courtyard: tiled forecourt, arcades,
 # carved-looking column bands, planted corners and warm architectural lighting.
 var tile_colors := [Color(0.10,0.35,0.39),Color(0.82,0.66,0.43),Color(0.18,0.28,0.39),Color(0.69,0.25,0.20)]
 for row in range(9):
  for col in range(9):
   var x := -8.0+float(col)*2.0
   var z := -8.0+float(row)*2.0
   var tile := _make_box("Riad zellij floor tile",Vector3(x,0.105,z),Vector3(1.88,0.055,1.88),tile_colors[(row+col)%tile_colors.size()])
   tile.rotation.y = 0.0
 # Four arcaded corners frame the central courtyard.
 for side in [-1.0,1.0]:
  for depth in [-1.0,1.0]:
   var x: float = float(side)*10.8
   var z: float = float(depth)*10.8
   _make_box("Riad arcade column",Vector3(x,2.05,z),Vector3(0.62,4.1,0.62),Color(0.80,0.68,0.52))
   _make_cylinder("Column capital",Vector3(x,4.18,z),0.48,0.22,Color(0.16,0.38,0.38))
   _make_cylinder("Column base",Vector3(x,0.28,z),0.48,0.28,Color(0.16,0.38,0.38))
 # Decorative wall bands and small zellij medallions.
 for z in [-12.0,12.0]:
  _make_box("Zellij wall dado",Vector3(0,0.72,z),Vector3(23.0,0.42,0.16),Color(0.12,0.37,0.39))
  for x in range(-10,11,2):
   _make_box("Zellij wall motif",Vector3(float(x),1.35,z-0.10),Vector3(0.72,0.72,0.12),Color(0.18,0.31,0.43))
 for x in [-12.0,12.0]:
  _make_box("Riad side dado",Vector3(x,0.72,0),Vector3(0.16,0.42,23.0),Color(0.12,0.37,0.39))
 # Flowering courtyard planters with layered foliage.
 for p in [Vector3(-9,0,-9),Vector3(9,0,-9),Vector3(-9,0,9),Vector3(9,0,9)]:
  _make_cylinder("Riad garden planter",p+Vector3(0,0.38,0),0.72,0.76,Color(0.55,0.25,0.16))
  for k in range(9):
   var a := TAU*float(k)/9.0
   var leaf := _make_cylinder("Garden foliage",p+Vector3(cos(a)*0.35,1.05,sin(a)*0.35),0.075,1.25,Color(0.13,0.35,0.18))
   leaf.rotation.z = cos(a)*0.55
   leaf.rotation.x = sin(a)*0.55
 # Gold-toned lanterns and warm light around the riad.
 for p in [Vector3(-10,3.5,-5),Vector3(10,3.5,-5),Vector3(-10,3.5,5),Vector3(10,3.5,5)]:
  _make_box("Riad brass lantern",p,Vector3(0.42,0.62,0.42),Color(0.77,0.46,0.14))
  var glow := OmniLight3D.new()
  glow.position = p+Vector3(0,-0.45,0)
  glow.light_color = Color(1.0,0.66,0.34)
  glow.light_energy = 0.42
  glow.omni_range = 4.5
  world_root.add_child(glow)

func _build_house(pos: Vector3) -> void:
 var wall_mat := Color(0.82,0.70,0.53)
 var house := _make_box("Traditional Moroccan home",pos+Vector3(0,2.0,0),Vector3(9,4.0,7),wall_mat,true)
 _make_box("Terrace roof",pos+Vector3(0,4.12,0),Vector3(9.5,0.28,7.5),Color(0.67,0.49,0.32))
 _make_box("Wooden door",pos+Vector3(0,1.25,-3.56),Vector3(1.45,2.5,0.12),Color(0.28,0.16,0.09))
 for x in [-2.5,2.5]:
  var window := _make_box("Green carved window",pos+Vector3(x,2.3,-3.58),Vector3(1.1,1.25,0.12),Color(0.15,0.32,0.29))
  _make_box("Window lintel",pos+Vector3(x,3.0,-3.68),Vector3(1.45,0.16,0.18),Color(0.18,0.38,0.35))
 var parapet := _make_box("Roof parapet",pos+Vector3(0,4.45,3.25),Vector3(9.3,0.55,0.28),Color(0.73,0.59,0.42))
 parapet.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON

func _build_tree(pos: Vector3) -> void:
 var trunk := _make_cylinder("Olive tree trunk",pos+Vector3(0,1.1,0),0.22,2.2,Color(0.30,0.19,0.11))
 var crown := MeshInstance3D.new()
 var crown_mesh := SphereMesh.new()
 crown_mesh.radius = 1.45
 crown_mesh.height = 2.5
 crown.mesh = crown_mesh
 crown.position = pos+Vector3(0,2.65,0)
 var leaves := StandardMaterial3D.new()
 leaves.albedo_color = Color(0.16,0.34,0.18)
 leaves.roughness = 0.92
 crown.material_override = leaves
 crown.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
 world_root.add_child(crown)

func _build_fashion_guide() -> void:
 # One clearly identified guide inside the fashion atelier; no village crowd.
 var root := Node3D.new()
 root.name = "MoroccanFashionGuide"
 root.position = Vector3(0,0,-5.0)
 world_root.add_child(root)
 village_npcs.append(root)
 var fabric := StandardMaterial3D.new()
 fabric.albedo_color = Color(0.10,0.38,0.43)
 fabric.roughness = 0.78
 var gold := StandardMaterial3D.new()
 gold.albedo_color = Color(0.92,0.72,0.38)
 gold.metallic = 0.18
 var skin := StandardMaterial3D.new()
 skin.albedo_color = Color(0.68,0.43,0.30)
 var body := MeshInstance3D.new()
 var body_mesh := CylinderMesh.new()
 body_mesh.top_radius = 0.25
 body_mesh.bottom_radius = 0.48
 body_mesh.height = 1.35
 body.mesh = body_mesh
 body.position.y = 0.85
 body.material_override = fabric
 root.add_child(body)
 var belt := MeshInstance3D.new()
 var belt_mesh := TorusMesh.new()
 belt_mesh.inner_radius = 0.34
 belt_mesh.outer_radius = 0.40
 belt.mesh = belt_mesh
 belt.position.y = 0.82
 belt.rotation.x = PI/2.0
 belt.material_override = gold
 root.add_child(belt)
 var head := MeshInstance3D.new()
 var head_mesh := SphereMesh.new()
 head_mesh.radius = 0.25
 head.mesh = head_mesh
 head.position.y = 1.72
 head.material_override = skin
 root.add_child(head)
 var scarf := MeshInstance3D.new()
 var scarf_mesh := SphereMesh.new()
 scarf_mesh.radius = 0.29
 scarf_mesh.height = 0.48
 scarf.mesh = scarf_mesh
 scarf.position = Vector3(0,1.79,0.03)
 scarf.material_override = fabric
 root.add_child(scarf)
 var area := Area3D.new()
 area.position = Vector3(0,1.0,0)
 var shape := CollisionShape3D.new()
 var sphere := SphereShape3D.new()
 sphere.radius = 2.8
 shape.shape = sphere
 area.add_child(shape)
 area.set_meta("npc_name","مرشدة الأزياء")
 area.set_meta("npc_talk","مرحباً بك في قاعة الأزياء المغربية. اكتشفي القفطان والتكشيطة، ثم اختبري معرفتك في الزليج والثقافة والتاريخ.")
 world_root.add_child(area)


func _animate_village_npcs(delta: float) -> void:
 npc_idle_clock += delta
 for i in range(village_npcs.size()):
  var npc := village_npcs[i]
  if not is_instance_valid(npc):
   continue
  var phase := npc_idle_clock*1.15+float(i)*1.9
  npc.position.y = sin(phase)*0.035
  npc.rotation.y = sin(phase*0.42)*0.10
  if npc.get_child_count() > 0:
   var body := npc.get_child(0) as Node3D
   if body != null:
    body.rotation.z = sin(phase*0.8)*0.025

func _make_box(label: String,pos: Vector3,size: Vector3,tint: Color,collision: bool=false) -> Node3D:
 var body: Node3D = StaticBody3D.new() if collision else MeshInstance3D.new()
 body.name = label
 body.position = pos
 var mesh := BoxMesh.new()
 mesh.size = size
 var mat := StandardMaterial3D.new()
 mat.albedo_color = tint
 mat.roughness = 0.82
 mesh.material = mat
 if body is StaticBody3D:
  var visual := MeshInstance3D.new()
  visual.mesh = mesh
  body.add_child(visual)
  var shape := CollisionShape3D.new()
  var box := BoxShape3D.new()
  box.size = size
  shape.shape = box
  body.add_child(shape)
 else:
  (body as MeshInstance3D).mesh = mesh
 world_root.add_child(body)
 return body

func _make_cylinder(label: String,pos: Vector3,radius: float,height: float,tint: Color) -> MeshInstance3D:
 var node := MeshInstance3D.new()
 node.name = label
 node.position = pos
 var mesh := CylinderMesh.new()
 mesh.top_radius = radius
 mesh.bottom_radius = radius
 mesh.height = height
 var mat := StandardMaterial3D.new()
 mat.albedo_color = tint
 mat.roughness = 0.4
 mesh.material = mat
 node.mesh = mesh
 node.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
 world_root.add_child(node)
 return node

func _build_archway(pos: Vector3) -> void:
 for x in [-2.2,2.2]:
  _make_box("Carved arch pillar",pos+Vector3(x,2.0,0),Vector3(0.55,4.0,0.65),Color(0.22,0.38,0.39))
 _make_box("Arch lintel",pos+Vector3(0,4.05,0),Vector3(5.0,0.5,0.7),Color(0.18,0.34,0.35))
 for i in range(11):
  var angle := PI+float(i)*PI/10.0
  var block := _make_box("Arch voussoir",pos+Vector3(cos(angle)*2.0,4.0+sin(angle),0),Vector3(0.48,0.38,0.72),Color(0.12,0.42,0.44))
  block.rotation.z = angle-PI/2.0

func _build_fountain() -> void:
 _make_cylinder("Fountain basin",Vector3(0,0.35,0),2.0,0.7,Color(0.12,0.39,0.44))
 _make_cylinder("Fountain water",Vector3(0,0.73,0),1.72,0.06,Color(0.18,0.55,0.68))
 _make_cylinder("Fountain centre",Vector3(0,1.25,0),0.28,1.0,Color(0.85,0.71,0.49))
 _make_cylinder("Fountain crown",Vector3(0,1.85,0),0.65,0.18,Color(0.14,0.42,0.45))

func _build_gallery() -> void:
 var positions := [Vector3(-10,0,-15),Vector3(-10,0,-5),Vector3(10,0,5),Vector3(10,0,15)]
 for i in range(HERITAGE.size()):
  var data: Dictionary = HERITAGE[i]
  var p: Vector3 = positions[i]
  _make_box("Fashion display podium",p+Vector3(0,0.42,0),Vector3(2.8,0.84,2.8),Color(0.16,0.19,0.27))
  _make_box("Brass podium trim",p+Vector3(0,0.87,0),Vector3(2.9,0.08,2.9),Color(0.83,0.60,0.28))
  var fabric := StandardMaterial3D.new()
  fabric.albedo_color = data.color
  fabric.roughness = 0.76
  fabric.metallic = 0.04
  var mannequin := Node3D.new()
  mannequin.name = "MoroccanOutfitMannequin_"+str(data.id)
  mannequin.position = p+Vector3(0,1.0,0)
  world_root.add_child(mannequin)
  var torso := MeshInstance3D.new()
  var torso_mesh := CapsuleMesh.new()
  torso_mesh.radius = 0.42
  torso_mesh.height = 1.55
  torso.mesh = torso_mesh
  torso.position = Vector3(0,1.45,0)
  torso.material_override = fabric
  mannequin.add_child(torso)
  var head := MeshInstance3D.new()
  var head_mesh := SphereMesh.new()
  head_mesh.radius = 0.30
  head_mesh.height = 0.60
  head.mesh = head_mesh
  head.position = Vector3(0,2.48,0)
  var skin := StandardMaterial3D.new()
  skin.albedo_color = Color(0.62,0.39,0.27)
  head.material_override = skin
  mannequin.add_child(head)
  if i < 2:
   var flowing_skirt := MeshInstance3D.new()
   var skirt_mesh := CylinderMesh.new()
   skirt_mesh.top_radius = 0.40
   skirt_mesh.bottom_radius = 0.78
   skirt_mesh.height = 1.35
   flowing_skirt.mesh = skirt_mesh
   flowing_skirt.position = Vector3(0,0.72,0)
   flowing_skirt.material_override = fabric
   mannequin.add_child(flowing_skirt)
  else:
   for leg_x in [-0.23,0.23]:
    var leg := MeshInstance3D.new()
    var leg_mesh := CylinderMesh.new()
    leg_mesh.top_radius = 0.20
    leg_mesh.bottom_radius = 0.18
    leg_mesh.height = 1.25
    leg.mesh = leg_mesh
    leg.position = Vector3(leg_x,0.62,0)
    leg.material_override = fabric
    mannequin.add_child(leg)
  # Add recognizable garment details instead of a plain coloured capsule.
  var belt_mesh := TorusMesh.new()
  belt_mesh.inner_radius = 0.39
  belt_mesh.outer_radius = 0.46
  var belt := MeshInstance3D.new()
  belt.name = "Traditional mdamma belt"
  belt.mesh = belt_mesh
  belt.position = Vector3(0,1.25,0)
  belt.rotation.x = PI/2.0
  belt.material_override = _gold_material()
  mannequin.add_child(belt)
  for sleeve_side in [-1.0,1.0]:
   var sleeve := MeshInstance3D.new()
   var sleeve_mesh := CapsuleMesh.new()
   sleeve_mesh.radius = 0.17
   sleeve_mesh.height = 1.02
   sleeve.mesh = sleeve_mesh
   sleeve.position = Vector3(sleeve_side*0.48,1.62,0)
   sleeve.rotation.z = sleeve_side*0.30
   sleeve.material_override = fabric
   mannequin.add_child(sleeve)
   var cuff := MeshInstance3D.new()
   var cuff_mesh := TorusMesh.new()
   cuff_mesh.inner_radius = 0.13
   cuff_mesh.outer_radius = 0.17
   cuff.mesh = cuff_mesh
   cuff.position = Vector3(sleeve_side*0.57,1.18,0)
   cuff.rotation.y = PI/2.0
   cuff.material_override = _gold_material()
   mannequin.add_child(cuff)
  if i < 2:
   var head_wrap := MeshInstance3D.new()
   var wrap_mesh := SphereMesh.new()
   wrap_mesh.radius = 0.32
   wrap_mesh.height = 0.42
   head_wrap.mesh = wrap_mesh
   head_wrap.position = Vector3(0,2.55,0.04)
   head_wrap.material_override = fabric
   mannequin.add_child(head_wrap)
   for side in [-1.0,1.0]:
    var earring := MeshInstance3D.new()
    var earring_mesh := SphereMesh.new()
    earring_mesh.radius = 0.065
    earring.mesh = earring_mesh
    earring.position = Vector3(side*0.29,2.32,-0.02)
    earring.material_override = _gold_material()
    mannequin.add_child(earring)
  var trim := _make_box("Outfit embroidery detail",p+Vector3(0,2.25,0.43),Vector3(0.10,0.75,0.06),Color(0.93,0.72,0.36))
  var area := Area3D.new()
  area.name = "Outfit_"+str(data.id)
  area.position = p+Vector3(0,1.45,0)
  var shape := CollisionShape3D.new()
  var sphere := SphereShape3D.new()
  sphere.radius = 2.7
  shape.shape = sphere
  area.add_child(shape)
  area.set_meta("heritage_data",data)
  world_root.add_child(area)
  _make_cylinder("Golden discovery ring",p+Vector3(0,0.10,0),1.05,0.10,Color(0.91,0.67,0.29))


func _gold_material() -> StandardMaterial3D:
 var material := StandardMaterial3D.new()
 material.albedo_color = Color(0.93,0.72,0.36)
 material.metallic = 0.22
 material.roughness = 0.38
 return material

func _build_plants() -> void:
 for p in [Vector3(-10,0,-10),Vector3(10,0,-10),Vector3(-10,0,10),Vector3(10,0,10)]:
  _make_cylinder("Terracotta planter",p+Vector3(0,0.35,0),0.8,0.7,Color(0.57,0.25,0.15))
  for i in range(7):
   var a := TAU*float(i)/7.0
   var leaf := _make_box("Palm leaf",p+Vector3(cos(a)*0.45,1.3,sin(a)*0.45),Vector3(0.16,1.4,0.42),Color(0.16,0.38,0.23))
   leaf.rotation.z = -cos(a)*0.6
   leaf.rotation.x = sin(a)*0.6

func _build_lanterns() -> void:
 for p in [Vector3(-5,4.5,-12.4),Vector3(5,4.5,-12.4),Vector3(-12.4,4.5,0),Vector3(12.4,4.5,0)]:
  _make_box("Hanging lantern",p,Vector3(0.48,0.7,0.48),Color(0.91,0.58,0.18))
  var light := OmniLight3D.new()
  light.position = p+Vector3(0,-0.55,0)
  light.light_color = Color(1.0,0.62,0.27)
  light.light_energy = 0.65
  light.omni_range = 5
  world_root.add_child(light)

func _build_player() -> void:
 player = CharacterBody3D.new()
 player.name = "Player"
 player.position = Vector3(0,0.2,8)
 add_child(player)
 var robe := StandardMaterial3D.new()
 robe.albedo_color = OUTFIT_COLORS[0]
 robe.roughness = 0.88
 player_robe_material = robe
 var trim := StandardMaterial3D.new()
 trim.albedo_color = Color(0.91,0.70,0.37)
 trim.metallic = 0.22
 trim.roughness = 0.42
 var skin := StandardMaterial3D.new()
 skin.albedo_color = Color(0.70,0.45,0.31)
 skin.roughness = 0.9
 var dark := StandardMaterial3D.new()
 dark.albedo_color = Color(0.12,0.075,0.055)
 var shoe_mat := StandardMaterial3D.new()
 shoe_mat.albedo_color = Color(0.30,0.12,0.07)
 shoe_mat.roughness = 0.72

 # Tailored djellaba silhouette with a wider hem and raised collar.
 var robe_body := MeshInstance3D.new()
 var robe_mesh := CylinderMesh.new()
 robe_mesh.top_radius = 0.31
 robe_mesh.bottom_radius = 0.52
 robe_mesh.height = 1.35
 robe_body.mesh = robe_mesh
 robe_body.position.y = 0.91
 robe_body.material_override = robe
 robe_body.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
 player.add_child(robe_body)
 var collar := MeshInstance3D.new()
 var collar_mesh := TorusMesh.new()
 collar_mesh.inner_radius = 0.19
 collar_mesh.outer_radius = 0.235
 collar.mesh = collar_mesh
 collar.position.y = 1.57
 collar.rotation.x = PI/2.0
 collar.material_override = trim
 player.add_child(collar)

 # Fine vertical embroidery and front fastening.
 for side in [-1.0,1.0]:
  var seam := MeshInstance3D.new()
  var seam_mesh := CylinderMesh.new()
  seam_mesh.top_radius = 0.018
  seam_mesh.bottom_radius = 0.018
  seam_mesh.height = 0.94
  seam.mesh = seam_mesh
  seam.position = Vector3(side*0.115,1.02,-0.302)
  seam.material_override = trim
  player.add_child(seam)
 for i in range(4):
  var button := MeshInstance3D.new()
  var button_mesh := SphereMesh.new()
  button_mesh.radius = 0.035
  button.mesh = button_mesh
  button.position = Vector3(0,1.43-float(i)*0.16,-0.325)
  button.material_override = trim
  player.add_child(button)

 var belt := MeshInstance3D.new()
 var belt_mesh := CylinderMesh.new()
 belt_mesh.top_radius = 0.405
 belt_mesh.bottom_radius = 0.405
 belt_mesh.height = 0.10
 belt.mesh = belt_mesh
 belt.position.y = 0.80
 belt.material_override = trim
 player.add_child(belt)

 # Head, hair, cap and simple readable facial features.
 var head := MeshInstance3D.new()
 var head_mesh := SphereMesh.new()
 head_mesh.radius = 0.29
 head_mesh.height = 0.58
 head.mesh = head_mesh
 head.position = Vector3(0,1.82,0)
 head.material_override = skin
 head.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
 player.add_child(head)
 var hair := MeshInstance3D.new()
 var hair_mesh := SphereMesh.new()
 hair_mesh.radius = 0.295
 hair_mesh.height = 0.34
 hair.mesh = hair_mesh
 hair.position = Vector3(0,2.00,0.015)
 hair.material_override = dark
 player.add_child(hair)
 var cap := MeshInstance3D.new()
 var cap_mesh := CylinderMesh.new()
 cap_mesh.top_radius = 0.22
 cap_mesh.bottom_radius = 0.25
 cap_mesh.height = 0.16
 cap.mesh = cap_mesh
 cap.position.y = 2.13
 cap.material_override = trim
 player.add_child(cap)
 for side in [-1.0,1.0]:
  var eye := MeshInstance3D.new()
  var eye_mesh := SphereMesh.new()
  eye_mesh.radius = 0.035
  eye.mesh = eye_mesh
  eye.position = Vector3(side*0.105,1.87,-0.255)
  eye.material_override = dark
  player.add_child(eye)
 # Feminine Moroccan styling for Malouka: long side locks, earrings and mdamma.
 for side in [-1.0,1.0]:
  var lock := MeshInstance3D.new()
  var lock_mesh := CylinderMesh.new()
  lock_mesh.top_radius = 0.075
  lock_mesh.bottom_radius = 0.095
  lock_mesh.height = 0.62
  lock.mesh = lock_mesh
  lock.position = Vector3(side*0.255,1.70,0.015)
  lock.material_override = dark
  player.add_child(lock)
  var earring := MeshInstance3D.new()
  var earring_mesh := SphereMesh.new()
  earring_mesh.radius = 0.055
  earring.mesh = earring_mesh
  earring.position = Vector3(side*0.285,1.72,-0.035)
  earring.material_override = trim
  player.add_child(earring)
 var mdamma := MeshInstance3D.new()
 var mdamma_mesh := SphereMesh.new()
 mdamma_mesh.radius = 0.13
 mdamma.mesh = mdamma_mesh
 mdamma.scale = Vector3(1.0,0.72,0.45)
 mdamma.position = Vector3(0,0.81,-0.405)
 mdamma.material_override = trim
 player.add_child(mdamma)
 for side in [-1.0,1.0]:
  var cuff := MeshInstance3D.new()
  var cuff_mesh := TorusMesh.new()
  cuff_mesh.inner_radius = 0.13
  cuff_mesh.outer_radius = 0.17
  cuff.mesh = cuff_mesh
  cuff.position = Vector3(side*0.43,1.08,0)
  cuff.rotation.y = PI/2.0
  cuff.material_override = trim
  player.add_child(cuff)

 left_arm = _make_limb("Left djellaba sleeve",Vector3(-0.43,1.40,0),0.16,0.72,robe)
 right_arm = _make_limb("Right djellaba sleeve",Vector3(0.43,1.40,0),0.16,0.72,robe)
 left_leg = _make_limb("Left leg",Vector3(-0.19,0.42,0),0.15,0.72,skin)
 right_leg = _make_limb("Right leg",Vector3(0.19,0.42,0),0.15,0.72,skin)
 for side in [-1.0,1.0]:
  var shoe := MeshInstance3D.new()
  var shoe_mesh := SphereMesh.new()
  shoe_mesh.radius = 0.19
  shoe_mesh.height = 0.16
  shoe.mesh = shoe_mesh
  shoe.position = Vector3(side*0.19,0.12,-0.10)
  shoe.scale = Vector3(1.0,0.7,1.45)
  shoe.material_override = shoe_mat
  player.add_child(shoe)

 var collision := CollisionShape3D.new()
 var capsule := CapsuleShape3D.new()
 capsule.radius = 0.38
 capsule.height = 1.9
 collision.shape = capsule
 collision.position.y = 0.95
 player.add_child(collision)
 camera = Camera3D.new()
 camera.current = true
 camera.fov = 68
 add_child(camera)
 camera.global_position = player.global_position+Vector3(0,4,7)

func _make_limb(label: String,pos: Vector3,radius: float,height: float,material: Material) -> Node3D:
 var pivot := Node3D.new()
 pivot.name = label
 pivot.position = pos
 player.add_child(pivot)
 var visual := MeshInstance3D.new()
 var mesh := CapsuleMesh.new()
 mesh.radius = radius
 mesh.height = height
 visual.mesh = mesh
 visual.position.y = -height*0.34
 visual.material_override = material
 visual.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_ON
 pivot.add_child(visual)
 return pivot

func _update_camera(delta: float) -> void:
 if not is_instance_valid(player): return
 var offset := Vector3(sin(yaw)*7.0,3.8+pitch*2.0,cos(yaw)*7.0)
 camera.global_position = camera.global_position.lerp(player.global_position+offset,1.0-exp(-5.0*delta))
 camera.look_at(player.global_position+Vector3(0,1.0,0),Vector3.UP)

func _build_interface() -> void:
 var layer := CanvasLayer.new()
 layer.layer = 10
 add_child(layer)
 var screen := get_viewport().get_visible_rect().size
 var safe_margin := 24.0

 # Mission card: compact, translucent game HUD.
 var panel := PanelContainer.new()
 panel.position = Vector2(safe_margin,safe_margin)
 panel.custom_minimum_size = Vector2(360,112)
 var panel_style := StyleBoxFlat.new()
 panel_style.bg_color = Color(0.035,0.075,0.085,0.82)
 panel_style.border_color = Color(0.78,0.62,0.34,0.95)
 panel_style.set_border_width_all(2)
 panel_style.set_corner_radius_all(14)
 panel_style.content_margin_left = 16
 panel_style.content_margin_right = 16
 panel_style.content_margin_top = 10
 panel_style.content_margin_bottom = 10
 panel.add_theme_stylebox_override("panel",panel_style)
 layer.add_child(panel)
 var column := VBoxContainer.new()
 column.add_theme_constant_override("separation",5)
 panel.add_child(column)
 var title := Label.new()
 title.text = "✦ MALOUKA.MR ✦\nرحلة في التراث المغربي"
 title.add_theme_color_override("font_color",Color(0.98,0.83,0.55))
 title.add_theme_font_size_override("font_size",22)
 column.add_child(title)
 mission_label = Label.new()
 mission_label.add_theme_color_override("font_color",Color(1,1,1))
 mission_label.add_theme_font_size_override("font_size",16)
 column.add_child(mission_label)
 progress_label = Label.new()
 progress_label.add_theme_color_override("font_color",Color(0.68,0.88,0.82))
 progress_label.add_theme_font_size_override("font_size",14)
 column.add_child(progress_label)

 # Discovery notification panel.
 var hint_panel := PanelContainer.new()
 hint_panel.position = Vector2(safe_margin,142)
 hint_panel.custom_minimum_size = Vector2(380,74)
 var hint_style := StyleBoxFlat.new()
 hint_style.bg_color = Color(0.035,0.075,0.085,0.72)
 hint_style.border_color = Color(0.65,0.55,0.36,0.75)
 hint_style.set_border_width_all(1)
 hint_style.set_corner_radius_all(10)
 hint_style.content_margin_left = 12
 hint_style.content_margin_right = 12
 hint_style.content_margin_top = 8
 hint_style.content_margin_bottom = 8
 hint_panel.add_theme_stylebox_override("panel",hint_style)
 layer.add_child(hint_panel)
 hint_label = Label.new()
 hint_label.custom_minimum_size = Vector2(350,58)
 hint_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 hint_label.add_theme_color_override("font_color",Color(1,0.97,0.88))
 hint_label.add_theme_font_size_override("font_size",15)
 hint_panel.add_child(hint_label)

 # Mini-map style compass card (a real radar can be added after world navigation is built).
 var map_panel := PanelContainer.new()
 map_panel.position = Vector2(screen.x-154,safe_margin)
 map_panel.custom_minimum_size = Vector2(130,130)
 var map_style := StyleBoxFlat.new()
 map_style.bg_color = Color(0.035,0.075,0.085,0.82)
 map_style.border_color = Color(0.78,0.62,0.34,0.95)
 map_style.set_border_width_all(2)
 map_style.set_corner_radius_all(65)
 map_panel.add_theme_stylebox_override("panel",map_style)
 layer.add_child(map_panel)
 var map_label := Label.new()
 map_label.text = "N\n✦\nقاعة الأزياء"
 map_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 map_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
 map_label.add_theme_color_override("font_color",Color(0.98,0.83,0.55))
 map_label.add_theme_font_size_override("font_size",14)
 map_panel.add_child(map_label)

 # Virtual joystick and action button.
 joystick_base = ColorRect.new()
 joystick_base.color = Color(0.06,0.10,0.12,0.42)
 joystick_base.size = Vector2(150,150)
 joystick_base.position = Vector2(34,screen.y-198)
 joystick_base.mouse_filter = Control.MOUSE_FILTER_IGNORE
 layer.add_child(joystick_base)
 var ring := Panel.new()
 ring.position = joystick_base.position
 ring.size = joystick_base.size
 var ring_style := StyleBoxFlat.new()
 ring_style.bg_color = Color(0,0,0,0)
 ring_style.border_color = Color(0.88,0.72,0.43,0.75)
 ring_style.set_border_width_all(3)
 ring_style.set_corner_radius_all(75)
 ring.add_theme_stylebox_override("panel",ring_style)
 ring.mouse_filter = Control.MOUSE_FILTER_IGNORE
 layer.add_child(ring)
 joystick_knob = ColorRect.new()
 joystick_knob.color = Color(0.88,0.72,0.43,0.9)
 joystick_knob.size = Vector2(62,62)
 joystick_knob.position = joystick_base.position+Vector2(44,44)
 joystick_knob.mouse_filter = Control.MOUSE_FILTER_IGNORE
 layer.add_child(joystick_knob)
 interact_button = Button.new()
 interact_button.text = "اكتشف"
 interact_button.position = Vector2(screen.x-178,screen.y-126)
 interact_button.size = Vector2(142,78)
 interact_button.add_theme_font_size_override("font_size",22)
 var button_style := StyleBoxFlat.new()
 button_style.bg_color = Color(0.13,0.36,0.34,0.94)
 button_style.border_color = Color(0.98,0.79,0.42)
 button_style.set_border_width_all(2)
 button_style.set_corner_radius_all(18)
 button_style.content_margin_left = 10
 button_style.content_margin_right = 10
 interact_button.add_theme_stylebox_override("normal",button_style)
 var pressed_style := button_style.duplicate()
 pressed_style.bg_color = Color(0.22,0.48,0.43,1)
 interact_button.add_theme_stylebox_override("pressed",pressed_style)
 interact_button.add_theme_color_override("font_color",Color(1,0.96,0.82))
 interact_button.pressed.connect(_interact)
 layer.add_child(interact_button)
 music_button = Button.new()
 music_button.text = "♫ الموسيقى: تعمل"
 music_button.position = Vector2(safe_margin,screen.y-94)
 music_button.size = Vector2(180,54)
 music_button.add_theme_font_size_override("font_size",15)
 music_button.add_theme_color_override("font_color",Color(1,0.96,0.82))
 var music_style := StyleBoxFlat.new()
 music_style.bg_color = Color(0.035,0.075,0.085,0.84)
 music_style.border_color = Color(0.78,0.62,0.34,0.95)
 music_style.set_border_width_all(2)
 music_style.set_corner_radius_all(12)
 music_button.add_theme_stylebox_override("normal",music_style)
 music_button.add_theme_stylebox_override("pressed",music_style)
 music_button.pressed.connect(_toggle_music)
 layer.add_child(music_button)
 outfit_button = Button.new()
 outfit_button.text = "اللباس: "+OUTFIT_NAMES[0]
 outfit_button.position = Vector2(safe_margin+194.0,screen.y-94.0)
 outfit_button.size = Vector2(190,54)
 outfit_button.add_theme_font_size_override("font_size",14)
 outfit_button.add_theme_color_override("font_color",Color(1,0.96,0.82))
 var outfit_style := StyleBoxFlat.new()
 outfit_style.bg_color = Color(0.035,0.075,0.085,0.84)
 outfit_style.border_color = Color(0.78,0.62,0.34,0.95)
 outfit_style.set_border_width_all(2)
 outfit_style.set_corner_radius_all(12)
 outfit_button.add_theme_stylebox_override("normal",outfit_style)
 outfit_button.add_theme_stylebox_override("pressed",outfit_style)
 outfit_button.pressed.connect(_cycle_outfit)
 layer.add_child(outfit_button)

 # Cultural knowledge challenge panel, shown only when an NPC starts a quiz.
 quiz_panel = PanelContainer.new()
 quiz_panel.visible = false
 var quiz_width: float = minf(560.0,screen.x-32.0)
 var quiz_height: float = minf(390.0,screen.y-48.0)
 quiz_panel.position = Vector2((screen.x-quiz_width)/2.0,(screen.y-quiz_height)/2.0)
 quiz_panel.custom_minimum_size = Vector2(quiz_width,quiz_height)
 var quiz_style := StyleBoxFlat.new()
 quiz_style.bg_color = Color(0.035,0.075,0.085,0.97)
 quiz_style.border_color = Color(0.91,0.70,0.36,1)
 quiz_style.set_border_width_all(3)
 quiz_style.set_corner_radius_all(18)
 quiz_style.content_margin_left = 22
 quiz_style.content_margin_right = 22
 quiz_style.content_margin_top = 18
 quiz_style.content_margin_bottom = 18
 quiz_panel.add_theme_stylebox_override("panel",quiz_style)
 layer.add_child(quiz_panel)
 var quiz_column := VBoxContainer.new()
 quiz_column.add_theme_constant_override("separation",12)
 quiz_panel.add_child(quiz_column)
 var quiz_title := Label.new()
 quiz_title.text = "تحدي تاريخ وثقافة المغرب"
 quiz_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 quiz_title.add_theme_color_override("font_color",Color(0.98,0.83,0.55))
 quiz_title.add_theme_font_size_override("font_size",23)
 quiz_column.add_child(quiz_title)
 quiz_label = Label.new()
 quiz_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 quiz_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 quiz_label.add_theme_color_override("font_color",Color(1,0.97,0.88))
 quiz_label.add_theme_font_size_override("font_size",17)
 quiz_column.add_child(quiz_label)
 for i in range(3):
  var answer_button := Button.new()
  answer_button.custom_minimum_size = Vector2(0,42)
  answer_button.add_theme_font_size_override("font_size",15)
  answer_button.add_theme_color_override("font_color",Color(1,0.96,0.82))
  answer_button.pressed.connect(_answer_quiz.bind(i))
  quiz_column.add_child(answer_button)
  quiz_buttons.append(answer_button)
 var help := Label.new()
 help.text = "حرّك العصا للاستكشاف  •  اسحب الشاشة لتدوير الكاميرا"
 help.position = Vector2(210,screen.y-42)
 help.size = Vector2(max(260.0,screen.x-420.0),30)
 help.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 help.add_theme_color_override("font_color",Color(1,1,1,0.78))
 help.add_theme_font_size_override("font_size",13)
 layer.add_child(help)

func _input(event: InputEvent) -> void:
 if event is InputEventScreenTouch:
  if event.pressed:
   # Only touches inside the joystick zone control movement; the music and
   # outfit buttons at the bottom-left must remain independently tappable.
   var joystick_zone := joystick_base.get_global_rect().grow(18.0)
   if joystick_zone.has_point(event.position):
    joystick_active = true
    joystick_origin = joystick_base.position+joystick_base.size/2.0
    _update_joystick(event.position)
   elif event.position.x >= get_viewport().get_visible_rect().size.x*0.48:
    look_touch = event.index
  else:
   if event.index == look_touch:
    look_touch = -1
   if joystick_active:
    joystick_active = false
    move_vector = Vector2.ZERO
    joystick_knob.position = joystick_base.position+Vector2(44,44)
 elif event is InputEventScreenDrag:
  if joystick_active:
   _update_joystick(event.position)
  elif event.index == look_touch:
   yaw -= event.relative.x*0.008
   pitch = clamp(pitch-event.relative.y*0.004,-0.55,0.45)
 elif event is InputEventMouseMotion and Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
  yaw -= event.relative.x*0.006
  pitch = clamp(pitch-event.relative.y*0.003,-0.55,0.45)
 elif event is InputEventKey and event.pressed:
  if event.keycode == KEY_E or event.keycode == KEY_SPACE: _interact()
  if event.keycode == KEY_W: move_vector.y = -1
  if event.keycode == KEY_S: move_vector.y = 1
  if event.keycode == KEY_A: move_vector.x = -1
  if event.keycode == KEY_D: move_vector.x = 1
 elif event is InputEventKey and not event.pressed:
  if event.keycode in [KEY_W,KEY_S]: move_vector.y = 0
  if event.keycode in [KEY_A,KEY_D]: move_vector.x = 0

func _update_joystick(pos: Vector2) -> void:
 var delta := pos-joystick_origin
 if delta.length() > 55: delta = delta.normalized()*55
 move_vector = Vector2(delta.x/55.0,delta.y/55.0)
 joystick_knob.position = joystick_origin+delta-joystick_knob.size/2.0

func _find_nearby_object() -> void:
 nearby_object = null
 nearby_npc = null
 var nearest := 999.0
 for child in world_root.get_children():
  if child is Area3D:
   var dist: float = player.global_position.distance_to(child.global_position)
   if dist < INTERACT_DISTANCE and dist < nearest:
    if child.has_meta("heritage_data"):
     nearest = dist
     nearby_object = child
     nearby_npc = null
    elif child.has_meta("npc_talk"):
     nearest = dist
     nearby_npc = child
     nearby_object = null
 interact_button.disabled = nearby_object == null and nearby_npc == null
 interact_button.text = "تحدثي" if nearby_npc != null else ("اكتشفي" if nearby_object != null else "تفاعل")

func _interact() -> void:
 if is_instance_valid(nearby_npc):
  _show_hint(nearby_npc.get_meta("npc_name")+"\n"+nearby_npc.get_meta("npc_talk"))
  _start_quiz()
  return
 if not is_instance_valid(nearby_object):
  _show_hint("اقتربي من منصة العرض أو مرشدة الأزياء للتفاعل.")
  return
 var data: Dictionary = nearby_object.get_meta("heritage_data")
 var item_id: String = data.id
 if collected.has(item_id):
  _show_hint(data.name+"\n"+data.description)
  return
 collected[item_id] = true
 _play_ui_chime(true)
 discoveries += 1
 _save_progress()
 _update_progress()
 _show_hint("اكتشاف جديد: "+data.name+"\n"+data.description+"\nأحسنت! حصلت على نجمة تراثية.")

func _start_quiz() -> void:
 if current_level > LEVELS.size():
  _show_hint("تهانينا! أكملتِ المستويات الثلاثين كلها.")
  return
 quiz_index = 0
 quiz_score = 0
 answer_streak = 0
 quiz_active = true
 level_passed = false
 move_vector = Vector2.ZERO
 joystick_active = false
 quiz_panel.visible = true
 _show_quiz_question()

func _show_quiz_question() -> void:
 if quiz_index >= _active_quiz().size():
  var required := 3
  if current_level > 10:
   required = 5
  if current_level > 20:
   required = 7
  level_passed = quiz_score >= required
  if level_passed:
   var earned_stars := 1
   if quiz_score == _active_quiz().size():
    earned_stars = 2
   quiz_label.text = "نجحتي في المستوى %d!\n%s\nالنتيجة: %d/%d\nالنجوم المكتسبة: %d\nالمستوى التالي مفتوح!" % [current_level,LEVELS[current_level-1].name,quiz_score,_active_quiz().size(),earned_stars]
   discoveries += earned_stars
   current_level += 1
   _save_progress()
   _update_progress()
   _play_ui_chime(true)
  else:
   quiz_label.text = "باقي شوية!\n%s\nنتيجتك %d/%d والمطلوب %d. عاودي المحاولة لفتح المستوى." % [LEVELS[current_level-1].name,quiz_score,_active_quiz().size(),required]
   _play_ui_chime(false)
  for button in quiz_buttons:
   button.visible = false
  var finish := Button.new()
  finish.text = "متابعة"
  finish.custom_minimum_size = Vector2(0,48)
  finish.pressed.connect(_close_quiz)
  quiz_panel.get_child(0).add_child(finish)
  return
 var item: Dictionary = _active_quiz()[(quiz_index+current_level-1)%_active_quiz().size()]
 quiz_label.text = "المستوى %d / %d  |  السؤال %d / %d\n%s\n%s" % [current_level,LEVELS.size(),quiz_index+1,_active_quiz().size(),LEVELS[current_level-1].name,item.q]
 var answer_shift := (current_level+quiz_index)%quiz_buttons.size()
 for i in range(quiz_buttons.size()):
  quiz_buttons[i].visible = true
  quiz_buttons[i].text = item.a[(i+answer_shift)%quiz_buttons.size()]

func _answer_quiz(answer: int) -> void:
 if not quiz_active or quiz_index >= _active_quiz().size():
  return
 var item: Dictionary = _active_quiz()[(quiz_index+current_level-1)%_active_quiz().size()]
 var answer_shift := (current_level+quiz_index)%quiz_buttons.size()
 var correct_button := (int(item.correct)-answer_shift+quiz_buttons.size())%quiz_buttons.size()
 if answer == correct_button:
  quiz_score += 1
  answer_streak += 1
  _play_ui_chime(true)
  if answer_streak >= 3:
   discoveries += 1
   answer_streak = 0
   _save_progress()
   _update_progress()
   _show_hint("سلسلة رائعة! ثلاث إجابات صحيحة متتالية. ربحتِ نجمة تراثية إضافية! "+item.why)
  else:
   _show_hint("إجابة صحيحة! سلسلة الإجابات: %d/3. %s" % [answer_streak,item.why])
 else:
  answer_streak = 0
  _play_ui_chime(false)
  _show_hint("انتهت السلسلة، لا بأس! تعلمي من التفسير وحاولي مجدداً. "+item.why)
 quiz_index += 1
 _show_quiz_question()

func _close_quiz() -> void:
 quiz_active = false
 quiz_panel.visible = false
 for child in quiz_panel.get_child(0).get_children():
  if child is Button and child not in quiz_buttons:
   child.queue_free()
 for button in quiz_buttons:
  button.visible = true
 _show_hint("المستوى التالي: " + (LEVELS[mini(current_level,LEVELS.size())-1].name) + "")

func _update_progress() -> void:
 var shown_level := mini(current_level,LEVELS.size())
 var level_data: Dictionary = LEVELS[shown_level-1]
 progress_label.text = "المستوى: %d / %d   النجوم: %d" % [shown_level,LEVELS.size(),discoveries]
 mission_label.text = level_data.group+" — "+level_data.name+"\n"+level_data.goal
 if current_level > LEVELS.size():
  mission_label.text = "تهانينا! أكملتِ جميع مستويات مالوكا."

func _show_hint(message: String) -> void:
 hint_label.text = message

func _save_progress() -> void:
 var config := ConfigFile.new()
 config.set_value("progress","collected",collected)
 config.set_value("progress","discoveries",discoveries)
 config.set_value("progress","current_level",current_level)
 config.save(SAVE_PATH)

func _load_progress() -> void:
 var config := ConfigFile.new()
 if config.load(SAVE_PATH) == OK:
  collected = config.get_value("progress","collected",{})
  discoveries = config.get_value("progress","discoveries",0)
  current_level = clampi(int(config.get_value("progress","current_level",1)),1,LEVELS.size()+1)
