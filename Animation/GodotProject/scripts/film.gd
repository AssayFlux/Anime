extends Node2D
## Continuous 210-second animatic/blockout. Replace geometric stand-ins with approved
## Krita artwork and rigged character layers during the asset-production stage.

const FPS := 60
const TOTAL_FRAMES := 12600
const WIDTH := 1920
const HEIGHT := 1080
const DURATION := 210.0

const BEATS := [
    {"start": 0.0, "end": 12.0, "name": "Hospital corridor"},
    {"start": 12.0, "end": 22.0, "name": "Apron and staff room"},
    {"start": 22.0, "end": 30.0, "name": "Hospital exit"},
    {"start": 30.0, "end": 42.0, "name": "Winter sunset"},
    {"start": 42.0, "end": 52.0, "name": "Sunset photograph"},
    {"start": 52.0, "end": 62.0, "name": "Journey home"},
    {"start": 62.0, "end": 72.0, "name": "Home arrival"},
    {"start": 72.0, "end": 82.0, "name": "Freshening up"},
    {"start": 82.0, "end": 96.0, "name": "Preparing and eating"},
    {"start": 96.0, "end": 106.0, "name": "Bedtime"},
    {"start": 106.0, "end": 116.0, "name": "Sleep and time passing"},
    {"start": 116.0, "end": 128.0, "name": "Moonlit awakening"},
    {"start": 128.0, "end": 138.0, "name": "Water and hair"},
    {"start": 138.0, "end": 156.0, "name": "Balcony preparation"},
    {"start": 156.0, "end": 168.0, "name": "Balcony reveal"},
    {"start": 168.0, "end": 180.0, "name": "Settle and observe moon"},
    {"start": 180.0, "end": 192.0, "name": "Drawing the moon"},
    {"start": 192.0, "end": 198.0, "name": "Remember New Year"},
    {"start": 198.0, "end": 202.0, "name": "Final countdown"},
    {"start": 202.0, "end": 210.0, "name": "Midnight email and fireworks"}
]

var film_time := 0.0
var camera_drift := Vector2.ZERO
var render_mode := false

func _ready() -> void:
    get_viewport().size = Vector2i(WIDTH, HEIGHT)
    var args := OS.get_cmdline_user_args()
    for arg in args:
        if arg.begins_with("--render-start="):
            render_mode = true
    if render_mode:
        set_process(false)
        call_deferred("_render_cli_range")
    else:
        set_process(true)

func _process(_delta: float) -> void:
    film_time = fposmod(Time.get_ticks_msec() / 1000.0, DURATION)
    queue_redraw()

func set_frame(frame_number: int) -> void:
    film_time = clampf(float(frame_number) / float(FPS), 0.0, DURATION)
    queue_redraw()

func _draw() -> void:
    var beat_index := _beat_at(film_time)
    var p := float(beat_index) / float(BEATS.size() - 1)
    var hospital := film_time < 30.0
    var sunset := film_time >= 30.0 and film_time < 62.0
    var home := film_time >= 62.0 and film_time < 116.0
    var night := film_time >= 104.0
    var bg := Color("#17263d")
    if hospital:
        bg = Color("#aab8ae")
    elif sunset:
        bg = Color("#c9654d").lerp(Color("#f2a45b"), 0.45)
    elif home:
        bg = Color("#62483a")
    draw_rect(Rect2(Vector2.ZERO, Vector2(WIDTH, HEIGHT)), bg)

    # Painted-background stand-in: broad colour fields, window and environmental light.
    if hospital:
        _draw_hospital()
    elif sunset:
        _draw_sunset()
    elif home:
        _draw_home()
    else:
        _draw_balcony()

    # Sabnam is deliberately represented by a neutral blocking silhouette at this stage.
    # Approved face, glasses, hair and costume artwork will replace these shapes.
    var x := 930.0 + sin(film_time * 0.45) * 24.0
    var y := 760.0 + sin(film_time * 1.1) * 3.0
    _draw_sabnam_character(Vector2(x, y), film_time)

    # Midnight: an incoming email from the founder appears immediately after 12:00 AM.
    if film_time >= 202.0:
        _draw_new_year_email()

    # Minimal shot metadata helps the team review the continuous animatic.
    draw_string(ThemeDB.fallback_font, Vector2(52, 72), "SABNAM — ANIMATIC BLOCKOUT", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(1, 1, 1, 0.62))
    draw_string(ThemeDB.fallback_font, Vector2(52, 106), "%s  |  %02d:%02d" % [BEATS[beat_index].name, int(film_time) / 60, int(film_time) % 60], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1, 1, 1, 0.55))
    draw_rect(Rect2(52, 1018, 1816, 5), Color(1, 1, 1, 0.22))
    draw_rect(Rect2(52, 1018, 1816.0 * film_time / DURATION, 5), Color("#f2c66a"))

func _draw_new_year_email() -> void:
    # Stylised phone/email insert placeholder; final UI art will be replaced in polish.
    var panel := Rect2(1110, 250, 650, 430)
    draw_rect(panel, Color(0.035, 0.055, 0.09, 0.78))
    draw_rect(Rect2(1122, 262, 626, 406), Color("#f7f4ec"))
    draw_rect(Rect2(1122, 262, 626, 66), Color("#e7edf3"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 305), "NEW EMAIL", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#26334a"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 370), "From: founder@assayflux.com", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("#26334a"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 420), "Subject: Happy New Year, Sabnam!", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color("#26334a"))
    draw_line(Vector2(1150, 448), Vector2(1718, 448), Color("#d7d9dc"), 2)
    draw_string(ThemeDB.fallback_font, Vector2(1150, 492), "Sabnam, Happy New Year!", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color("#26334a"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 535), "May this year bring you happiness,", HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("#26334a"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 570), "courage, and beautiful growth.", HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("#26334a"))
    draw_string(ThemeDB.fallback_font, Vector2(1150, 615), "Wishing you a wonderful year ahead.", HORIZONTAL_ALIGNMENT_LEFT, -1, 21, Color("#26334a"))

func _beat_at(t: float) -> int:
    for i in range(BEATS.size()):
        if t >= BEATS[i].start and t < BEATS[i].end:
            return i
    return BEATS.size() - 1

func _draw_hospital() -> void:
    draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color("#e8e9e5"))
    for i in range(5):
        var x := 140.0 + i * 390.0
        draw_rect(Rect2(x, 100, 260, 570), Color("#8798a6"))
        draw_rect(Rect2(x + 14, 114, 232, 542), Color("#c9d8d8"))
    draw_rect(Rect2(0, 790, WIDTH, 290), Color("#aab8ae"))
    draw_rect(Rect2(0, 0, WIDTH, 24), Color("#f7f4ec"))

func _draw_sunset() -> void:
    draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color("#d98591"))
    draw_rect(Rect2(0, 460, WIDTH, 620), Color("#c9654d"))
    draw_circle(Vector2(1450, 430), 150, Color("#f5d39a"))
    draw_rect(Rect2(0, 770, WIDTH, 310), Color("#62483a"))
    for i in range(8):
        var bx := float(i) * 260.0
        draw_rect(Rect2(bx, 550 + (i % 3) * 40, 150, 260), Color("#754c4b"))

func _draw_home() -> void:
    draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color("#f2dfc2"))
    draw_rect(Rect2(0, 770, WIDTH, 310), Color("#62483a"))
    draw_rect(Rect2(1320, 130, 420, 430), Color("#8798a6"))
    draw_rect(Rect2(1340, 150, 380, 390), Color("#d9a66b"))
    draw_rect(Rect2(0, 0, WIDTH, 30), Color("#e8cda8"))
    draw_rect(Rect2(150, 610, 510, 190), Color("#7d8667"))

func _draw_balcony() -> void:
    # Mild West Bengal winter night, approximately 16°C: clear crisp air, not freezing.
    draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color("#17233d"))
    draw_circle(Vector2(1490, 235), 112, Color("#d6e2f0"))
    # No snow, frost or heavy fog; the winter atmosphere stays clear.
    draw_rect(Rect2(0, 760, WIDTH, 320), Color("#26334a"))
    draw_rect(Rect2(0, 740, WIDTH, 20), Color("#536d55"))
    # A gentle breeze moves the leaves and fine stems.
    for i in range(7):
        var px := 120.0 + i * 260.0
        var sway := sin(film_time * 1.1 + float(i) * 0.8) * 5.0
        draw_line(Vector2(px, 780), Vector2(px - 25 + sway, 610), Color("#536d55"), 12)
        draw_line(Vector2(px, 710), Vector2(px + 75 + sway, 650), Color("#6c8a67"), 9)
        draw_line(Vector2(px - 8, 680), Vector2(px - 78 + sway, 635), Color("#6c8a67"), 9)
    # Warm lamp pool makes the balcony feel cozy against the cool night air.
    draw_circle(Vector2(470, 700), 160, Color(0.91, 0.73, 0.44, 0.12))
    draw_rect(Rect2(280, 690, 390, 150), Color("#7d6555"))
    draw_rect(Rect2(310, 650, 340, 85), Color("#9b7b65"))

func _draw_sabnam_character(pos: Vector2, t: float) -> void:
    # draw_ellipse is a local helper for soft anime-style facial and contact shading.
    # Illustrated, layered 2D character pass. All proportions remain consistent
    # across the continuous film; costume and adornments follow the story timeline.
    var duty := t < 12.0
    var homewear := t >= 62.0 and t < 138.0
    var adorned := t >= 138.0
    var seated := t >= 156.0
    var cx := pos.x
    var bob := sin(t * 2.1) * (1.8 if t < 59.0 else 0.7)
    var head_y := pos.y - 425.0 + bob
    var skin := Color("#efcbb5")
    var skin_shadow := Color("#d9a991")
    var hair := Color("#17151a")
    var hair_light := Color("#33242a")
    var balcony_silk := t >= 138.0
    var red := Color("#a52f3d") if not balcony_silk else Color("#743247")
    var red_light := Color("#c75a60") if not balcony_silk else Color("#b66a7c")
    var cloth := (Color("#fffaf0") if not balcony_silk else Color("#93475f")) if not homewear else Color("#d9c6d4")
    var cloth_shadow := (Color("#ded9d0") if not balcony_silk else Color("#6f344c")) if not homewear else Color("#b9a5b7")

    # Long, thick hair behind the shoulders, with individual flowing locks.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 78, head_y - 45), Vector2(cx + 78, head_y - 45),
        Vector2(cx + 104, head_y + 110), Vector2(cx + 94, pos.y + 35),
        Vector2(cx + 58, pos.y + 62), Vector2(cx - 74, pos.y + 42),
        Vector2(cx - 102, head_y + 130)
    ]), hair)
    for strand in range(7):
        var sx := cx - 78.0 + strand * 25.0
        _draw_curve(Vector2(sx, head_y + 24), Vector2(sx - 18, head_y + 150),
            Vector2(sx + 16, pos.y - 60), Vector2(sx + 4, pos.y + 25),
            hair_light if strand % 2 == 0 else Color("#211c22"), 2.4, 20)

    # Neck and torso silhouette.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 28, head_y + 92), Vector2(cx + 28, head_y + 92),
        Vector2(cx + 38, head_y + 142), Vector2(cx - 38, head_y + 142)
    ]), skin)
    var shoulder := 82.0
    var waist := 67.0
    var torso := PackedVector2Array([
        Vector2(cx - shoulder, head_y + 132), Vector2(cx + shoulder, head_y + 132),
        Vector2(cx + waist, pos.y - 95), Vector2(cx - waist, pos.y - 95)
    ])
    draw_colored_polygon(torso, cloth)
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - shoulder, head_y + 132), Vector2(cx - 22, head_y + 146),
        Vector2(cx - 12, pos.y - 95), Vector2(cx - waist, pos.y - 95)
    ]), cloth_shadow)
    # Blouse sleeves and curved neckline.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 80, head_y + 136), Vector2(cx - 112, head_y + 166),
        Vector2(cx - 96, head_y + 226), Vector2(cx - 62, head_y + 212)
    ]), red if not homewear else Color("#8c657f"))
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx + 80, head_y + 136), Vector2(cx + 112, head_y + 166),
        Vector2(cx + 96, head_y + 226), Vector2(cx + 62, head_y + 212)
    ]), red if not homewear else Color("#8c657f"))
    draw_arc(Vector2(cx, head_y + 139), 43, 0.12, PI - 0.12, 32, red, 4)

    # Saree drape and pleats; home clothes use a softer tunic silhouette.
    if not homewear:
        draw_colored_polygon(PackedVector2Array([
            Vector2(cx + 48, head_y + 142), Vector2(cx + 105, head_y + 180),
            Vector2(cx + 72, pos.y - 85), Vector2(cx - 5, pos.y - 88),
            Vector2(cx + 18, head_y + 206)
        ]), Color("#fffdf7"))
        _draw_curve(Vector2(cx + 93, head_y + 174), Vector2(cx + 150, head_y + 230),
            Vector2(cx + 102, pos.y - 210), Vector2(cx + 42, pos.y - 112), red, 10, 24)
        _draw_curve(Vector2(cx + 86, head_y + 182), Vector2(cx + 134, head_y + 250),
            Vector2(cx + 95, pos.y - 180), Vector2(cx + 30, pos.y - 105), red_light, 3, 24)
        for pleat in range(6):
            var px := cx - 46.0 + pleat * 18.0
            draw_line(Vector2(px, head_y + 225), Vector2(px - 8 + pleat * 2, pos.y - 98),
                Color("#c9c2b8"), 2)
        draw_line(Vector2(cx - 67, pos.y - 92), Vector2(cx + 69, pos.y - 92), red, 8)
        for motif in range(9):
            var mx := cx - 58.0 + motif * 14.0
            draw_circle(Vector2(mx, pos.y - 92), 2.2, Color("#e8c17b"))
    else:
        draw_colored_polygon(PackedVector2Array([
            Vector2(cx - 70, head_y + 205), Vector2(cx + 70, head_y + 205),
            Vector2(cx + 74, pos.y - 92), Vector2(cx - 74, pos.y - 92)
        ]), cloth)
        draw_line(Vector2(cx - 66, pos.y - 100), Vector2(cx + 66, pos.y - 100), cloth_shadow, 4)

    # Apron is worn only during the nursing shift.
    if duty:
        draw_colored_polygon(PackedVector2Array([
            Vector2(cx - 53, head_y + 178), Vector2(cx + 53, head_y + 178),
            Vector2(cx + 64, pos.y - 105), Vector2(cx - 64, pos.y - 105)
        ]), Color("#fffefa"))
        draw_line(Vector2(cx - 48, head_y + 185), Vector2(cx - 64, pos.y - 112), Color("#d8d9d7"), 3)
        draw_line(Vector2(cx + 48, head_y + 185), Vector2(cx + 64, pos.y - 112), Color("#d8d9d7"), 3)
        draw_rect(Rect2(cx - 24, head_y + 238, 48, 46), Color("#f2f1ed"))
        draw_line(Vector2(cx - 20, head_y + 250), Vector2(cx + 20, head_y + 250), Color("#d5d5d0"), 2)

    # Arms are posed by the action passage, not left as a static mannequin.
    var arm_wave := sin(t * 1.4) * 8.0
    var left_hand := Vector2(cx - 112, head_y + 300)
    var right_hand := Vector2(cx + 112, head_y + 300)
    if t >= 12.0 and t < 22.0:
        left_hand = Vector2(cx - 100, head_y + 210)
        right_hand = Vector2(cx + 96, head_y + 235)
    elif t >= 42.0 and t < 52.0:
        right_hand = Vector2(cx + 142, head_y + 120)
    elif t >= 82.0 and t < 96.0:
        right_hand = Vector2(cx + 125, head_y + 235)
    elif t >= 180.0:
        right_hand = Vector2(cx + 125, head_y + 240)
        left_hand = Vector2(cx - 112, head_y + 265)
    draw_line(Vector2(cx - 82, head_y + 154), left_hand, skin, 25)
    draw_line(Vector2(cx - 82, head_y + 154), left_hand, skin_shadow, 2)
    draw_line(Vector2(cx + 82, head_y + 154), right_hand, skin, 25)
    draw_circle(left_hand, 14, skin)
    draw_circle(right_hand, 14, skin)
    # Signature bangles stay on both wrists in every passage; duty watch is removed in staff room.
    for wrist_pos in [left_hand - Vector2(0, 13), right_hand - Vector2(0, 13)]:
        draw_arc(wrist_pos, 14, 0.0, TAU, 24, Color("#d8b66f"), 4)
        draw_arc(wrist_pos, 10, 0.0, TAU, 24, Color("#f0d99a"), 2)
    if t < 12.0:
        draw_arc(left_hand - Vector2(0, 18), 17, 0.0, TAU, 24, Color("#b7c0c5"), 3)
    for finger in range(3):
        draw_line(left_hand + Vector2(-7 + finger * 5, 4), left_hand + Vector2(-9 + finger * 5, 18), skin_shadow, 2)
        draw_line(right_hand + Vector2(-7 + finger * 5, 4), right_hand + Vector2(-9 + finger * 5, 18), skin_shadow, 2)

    # Face: softly oval, warm shading, expressive dark eyes and subtle blush.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 69, head_y + 2), Vector2(cx - 62, head_y - 52),
        Vector2(cx - 28, head_y - 79), Vector2(cx + 30, head_y - 77),
        Vector2(cx + 65, head_y - 45), Vector2(cx + 69, head_y + 13),
        Vector2(cx + 42, head_y + 78), Vector2(cx, head_y + 102),
        Vector2(cx - 43, head_y + 77), Vector2(cx - 67, head_y + 30)
    ]), skin)
    draw_ellipse(Vector2(cx - 43, head_y + 42), Vector2(12, 6), Color("#e7a9a0"))
    draw_ellipse(Vector2(cx + 43, head_y + 42), Vector2(12, 6), Color("#e7a9a0"))
    # Fringe and crown volume.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 78, head_y + 8), Vector2(cx - 84, head_y - 62),
        Vector2(cx - 42, head_y - 105), Vector2(cx + 28, head_y - 104),
        Vector2(cx + 82, head_y - 57), Vector2(cx + 70, head_y + 2),
        Vector2(cx + 40, head_y - 36), Vector2(cx + 4, head_y - 48),
        Vector2(cx - 34, head_y - 30), Vector2(cx - 58, head_y + 18)
    ]), hair)
    _draw_curve(Vector2(cx - 58, head_y - 28), Vector2(cx - 18, head_y - 70),
        Vector2(cx + 12, head_y - 76), Vector2(cx + 54, head_y - 32), hair_light, 3, 20)

    # Eyes and brows, kept visible behind large translucent round glasses.
    var blink := absf(sin(t * 0.73)) > 0.992
    for side in [-1, 1]:
        var ex := cx + side * 29.0
        draw_line(Vector2(ex - 15, head_y + 2), Vector2(ex + 13, head_y - 2), hair, 4)
        if not blink:
            draw_ellipse(Vector2(ex, head_y + 19), Vector2(8, 12), Color("#3b2927"))
            draw_circle(Vector2(ex - 2, head_y + 14), 3.2, Color("#fffaf1"))
        else:
            draw_line(Vector2(ex - 10, head_y + 18), Vector2(ex + 10, head_y + 18), hair, 3)
        draw_arc(Vector2(ex, head_y + 18), 23, 0, TAU, 40, Color("#c6d7d8"), 3)
    draw_line(Vector2(cx - 6, head_y + 18), Vector2(cx + 6, head_y + 18), Color("#c6d7d8"), 3)
    draw_line(Vector2(cx, head_y + 31), Vector2(cx - 4, head_y + 45), skin_shadow, 2)
    _draw_curve(Vector2(cx - 12, head_y + 62), Vector2(cx - 4, head_y + 68),
        Vector2(cx + 5, head_y + 68), Vector2(cx + 13, head_y + 61), Color("#9d5d59"), 2, 12)
    # Hair locks frame the cheeks.
    _draw_curve(Vector2(cx - 71, head_y - 2), Vector2(cx - 85, head_y + 60),
        Vector2(cx - 72, head_y + 118), Vector2(cx - 55, head_y + 145), hair, 13, 20)
    _draw_curve(Vector2(cx + 71, head_y - 2), Vector2(cx + 86, head_y + 60),
        Vector2(cx + 73, head_y + 118), Vector2(cx + 55, head_y + 145), hair, 13, 20)

    if adorned:
        # Balcony-only adornments: red bindi, delicate heart-locket chain and jhumkas.
        draw_circle(Vector2(cx, head_y - 3), 5.5, red)
        _draw_curve(Vector2(cx - 25, head_y + 101), Vector2(cx - 12, head_y + 118), Vector2(cx + 12, head_y + 118), Vector2(cx + 25, head_y + 101), Color("#d8bd82"), 2, 16)
        draw_line(Vector2(cx, head_y + 113), Vector2(cx, head_y + 151), Color("#d8bd82"), 2)
        draw_circle(Vector2(cx, head_y + 155), 7, Color("#e2c47e"))
        draw_circle(Vector2(cx, head_y + 155), 3, Color("#fff0c5"))
        for side in [-1, 1]:
            var ear := Vector2(cx + side * 69, head_y + 48)
            draw_circle(ear, 5, skin_shadow)
            draw_line(ear, ear + Vector2(side * 2, 15), Color("#d6ad62"), 3)
            draw_circle(ear + Vector2(side * 2, 19), 5, Color("#e7c77f"))
            draw_arc(ear + Vector2(side * 2, 22), 7, 0.0, PI, 16, Color("#d6ad62"), 2)
            draw_circle(ear + Vector2(side * 2, 25), 3, Color("#fff0c5"))

    # Lower drape and visible red-bordered pleated hem.
    draw_colored_polygon(PackedVector2Array([
        Vector2(cx - 70, pos.y - 112), Vector2(cx + 70, pos.y - 112),
        Vector2(cx + 96, pos.y + 28), Vector2(cx - 92, pos.y + 28)
    ]), cloth)
    for pleat in range(7):
        var px := cx - 62.0 + pleat * 20.0
        draw_line(Vector2(px, pos.y - 96), Vector2(px - 7 + pleat * 2, pos.y + 18), cloth_shadow, 2)
    if not homewear:
        draw_line(Vector2(cx - 91, pos.y + 20), Vector2(cx + 95, pos.y + 20), red, 9)
        draw_line(Vector2(cx - 90, pos.y + 27), Vector2(cx + 95, pos.y + 27), Color("#e4bd77"), 2)
    # Soft contact shadow anchors the figure to the environment.
    draw_ellipse(Vector2(cx, pos.y + 38), Vector2(120, 13), Color(0.05, 0.04, 0.06, 0.18))

func _draw_curve(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, color: Color, width: float, segments: int) -> void:
    var points := PackedVector2Array()
    for i in range(segments + 1):
        var u := float(i) / float(segments)
        var v := 1.0 - u
        points.append(v * v * v * p0 + 3.0 * v * v * u * p1 + 3.0 * v * u * u * p2 + u * u * u * p3)
    draw_polyline(points, color, width, true)

func draw_ellipse(center: Vector2, radii: Vector2, color: Color) -> void:
    var points := PackedVector2Array()
    for i in range(40):
        var angle := TAU * float(i) / 40.0
        points.append(center + Vector2(cos(angle) * radii.x, sin(angle) * radii.y))
    draw_colored_polygon(points, color)

func _render_cli_range() -> void:
    var start_frame := 0
    var end_frame := TOTAL_FRAMES - 1
    var output_dir := "user://render"
    for arg in OS.get_cmdline_user_args():
        if arg.begins_with("--render-start="):
            start_frame = int(arg.trim_prefix("--render-start="))
        elif arg.begins_with("--render-end="):
            end_frame = int(arg.trim_prefix("--render-end="))
        elif arg.begins_with("--output="):
            output_dir = arg.trim_prefix("--output=")
    start_frame = clampi(start_frame, 0, TOTAL_FRAMES - 1)
    end_frame = clampi(end_frame, start_frame, TOTAL_FRAMES - 1)
    var absolute_dir := ProjectSettings.globalize_path(output_dir)
    DirAccess.make_dir_recursive_absolute(absolute_dir)
    for frame_number in range(start_frame, end_frame + 1):
        set_frame(frame_number)
        await RenderingServer.frame_post_draw
        var image := get_viewport().get_texture().get_image()
        var file_name := "%06d.png" % frame_number
        var error := image.save_png(absolute_dir.path_join(file_name))
        if error != OK:
            push_error("Failed to save frame %s: %s" % [file_name, error])
            get_tree().quit(2)
            return
    print("Rendered frames %d-%d to %s" % [start_frame, end_frame, absolute_dir])
    get_tree().quit(0)
