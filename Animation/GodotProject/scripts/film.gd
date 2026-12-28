extends Node2D
## Continuous 150-second animatic/blockout. Replace geometric stand-ins with approved
## Krita artwork and rigged character layers during the asset-production stage.

const FPS := 60
const TOTAL_FRAMES := 9000
const WIDTH := 1920
const HEIGHT := 1080
const DURATION := 150.0

const BEATS := [
    {"start": 0.0, "end": 7.0, "name": "Hospital corridor"},
    {"start": 7.0, "end": 14.0, "name": "Apron removal"},
    {"start": 14.0, "end": 22.0, "name": "Staff room"},
    {"start": 22.0, "end": 29.0, "name": "Hospital exit"},
    {"start": 29.0, "end": 37.0, "name": "Sunset exterior"},
    {"start": 37.0, "end": 44.0, "name": "Sunset portrait"},
    {"start": 44.0, "end": 52.0, "name": "Phone photograph"},
    {"start": 52.0, "end": 59.0, "name": "Journey home"},
    {"start": 59.0, "end": 67.0, "name": "Home entrance"},
    {"start": 67.0, "end": 74.0, "name": "Freshening up"},
    {"start": 74.0, "end": 82.0, "name": "Preparing a meal"},
    {"start": 82.0, "end": 89.0, "name": "Quiet meal"},
    {"start": 89.0, "end": 97.0, "name": "Rest"},
    {"start": 97.0, "end": 104.0, "name": "Falling asleep"},
    {"start": 104.0, "end": 112.0, "name": "Moonlit awakening"},
    {"start": 112.0, "end": 119.0, "name": "Water and hair"},
    {"start": 119.0, "end": 127.0, "name": "Saree and adornment"},
    {"start": 127.0, "end": 134.0, "name": "Balcony"},
    {"start": 134.0, "end": 142.0, "name": "Moon drawing"},
    {"start": 142.0, "end": 150.0, "name": "New Year"}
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
    var hospital := film_time < 29.0
    var sunset := film_time >= 29.0 and film_time < 59.0
    var home := film_time >= 59.0 and film_time < 104.0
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
    _draw_blocking_character(Vector2(x, y), night, film_time)

    # Midnight: an incoming email from the founder appears immediately after 12:00 AM.
    if film_time >= 146.0:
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
    draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color("#17233d"))
    draw_circle(Vector2(1490, 235), 112, Color("#d6e2f0"))
    draw_rect(Rect2(0, 760, WIDTH, 320), Color("#26334a"))
    draw_rect(Rect2(0, 740, WIDTH, 20), Color("#536d55"))
    # Balcony plants
    for i in range(7):
        var px := 120.0 + i * 260.0
        draw_line(Vector2(px, 780), Vector2(px - 25, 610), Color("#536d55"), 12)
        draw_line(Vector2(px, 710), Vector2(px + 75, 650), Color("#6c8a67"), 9)
        draw_line(Vector2(px - 8, 680), Vector2(px - 78, 635), Color("#6c8a67"), 9)
    # Warm lamp pool and quiet sofa blockout
    draw_circle(Vector2(470, 700), 160, Color(0.91, 0.73, 0.44, 0.12))
    draw_rect(Rect2(280, 690, 390, 150), Color("#7d6555"))
    draw_rect(Rect2(310, 650, 340, 85), Color("#9b7b65"))

func _draw_blocking_character(pos: Vector2, night: bool, t: float) -> void:
    var body := Color("#f1eee6")
    var border := Color("#9e3038")
    var cx := pos.x
    var head_y := pos.y - 410.0
    # Hair silhouette and head; no facial identity is implied by this placeholder.
    draw_circle(Vector2(cx, head_y - 8), 78, Color("#171717"))
    draw_circle(Vector2(cx, head_y + 5), 62, Color("#e5c4ad"))
    # Glasses are included as a continuity placeholder in every visible blockout pose.
    draw_circle(Vector2(cx - 24, head_y + 4), 19, Color(0.75, 0.88, 0.91, 0.14))
    draw_circle(Vector2(cx + 24, head_y + 4), 19, Color(0.75, 0.88, 0.91, 0.14))
    draw_arc(Vector2(cx - 24, head_y + 4), 19, 0, TAU, 32, Color("#d9e6e8"), 3)
    draw_arc(Vector2(cx + 24, head_y + 4), 19, 0, TAU, 32, Color("#d9e6e8"), 3)
    draw_line(Vector2(cx - 5, head_y + 4), Vector2(cx + 5, head_y + 4), Color("#d9e6e8"), 3)
    # Simple torso and saree massing. Apron only during duty, before staff-room exit.
    var torso := PackedVector2Array([
        Vector2(cx - 76, head_y + 70), Vector2(cx + 76, head_y + 70),
        Vector2(cx + 110, pos.y + 5), Vector2(cx - 110, pos.y + 5)
    ])
    draw_colored_polygon(torso, body)
    draw_line(Vector2(cx - 100, pos.y - 30), Vector2(cx + 100, pos.y - 30), border, 13)
    if t < 14.0:
        draw_rect(Rect2(cx - 66, head_y + 105, 132, 220), Color("#ffffff"))
        draw_rect(Rect2(cx - 66, head_y + 105, 132, 12), Color("#9e3038"))
    # Accessories appear only after duty: staff-room preparation is complete at 22s.
    if t >= 22.0:
        draw_circle(Vector2(cx + 92, head_y + 65), 6, Color("#a52f3b"))
        draw_arc(Vector2(cx + 85, head_y + 105), 13, 0, TAU, 24, Color("#e4bd69"), 4)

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
