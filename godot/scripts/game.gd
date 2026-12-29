extends Control

const SAVE_PATH := "user://malouka_2d_progress.cfg"
const LEVEL_NAMES := [
 "اختيار القفطان","أسرار التكشيطة","فن الطرز المغربي","تنسيق المضمة والحلي",
 "ألوان وأقمشة مغربية","قفطان المناسبات","تفاصيل الخياطة","تحدي المصممة",
 "الجلباب المغربي","الجبادور والبلغة","الطرز الرجالي","أناقة المناسبات",
 "مبادئ الزليج","النجمة الثمانية","التناظر الهندسي","تركيب الألوان",
 "ترتيب القطع","معلم الزليج","مدن الصناعة التقليدية","تاريخ الدول المغربية",
 "شخصيات تاريخية","المعالم التاريخية","العمارة المغربية","الموسيقى والتراث",
 "العادات والمناسبات","تحدي المدن المغربية","رحلة عبر التاريخ","خبيرة التراث",
 "الماستر المغربي","أسطورة مالوكا"
]
const GROUPS := ["الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء النسائية","الأزياء الرجالية","الأزياء الرجالية","الأزياء الرجالية","الأزياء الرجالية","فن الزليج","فن الزليج","فن الزليج","فن الزليج","فن الزليج","فن الزليج","الثقافة المغربية","التاريخ المغربي","التاريخ المغربي","التاريخ المغربي","الثقافة المغربية","الثقافة المغربية","الثقافة المغربية","الثقافة المغربية","التاريخ المغربي","تحدي شامل","تحدي شامل","التحدي النهائي"]
const QUESTIONS := [
 {"q":"ما القطعة التي تُستعمل لإبراز خصر التكشيطة؟","a":["المضمة","البلغة","الطاقية"],"c":0,"why":"المضمة حزام تقليدي يزيّن التكشيطة."},
 {"q":"أي وصف أقرب إلى التكشيطة المغربية؟","a":["طبقات متناسقة","لباس رياضي","عباءة قصيرة فقط"],"c":0,"why":"تشتهر التكشيطة بتناسق طبقاتها وتفاصيلها."},
 {"q":"ما اسم اللباس الرجالي المغربي ذي القلنسوة؟","a":["الجلباب","الحايك","التكشيطة"],"c":0,"why":"الجلباب معروف بغطاء الرأس."},
 {"q":"أي حرفة تزيّن القفطان بالخيوط؟","a":["الطرز","الدباغة","الفخار"],"c":0,"why":"الطرز من فنون تزيين الألبسة."},
 {"q":"ما اسم الحذاء التقليدي المغربي؟","a":["البلغة","المضمة","السلهام"],"c":0,"why":"البلغة حذاء تقليدي جلدي."},
 {"q":"ما الذي يساعد على اختيار قماش القفطان؟","a":["الخامة والمناسبة والراحة","اللون وحده","الثقل فقط"],"c":0,"why":"الاختيار الجيد يراعي الخامة والمناسبة والراحة."},
 {"q":"مم تتكون لوحة الزليج المغربي؟","a":["قطع خزفية صغيرة","خيوط صوف","زجاج شفاف فقط"],"c":0,"why":"تُركب قطع خزفية صغيرة لتكوين الزخارف."},
 {"q":"أي شكل يظهر كثيراً في الزخرفة المغربية؟","a":["النجمة الثمانية","المثلث المنفرد","خط مستقيم فقط"],"c":0,"why":"النجمة الثمانية عنصر معروف في الزخرفة الهندسية."},
 {"q":"ما المقصود بالتناظر في الزليج؟","a":["تكرار منظم حول محور أو مركز","خلط عشوائي","لون واحد فقط"],"c":0,"why":"التناظر ينظم تكرار الأشكال."},
 {"q":"أي مدينة اشتهرت بصناعة الزليج؟","a":["فاس","الداخلة","العيون"],"c":0,"why":"فاس من المراكز المشهورة بصناعة الزليج."},
 {"q":"من ارتبط بتأسيس الدولة الإدريسية؟","a":["إدريس الأول","يوسف بن تاشفين","مولاي إسماعيل"],"c":0,"why":"ارتبط تأسيس الدولة الإدريسية بإدريس الأول."},
 {"q":"أي مدينة أسسها المرابطون وجعلوها مركزاً لدولتهم؟","a":["مراكش","طنجة","تطوان"],"c":0,"why":"أسس المرابطون مراكش."},
 {"q":"ما اسم معركة الملوك الثلاثة؟","a":["وادي المخازن","أنوال","إيسلي"],"c":0,"why":"تعرف بمعركة وادي المخازن."},
 {"q":"أي سلطان اتخذ مكناس عاصمة؟","a":["مولاي إسماعيل","محمد الخامس","الحسن الأول"],"c":0,"why":"اتخذ مولاي إسماعيل مكناس عاصمة."},
 {"q":"ما اسم الموقع الأثري قرب مكناس؟","a":["وليلي","شالة","ليكسوس"],"c":0,"why":"وليلي موقع أثري مهم قرب مكناس."},
 {"q":"أي فن موسيقي ارتبط بالتراث الأندلسي في المغرب؟","a":["الموسيقى الأندلسية","الأوبرا الإيطالية","الروك"],"c":0,"why":"الموسيقى الأندلسية جزء من التراث المغربي."}
]

var level := 1
var stars := 0
var dress_color := 0
var accessory := 0
var quiz_index := 0
var score := 0
var streak := 0
var screen_name := "home"
var root_box: VBoxContainer
var info_label: Label
var dress_canvas: Control
var palette := [Color("#087e83"),Color("#9d244d"),Color("#c59a3b"),Color("#283f75"),Color("#eee2c7"),Color("#6b477e")]
var palette_names := ["فيروزي","عنابي","ذهبي","أزرق ملكي","عاجي","بنفسجي"]
var answer_buttons: Array[Button] = []

func _ready() -> void:
 _load_game()
 _show_home()

func _clear() -> void:
 for child in get_children():
  child.queue_free()
 root_box = null
 answer_buttons.clear()

func _base(title_text: String, subtitle_text: String) -> void:
 _clear()
 var bg := ColorRect.new()
 bg.color = Color("#101b29")
 bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 add_child(bg)
 var margin := MarginContainer.new()
 margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
 margin.add_theme_constant_override("margin_left",22)
 margin.add_theme_constant_override("margin_right",22)
 margin.add_theme_constant_override("margin_top",18)
 margin.add_theme_constant_override("margin_bottom",18)
 add_child(margin)
 root_box = VBoxContainer.new()
 root_box.add_theme_constant_override("separation",12)
 margin.add_child(root_box)
 var heading := Label.new()
 heading.text = "✦ MALOUKA.MR ✦"
 heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 heading.add_theme_font_size_override("font_size",22)
 heading.add_theme_color_override("font_color",Color("#e8c77e"))
 root_box.add_child(heading)
 var title := Label.new()
 title.text = title_text
 title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 title.add_theme_font_size_override("font_size",30)
 title.add_theme_color_override("font_color",Color("#fff0d2"))
 root_box.add_child(title)
 var sub := Label.new()
 sub.text = subtitle_text
 sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
 sub.add_theme_color_override("font_color",Color("#c6d5d8"))
 sub.add_theme_font_size_override("font_size",15)
 root_box.add_child(sub)
 var line := ColorRect.new()
 line.custom_minimum_size.y = 2
 line.color = Color("#bd9651")
 root_box.add_child(line)

func _button(label: String, callback: Callable) -> Button:
 var b := Button.new()
 b.text = label
 b.custom_minimum_size = Vector2(0,52)
 b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 b.add_theme_font_size_override("font_size",18)
 b.add_theme_color_override("font_color",Color("#fff4dc"))
 var normal := StyleBoxFlat.new()
 normal.bg_color = Color("#1c5558")
 normal.border_color = Color("#d2ad65")
 normal.set_border_width_all(2)
 normal.set_corner_radius_all(12)
 normal.content_margin_left = 10
 normal.content_margin_right = 10
 b.add_theme_stylebox_override("normal",normal)
 var hover := normal.duplicate()
 hover.bg_color = Color("#287477")
 b.add_theme_stylebox_override("hover",hover)
 b.pressed.connect(callback)
 return b

func _show_home() -> void:
 screen_name = "home"
 _base("رحلة في أناقة المغرب","لعبة ثنائية الأبعاد تجمع تصميم الأزياء والألغاز والمعرفة بالتراث المغربي.")
 var hero := Label.new()
 hero.text = "👑\nالقفطان • التكشيطة • الزليج • حكايات المغرب"
 hero.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 hero.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
 hero.custom_minimum_size.y = 105
 hero.add_theme_font_size_override("font_size",22)
 hero.add_theme_color_override("font_color",Color("#e7c77f"))
 root_box.add_child(hero)
 var progress := Label.new()
 progress.text = "تقدمك: %d / 30 مستوى     ★ %d نجمة" % [mini(level-1,30),stars]
 progress.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 progress.add_theme_font_size_override("font_size",17)
 progress.add_theme_color_override("font_color",Color("#ffffff"))
 root_box.add_child(progress)
 root_box.add_child(_button("ابدئي رحلة مالوكا",_show_levels))
 root_box.add_child(_button("استوديو تصميم القفطان",_show_studio))
 root_box.add_child(_button("لغز الزليج المغربي",_show_zellij))
 root_box.add_child(_button("دليل التراث المغربي",_show_guide))
 root_box.add_child(_button("إعادة ضبط التقدم",_reset_progress))

func _show_levels() -> void:
 screen_name = "levels"
 _base("خريطة الرحلة","كل مرحلة تفتح بعد اجتياز السابقة. تزداد الصعوبة تدريجياً.")
 var scroll := ScrollContainer.new()
 scroll.size_flags_vertical = Control.SIZE_EXPAND_FILL
 root_box.add_child(scroll)
 var list := VBoxContainer.new()
 list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
 list.add_theme_constant_override("separation",7)
 scroll.add_child(list)
 for i in range(30):
  var status := "✓" if i < level-1 else ("▶" if i == level-1 else "🔒")
  var b := _button("%s   %02d  •  %s" % [status,i+1,LEVEL_NAMES[i]],_play_level.bind(i+1))
  b.disabled = i >= level
  list.add_child(b)
 root_box.add_child(_button("رجوع",_show_home))

func _play_level(n: int) -> void:
 if n > level: return
 if n <= 8 or (n >= 9 and n <= 12):
  _show_studio()
 elif n <= 18:
  _show_zellij()
 else:
  _start_quiz(n)

func _show_studio() -> void:
 screen_name = "studio"
 _base("استوديو الأزياء المغربية","اختاري اللون والزخرفة والإكسسوارات، وشاهدي الإطلالة تتغير مباشرة.")
 dress_canvas = Control.new()
 dress_canvas.custom_minimum_size = Vector2(0,300)
 dress_canvas.size_flags_vertical = Control.SIZE_EXPAND_FILL
 dress_canvas.draw.connect(_draw_dress)
 root_box.add_child(dress_canvas)
 var color_row := HBoxContainer.new()
 color_row.add_theme_constant_override("separation",5)
 root_box.add_child(color_row)
 for i in range(palette.size()):
  var b := Button.new()
  b.text = palette_names[i]
  b.custom_minimum_size = Vector2(0,43)
  b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
  b.add_theme_font_size_override("font_size",13)
  b.modulate = palette[i]
  b.pressed.connect(_set_color.bind(i))
  color_row.add_child(b)
 root_box.add_child(_button("تبديل الزخرفة: "+str(accessory+1),_cycle_accessory))
 root_box.add_child(_button("حفظ الإطلالة والعودة",_save_look))
 root_box.add_child(_button("المستويات",_show_levels))

func _draw_dress() -> void:
 if dress_canvas == null: return
 var s := dress_canvas.size
 var center := Vector2(s.x*0.5,s.y*0.52)
 var c: Color = palette[dress_color]
 dress_canvas.draw_rect(Rect2(Vector2(0,0),s),Color("#17283a"))
 for i in range(9):
  var x := s.x*0.12+float(i)*s.x*0.095
  dress_canvas.draw_line(Vector2(x,0),Vector2(x+45,s.y),Color(0.7,0.55,0.32,0.12),1.0)
 # stylized 2D mannequin silhouette and flowing caftan
 dress_canvas.draw_circle(center+Vector2(0,-112),25,Color("#a86f50"))
 dress_canvas.draw_colored_polygon(PackedVector2Array([center+Vector2(-22,-90),center+Vector2(22,-90),center+Vector2(37,-42),center+Vector2(25,15),center+Vector2(-25,15),center+Vector2(-37,-42)]),Color("#e7c68d"))
 dress_canvas.draw_colored_polygon(PackedVector2Array([center+Vector2(-34,-82),center+Vector2(34,-82),center+Vector2(75,112),center+Vector2(-75,112)]),c)
 dress_canvas.draw_line(center+Vector2(0,-80),center+Vector2(0,108),Color("#f3d78d"),4)
 dress_canvas.draw_line(center+Vector2(-28,-55),center+Vector2(28,-55),Color("#e7c68d"),3)
 dress_canvas.draw_rect(Rect2(center+Vector2(-42,-8),Vector2(84,10)),Color("#e4bd68"))
 if accessory % 2 == 0:
  for j in range(7):
   var y := -62.0+float(j)*23.0
   dress_canvas.draw_circle(center+Vector2(-42,y),3.5,Color("#f5d78b"))
   dress_canvas.draw_circle(center+Vector2(42,y),3.5,Color("#f5d78b"))
 else:
  for j in range(5):
   var y := -55.0+float(j)*32.0
   dress_canvas.draw_line(center+Vector2(-35,y),center+Vector2(35,y+8),Color("#f4d58a"),2)
 dress_canvas.draw_string(ThemeDB.fallback_font,Vector2(14,25),"تصميمك: "+palette_names[dress_color],HORIZONTAL_ALIGNMENT_LEFT,-1,16,Color("#fff0d2"))

func _set_color(i: int) -> void:
 dress_color=i
 if dress_canvas: dress_canvas.queue_redraw()

func _cycle_accessory() -> void:
 accessory=(accessory+1)%4
 if dress_canvas: dress_canvas.queue_redraw()
 _show_studio()

func _save_look() -> void:
 stars += 1
 if level <= 12:
  level = mini(level+1,13)
 _save_game()
 _show_result("إطلالة رائعة! حفظتِ تصميمك وربحتِ نجمة. المستوى التالي مفتوح.")

func _show_zellij() -> void:
 screen_name = "zellij"
 _base("ورشة الزليج","اختاري القطعة التي تكمل النمط الهندسي. ركزي على التماثل وتكرار الألوان.")
 var puzzle := Control.new()
 puzzle.custom_minimum_size = Vector2(0,220)
 puzzle.draw.connect(func():
  var s=puzzle.size
  var c=s*0.5
  for i in range(8):
   var a=TAU*float(i)/8.0
   var p=c+Vector2(cos(a),sin(a))*72
   var q=c+Vector2(cos(a+TAU/8.0),sin(a+TAU/8.0))*72
   puzzle.draw_colored_polygon(PackedVector2Array([c,p,q]),[Color("#147d83"),Color("#d2a957"),Color("#244e69"),Color("#9a3d50")][i%4])
  puzzle.draw_circle(c,23,Color("#e9d39b"))
 )
 root_box.add_child(puzzle)
 var prompt := Label.new()
 prompt.text = "ما اللون الذي يوازن النمط؟"
 prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
 prompt.add_theme_font_size_override("font_size",18)
 root_box.add_child(prompt)
 for choice in ["الأزرق","الأحمر","الأخضر"]:
  root_box.add_child(_button(choice,_zellij_answer.bind(choice)))
 root_box.add_child(_button("رجوع",_show_home))

func _zellij_answer(choice: String) -> void:
 if choice == "الأزرق":
  stars += 1
  if level >= 13 and level <= 18:
   level = mini(level+1,19)
  _save_game()
  _show_result("أحسنتِ! لاحظتِ توازن الألوان وربحتِ نجمة. المرحلة التالية مفتوحة.")
 else:
  _show_result("حاولي مرة أخرى. ابحثي عن اللون الذي يوازن النمط.")

func _show_guide() -> void:
 _base("دليل التراث المغربي","تعرفي على عناصر التراث قبل اختبار معلوماتك.")
 var items := [
  "القفطان: لباس مغربي أنيق تتنوع أقمشته وتطريزاته.",
  "التكشيطة: لباس احتفالي متعدد الطبقات يبرز مهارة الخياطة.",
  "المضمة: حزام تقليدي يزين الخصر ويكمل الإطلالة.",
  "الزليج: قطع خزفية ملونة تركب في أنماط هندسية دقيقة.",
  "فاس: مدينة عريقة اشتهرت بالصناعة التقليدية والزليج.",
  "وليلي: موقع أثري مهم يحفظ آثاراً من تاريخ المغرب."
 ]
 for item in items:
  var l := Label.new()
  l.text = "✦ "+item
  l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
  l.add_theme_font_size_override("font_size",17)
  l.add_theme_color_override("font_color",Color("#f4e8d0"))
  root_box.add_child(l)
 root_box.add_child(_button("ابدئي اختبار المعرفة",_start_quiz.bind(level)))
 root_box.add_child(_button("رجوع",_show_home))

func _start_quiz(n: int) -> void:
 screen_name="quiz"
 quiz_index=0
 score=0
 _show_question(n)

func _show_question(n: int) -> void:
 _base("تحدي التراث المغربي","المستوى %d / 30   •   السؤال %d / 8" % [n,quiz_index+1])
 var idx := (n*3+quiz_index)%QUESTIONS.size()
 var item: Dictionary = QUESTIONS[idx]
 var q := Label.new()
 q.text=item.q
 q.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
 q.autowrap_mode=TextServer.AUTOWRAP_WORD_SMART
 q.add_theme_font_size_override("font_size",23)
 q.add_theme_color_override("font_color",Color("#fff0d2"))
 root_box.add_child(q)
 var shift := (n+quiz_index)%3
 for i in range(3):
  var actual := (i+shift)%3
  var b := _button(item.a[actual],_answer.bind(n,actual,int(item.c)))
  root_box.add_child(b)
 root_box.add_child(_button("إلغاء",_show_home))

func _answer(n: int, selected: int, correct: int) -> void:
 if selected == correct:
  score += 1
  streak += 1
  if streak >= 3:
   stars += 1
   streak=0
 else:
  streak=0
 quiz_index += 1
 if quiz_index >= 8:
  var required := 3 if n <= 10 else (5 if n <= 20 else 7)
  if score >= required:
   stars += 2 if score == 8 else 1
   level=maxi(level,n+1)
   _save_game()
   _show_result("نجاح! نتيجتك %d/8. المستوى التالي مفتوح." % score)
  else:
   _show_result("نتيجتك %d/8. المطلوب %d. أعيدي المحاولة." % [score,required])
 else:
  _show_question(n)

func _show_result(message: String) -> void:
 _base("نتيجة التحدي",message)
 root_box.add_child(_button("خريطة المستويات",_show_levels))
 root_box.add_child(_button("الرئيسية",_show_home))

func _reset_progress() -> void:
 level=1
 stars=0
 streak=0
 _save_game()
 _show_home()

func _save_game() -> void:
 var cfg := ConfigFile.new()
 cfg.set_value("game","level",level)
 cfg.set_value("game","stars",stars)
 cfg.save(SAVE_PATH)

func _load_game() -> void:
 var cfg := ConfigFile.new()
 if cfg.load(SAVE_PATH)==OK:
  level=clampi(int(cfg.get_value("game","level",1)),1,31)
  stars=int(cfg.get_value("game","stars",0))
