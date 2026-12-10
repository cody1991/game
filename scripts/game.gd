extends Node2D

const EquipmentModel := preload("res://scripts/equipment.gd")
const FIRE_VORTEX_ART := preload("res://assets/effects/flame_vortex_v1.png")
const CAMP_BACKGROUND := preload("res://assets/ui/camp_background_v1.png")
const EQUIPMENT_BACKGROUND := preload("res://assets/ui/equipment_tent_v1.png")
const EQUIPMENT_ART := preload("res://assets/ui/equipment_icons_v1.png")
const FOREST_OBSTACLES := preload("res://assets/ui/forest_obstacles_v2.png")
const STARTING_SKILL_ART := preload("res://assets/ui/starting_skills_v1.png")
const ADVANCED_SKILL_ART := preload("res://assets/ui/advanced_skills_v1.png")
const STARTING_SKILL_INDEX := {"lightning": 0, "whip": 1, "bullet": 2, "shield": 3, "spread": 4, "firefield": 5, "orbit": 6, "waterwave": 7}
const ADVANCED_SKILL_INDEX := {"frost": 0, "magnet": 1, "regen": 2, "meteor": 3, "pulse": 4, "fireball": 5, "thorns": 6, "tornado": 7, "chain": 8, "scythe": 9, "ice_trap": 10}
const FIELD := Rect2(48, 120, 864, 465)
const CELL := 160.0
const VIEW_CENTER := Vector2(480, 320)
const SAVE_PATH := "user://scavenger_save.json"
const SKILLS := ["whip", "bullet", "shield", "lightning", "orbit", "frost", "magnet", "regen", "spread", "meteor", "pulse", "fireball", "thorns", "waterwave", "firefield", "tornado", "chain", "scythe", "ice_trap"]
const SKILL_ICONS := {"whip": "鞭", "bullet": "弹", "shield": "盾", "lightning": "雷", "orbit": "刃", "frost": "霜", "magnet": "磁", "regen": "愈", "spread": "箭", "meteor": "陨", "pulse": "波", "fireball": "火", "thorns": "刺", "waterwave": "水", "firefield": "焰", "tornado": "旋", "chain": "链", "scythe": "镰", "ice_trap": "冰"}
const NAMES := {"whip": "长鞭", "bullet": "子弹", "shield": "护盾", "lightning": "闪电", "orbit": "旋转飞刃", "frost": "寒霜领域", "magnet": "金币磁铁", "regen": "生命恢复", "spread": "散射箭", "meteor": "陨石", "pulse": "震荡波", "fireball": "爆裂火球", "thorns": "荆棘反击", "waterwave": "穿行水波", "firefield": "烈焰地带", "tornado": "水龙卷", "chain": "连锁火花", "scythe": "回旋镰刃", "ice_trap": "冰晶陷阱"}
const DETAILS := {"whip": "扇形近战，提升范围和伤害", "bullet": "自动射击，提升射速和伤害", "shield": "抵挡伤害并攻击周围", "lightning": "定期打击附近多个敌人", "orbit": "飞刃环绕，升级增加数量", "frost": "减速周围敌人，扩大范围", "magnet": "扩大金币自动拾取范围", "regen": "周期恢复生命，加快回复", "spread": "扇形多发，升级增加箭矢", "meteor": "标记落点，爆炸范围伤害", "pulse": "向四周释放环形冲击波", "fireball": "火球命中后爆炸伤害周围", "thorns": "接触时反击并伤害附近敌人", "waterwave": "水波穿过敌人，逐个伤害", "firefield": "地面火焰，持续灼烧敌人", "tornado": "缓慢前进，吸引小怪并造成伤害", "chain": "电火花在附近敌人间跳跃", "scythe": "飞出后返回，来回各造成伤害", "ice_trap": "放置冰晶，敌人触碰后减速碎裂"}
const HERO_ART := [preload("res://assets/characters/landeng_concept.png"), preload("res://assets/characters/senguo_concept.png"), preload("res://assets/characters/shuangchi_concept.png"), preload("res://assets/characters/xiutuan_concept.png"), preload("res://assets/characters/shading_concept.png"), preload("res://assets/characters/momo_concept.png"), preload("res://assets/characters/xiaowei_concept.png"), preload("res://assets/characters/yaya_concept.png")]
const HERO_IDS := ["landeng", "senguo", "shuangchi", "xiutuan", "shading", "momo", "xiaowei", "yaya"]
const HEROES_PER_PAGE := 8
const MAX_LEVEL := 8
const FUSION_LEVEL := 5
const FUSIONS := {
 "storm_tide": {"name": "雷暴潮", "parts": ["waterwave", "lightning"], "detail": "六向雷潮席卷四周"},
 "flame_vortex": {"name": "炽焰风暴", "parts": ["firefield", "tornado"], "detail": "三道火旋风横扫战场"},
 "ice_blades": {"name": "冰晶刀阵", "parts": ["frost", "orbit"], "detail": "冰刃环绕并冻结敌人"},
 "meteor_rain": {"name": "流星火雨", "parts": ["meteor", "fireball"], "detail": "连续落下火流星"},
 "radiant_guard": {"name": "星辉守护", "parts": ["shield", "pulse"], "detail": "护盾抵挡并释放星环"},
 "thunder_scythe": {"name": "雷鸣镰刃", "parts": ["scythe", "chain"], "detail": "回旋镰刃连锁放电"},
 "glacier_volley": {"name": "冰羽箭雨", "parts": ["spread", "ice_trap"], "detail": "冰箭散射并碎裂减速"},
 "briar_lash": {"name": "荆棘刃鞭", "parts": ["whip", "thorns"], "detail": "挥舞荆棘并反击近敌"},
 "phoenix_volley": {"name": "赤羽爆矢", "parts": ["spread", "fireball"], "detail": "扇形火箭命中后爆炸"},
 "glacial_meteor": {"name": "霜陨冰华", "parts": ["meteor", "ice_trap"], "detail": "冰陨坠落冻结周围"},
}
const FUSION_PREVIEW_ORDER := ["storm_tide", "flame_vortex", "ice_blades", "meteor_rain", "radiant_guard", "thunder_scythe", "glacier_volley", "briar_lash", "phoenix_volley", "glacial_meteor"]
const HEROES := [
	{"name": "岚灯", "title": "雷灯探险家", "skill": "lightning", "color": "527d83", "hat": "d7a04c", "story": "旧灯里传来父亲的声音，\n指引岚灯踏上寻找灯塔的旅途。"},
	{"name": "森果", "title": "森林拾荒者", "skill": "whip", "color": "72844e", "hat": "9c7356", "story": "森果寻找逐渐消失的果林，\n却发现森林正悄悄藏起一些地方。"},
	{"name": "霜尺", "title": "冰原制图师", "skill": "bullet", "extra": "frost", "color": "8eb4c6", "hat": "617c98", "story": "每次回到营地，地图都会悄悄改变。\n霜尺决定找到原因。"},
	{"name": "锈团", "title": "拾荒机械伙伴", "skill": "shield", "color": "c47e59", "hat": "d4a45c", "story": "锈团忘了自己的来处，\n却会在灯塔附近播放残缺的摇篮曲。"},
	{"name": "砂钉", "title": "荒野机械师", "skill": "spread", "color": "d19a58", "hat": "70523e", "story": "砂钉想造一辆穿越荒野的车，\n却总把零件先用来修好营地。"},
	{"name": "蘑蘑", "title": "菌林药师", "skill": "firefield", "extra": "regen", "color": "985b78", "hat": "6e405a", "story": "蘑蘑寻找能唤醒沉睡之人的菌种，\n也提防森林里模仿人声的蘑菇。"},
	{"name": "小尾", "title": "狐族信使", "skill": "orbit", "color": "d48b55", "hat": "cb8053", "story": "小尾带着一封未送出的信，\n收信人的村庄已从地图上消失。"},
	{"name": "芽芽", "title": "森林冒险者", "skill": "waterwave", "color": "d4aa4c", "hat": "7aa788", "story": "芽芽寻找四季落雨的花园，\n她的叶伞偶尔会自己指向远方。"},
]
const WORLD_LORE := ["很久以前，灯塔分布在山林、冰原和村庄之间。灯光照亮荒野中的道路，让旅人能够辨认方向，也让相隔遥远的人们保持联系。", "后来，一场被称为「长夜」的灾变让灯塔相继熄灭。曾经熟悉的道路消失在荒野里，旧城变成遗迹，怪物出现在村落之外。人们并没有放弃：在一处仍有篝火燃烧的营地，旅行者和拾荒者聚在一起，修补装备、交换消息，再一次次走向未知的地方。", "相传，重新点亮灯塔就能结束长夜。但靠近灯塔遗迹的人，偶尔会听见陌生的声音，看见不属于自己的记忆。灯塔究竟照亮了什么？它们为什么熄灭？这些问题的答案暂时没有人知道。", "冒险团并不是一支为了完成伟大使命而集结的军队。有人寻找家人，有人寻找失落的地方，也有人只是想让营地的屋顶不再漏雨。大家在篝火旁认识，交换带回来的东西，偶尔争论路线，最后还是会在下一次出发时互相等一等。"]
const HERO_BIOGRAPHIES := ["岚灯带着一盏擦不干净的旧灯穿过荒野。灯里偶尔传来父亲的声音，像是在指引一条通向灯塔的路。岚灯想弄清声音的来处，也想知道父亲当年为何离开。", "森果熟悉森林的气味和野兽留下的痕迹。她在寻找一片逐渐消失的果林：树木似乎还在，走过去的路却每次都不同。沿途她发现，森林不止藏起了这一处地方。", "霜尺习惯把见过的道路仔细画进地图。奇怪的是，每次带着地图回到营地，某些线条都会悄悄改变。她再次出发，想找到究竟是地图出了错，还是荒野真的在移动。", "锈团曾被遗弃在一座旧仓库里，既不记得制造者，也不知道自己原本要去哪里。每当靠近灯塔遗迹，它便会播放一段残缺的摇篮曲。锈团把这段旋律保存得很好，等待有人能认出它。", "砂钉喜欢把捡来的零件改造成工具。她最大的计划是造一辆能够穿越整片荒野的车，可每次攒够材料，营地总有更急着修的东西。她嘴上抱怨，手上的活却从来没有停过。", "蘑蘑在菌林里学习辨认药草和蘑菇。她正寻找一种据说能唤醒沉睡之人的菌种，也因此格外小心森林深处模仿人声的蘑菇：不是每个呼唤都来自需要帮助的人。", "小尾穿梭于相隔遥远的村庄之间，送信也送消息。她随身带着一封迟迟没有送出的信，因为收信人的村庄已经从地图上消失。即使如此，她仍会留意每一条可能通往那里的路。", "芽芽带着一把叶伞旅行，寻找传说中一年四季都会下雨的花园。叶伞偶尔会在没有风的时候自己转动，指向某个遥远的方向。芽芽不知道它为什么这样做，却总愿意跟着看看。"]
var equipment = EquipmentModel.new()
var gear_drops: Array = []
var pickup_flights: Array = []
var gear_pickup_flash := 0.0
var equipment_origin := "shop"
var equipment_page := 0
var equipment_filter := -1
var equipment_filter_open := false
var equipment_sort := 0
var equipment_selected := -1
var selected_slot := "weapon"
var transfer_pending := ""
var save_blocked := false
var save_data: Dictionary = {}
var touch_enabled := false
var fullscreen_supported := false
var touch_id := -1
var touch_origin := Vector2.ZERO
var touch_direction := Vector2.ZERO

var state := "shop"
var shop_screen := "roster"
var lore_page := 0
var pause_return := "dungeon"
var hero_index := 0
var hero_walk_sheets: Array = []
var walk_clock := 0.0
var hero_page := 0
var player := Vector2(480, 350)
var facing := Vector2.RIGHT
var hp := 6
var run_coins := 0
var run_kills := 0
var leaderboard_url := ""
var leaderboard_entries: Array = []
var leaderboard_status := ""
var leaderboard_sending := false
var leaderboard_input: LineEdit
var card_progress := 0
var card_goal := 5
var levels := {}
var choices: Array = []
var fusions := {}
var fusion_preview := false
var fusion_preview_index := 0
var enemies: Array = []
var loot: Array = []
var bullets: Array = []
var enemy_bullets: Array = []
var sparks: Array = []
var fx_particles: Array = []
var fx_rings: Array = []
var water_splashes: Array = []
var fx_full := true
var fx_rng := RandomNumberGenerator.new()
var footprints: Array = []
var step_timer := 0.0
var meteors: Array = []
var fire_fields: Array = []
var tornadoes: Array = []
var ice_traps: Array = []
var enemy_marks: Array = []
var chain_arcs: Array = []
var explosions: Array = []
var moving := false
var elapsed := 0.0
var camp_clock := 0.0
var spawn_timer := 1.0
var boss_timer := 30.0
var boss_round := 0
var boss_alive := false
var wave_index := 0
var challenge_warned := false
var challenge_spawned := false
var whip_timer := 0.0
var bullet_timer := 0.0
var shield_timer := 0.0
var shield_recharge := 0.0
var lightning_timer := 0.0
var orbit_timer := 0.0
var regen_timer := 0.0
var spread_timer := 0.0
var meteor_timer := 0.0
var pulse_timer := 0.0
var fireball_timer := 0.0
var water_timer := 0.0
var firefield_timer := 0.0
var tornado_timer := 0.0
var chain_timer := 0.0
var scythe_timer := 0.0
var trap_timer := 0.0
var thorns_flash := 0.0
var pulse_flash := 0.0
var orbit_angle := 0.0
var lightning_flash := 0.0
var lightning_points: Array = []
var whip_flash := 0.0
var shield_flash := 0.0
var regen_flash := 0.0
var level_flash := 0.0
var hurt_flash := 0.0
var pickup_flash := 0.0
var attack_direction := Vector2.RIGHT
var invulnerable := 0.0
var notice := ""
var notice_time := 0.0
var rng := RandomNumberGenerator.new()
var font: Font

func _ready() -> void:
	texture_filter = CanvasItem.TEXTURE_FILTER_NEAREST
	DisplayServer.window_set_title("荒野奇遇团")
	if OS.has_feature("web"):
		# Keep right-click equipment controls inside the canvas instead of opening the browser menu.
		JavaScriptBridge.eval("document.getElementById('canvas')?.addEventListener('contextmenu', event => event.preventDefault())", true)
		JavaScriptBridge.eval("document.title = '荒野奇遇团'", true)
		touch_enabled = bool(JavaScriptBridge.eval("navigator.maxTouchPoints > 0 || 'ontouchstart' in window", true))
		if touch_enabled:
			Engine.max_fps = 30
			fx_full = false
			fullscreen_supported = bool(JavaScriptBridge.eval("!!document.documentElement.requestFullscreen", true))
			JavaScriptBridge.eval("""(function(){ if(document.getElementById('landscape-hint')) return; const style=document.createElement('style'); style.textContent='#landscape-hint{display:none}@media (orientation:portrait){#landscape-hint{display:flex;position:fixed;inset:0;z-index:9999;background:#102126;color:#f4d899;font:600 20px system-ui;align-items:center;justify-content:center;text-align:center;letter-spacing:.08em}}'; document.head.appendChild(style); const hint=document.createElement('div'); hint.id='landscape-hint'; hint.textContent='请横屏体验荒野奇遇团'; document.body.appendChild(hint); })()""", true)
	rng.randomize()
	fx_rng.randomize()
	font = preload("res://assets/fonts/NotoSansSC.ttf")
	for id in HERO_IDS:
		var path := "res://assets/characters/%s_pixel_walk.png" % id
		hero_walk_sheets.append(load(path) if ResourceLoader.exists(path) else null)
	_load_progress()
	_setup_leaderboard()
	if OS.get_cmdline_user_args().has("--fusion-preview"):
		fusion_preview = true
		start_run()
		set_preview_fusion(0)

func _input(event: InputEvent) -> void:
	if event is InputEventScreenTouch:
		touch_enabled = true
		if not event.pressed and event.index == touch_id:
			reset_touch_joystick()
			queue_redraw()
			return
		if event.pressed and fullscreen_supported and ((state == "shop" and Rect2(790, 24, 138, 43).has_point(event.position)) or (state == "dungeon" and Rect2(596, 14, 54, 50).has_point(event.position))):
			JavaScriptBridge.eval("if(!document.fullscreenElement){document.documentElement.requestFullscreen().catch(()=>{})}else{document.exitFullscreen().catch(()=>{})}", true)
			return
		if event.pressed and state == "dungeon":
			if touch_pause_rect().has_point(event.position):
				reset_touch_joystick()
				pause_return = "dungeon"
				state = "paused"
				queue_redraw()
				return
			if touch_id == -1 and event.position.x < 480 and event.position.y > 100:
				touch_id = event.index
				touch_origin = event.position
				touch_direction = Vector2.ZERO
				queue_redraw()
			return
	if event is InputEventScreenDrag and event.index == touch_id:
		if state == "dungeon":
			var offset: Vector2 = event.position - touch_origin
			touch_direction = offset.limit_length(70.0) / 70.0
		else:
			reset_touch_joystick()
		queue_redraw()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F11 and not OS.has_feature("web"):
		var mode := DisplayServer.window_get_mode()
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED if mode == DisplayServer.WINDOW_MODE_FULLSCREEN else DisplayServer.WINDOW_MODE_FULLSCREEN)
		return
	if leaderboard_input and leaderboard_input.visible and leaderboard_input.has_focus() and event is InputEventKey:
		if event.pressed and event.keycode == KEY_ESCAPE:
			leaderboard_input.release_focus()
		return
	if fusion_preview and event is InputEventKey and event.pressed and not event.echo:
		if event.keycode >= KEY_1 and event.keycode <= KEY_9:
			set_preview_fusion(int(event.keycode - KEY_1))
			return
		if event.keycode == KEY_0:
			set_preview_fusion(9)
			return
		if event.keycode == KEY_ESCAPE:
			get_tree().quit()
			return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_V:
		fx_full = not fx_full
		if not fx_full:
			fx_particles.clear()
			fx_rings.clear()
		show_notice("特效：华丽" if fx_full else "特效：简化")
		queue_redraw()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_M:
		var muted: bool = GameAudio.toggle_mute()
		show_notice("声音已关闭" if muted else "声音已开启")
		queue_redraw()
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if state == "equipment":
			close_equipment()
		elif state == "dungeon" or state == "cards":
			pause_return = state
			state = "paused"
		elif state == "paused":
			state = pause_return
		elif state == "shop" and shop_screen != "roster":
			if leaderboard_input: leaderboard_input.hide()
			shop_screen = "roster"
			notice_time = 0.0
		queue_redraw()
		return
	if state == "equipment" and event is InputEventMouseMotion:
		queue_redraw()
		return
	if state == "equipment" and event is InputEventMouseButton and event.pressed and event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
		if event.button_index == MOUSE_BUTTON_RIGHT:
			handle_equipment_right_click(event.position)
		else:
			handle_equipment_click(event.position)
		queue_redraw()
		return
	if state == "paused" and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if pause_button_rect(0).has_point(event.position):
			state = pause_return
		elif pause_button_rect(1).has_point(event.position):
			open_equipment("paused")
		elif pause_button_rect(2).has_point(event.position):
			end_run(true)
		queue_redraw()
		return
	if state == "shop" and event is InputEventMouseMotion:
		queue_redraw()
		return
	if state == "shop" and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		if shop_screen == "lore":
			if back_button_rect().has_point(event.position):
				shop_screen = "roster"
			elif lore_prev_rect().has_point(event.position):
				lore_page = maxi(0, lore_page - 1)
			elif lore_next_rect().has_point(event.position):
				lore_page = mini(HEROES.size() + 1, lore_page + 1)
			queue_redraw()
			return
		if shop_screen == "leaderboard":
			if back_button_rect().has_point(event.position):
				leaderboard_input.hide()
				shop_screen = "roster"
			elif Rect2(710, 136, 140, 38).has_point(event.position):
				_save_nickname(leaderboard_input.text)
				leaderboard_input.release_focus()
				_refresh_leaderboard()
			queue_redraw()
			return
		if Rect2(502, 24, 152, 43).has_point(event.position):
			_open_leaderboard()
			queue_redraw()
			return
		if shop_screen == "roster" and Rect2(326, 24, 165, 43).has_point(event.position):
			_open_leaderboard()
			leaderboard_input.grab_focus()
			leaderboard_input.select_all()
			queue_redraw()
			return
		if start_button_rect().has_point(event.position):
			start_run()
			queue_redraw()
			return
		if equipment_entry_rect().has_point(event.position):
			open_equipment("shop")
			queue_redraw()
			return
		if lore_entry_rect().has_point(event.position):
			shop_screen = "lore"
			lore_page = 0
			notice_time = 0.0
			queue_redraw()
			return
		if HEROES.size() > HEROES_PER_PAGE and page_prev_rect().has_point(event.position):
			change_hero_page(-1)
			queue_redraw()
			return
		if HEROES.size() > HEROES_PER_PAGE and page_next_rect().has_point(event.position):
			change_hero_page(1)
			queue_redraw()
			return
		for slot in range(HEROES_PER_PAGE):
			var i: int = hero_page * HEROES_PER_PAGE + slot
			if i < HEROES.size() and hero_rect(slot).has_point(event.position):
				hero_index = i
				queue_redraw()
				return
		return
	if (state == "cards" or state == "paused") and event is InputEventMouseMotion:
		queue_redraw()
		return
	if state == "cards" and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		for i in range(choices.size()):
			if card_rect(i).has_point(event.position):
				choose_skill(i)
				queue_redraw()
				return
		return
	if not event is InputEventKey or not event.pressed or event.echo:
		return
	var key: Key = event.keycode
	if state == "equipment":
		var visible := equipment_visible_indices()
		var position: int = visible.find(equipment_selected)
		if key == KEY_DOWN and not visible.is_empty():
			position = mini(visible.size() - 1, position + 1)
			equipment_selected = visible[position]
		elif key == KEY_UP and not visible.is_empty():
			position = maxi(0, position - 1)
			equipment_selected = visible[position]
		elif key == KEY_RIGHT:
			equipment_page = mini(maxi(0, ceili(float(visible.size()) / 16.0) - 1), equipment_page + 1)
		elif key == KEY_LEFT:
			equipment_page = maxi(0, equipment_page - 1)
		elif key == KEY_TAB:
			var current: int = EquipmentModel.SLOTS.find(selected_slot)
			selected_slot = EquipmentModel.SLOTS[(current + 1) % EquipmentModel.SLOTS.size()]
			equipment_selected = -1
		elif key == KEY_U:
			unequip_action()
		elif key == KEY_ENTER or key == KEY_KP_ENTER:
			if equipment_selected >= 0 and equipment_selected < equipment.inventory.size(): equip_action(equipment.inventory[equipment_selected])
		if equipment_selected >= 0 and equipment_selected < equipment.inventory.size():
			if key == KEY_UP or key == KEY_DOWN:
				equipment_page = int(position / 16)
				selected_slot = equipment.inventory[equipment_selected].slot
				transfer_pending = ""
		queue_redraw()
		return
	if state == "shop":
		if shop_screen == "lore":
			if key == KEY_LEFT: lore_page = maxi(0, lore_page - 1)
			if key == KEY_RIGHT: lore_page = mini(HEROES.size() + 1, lore_page + 1)
		elif shop_screen == "leaderboard":
			if key == KEY_R: _refresh_leaderboard()
		elif key == KEY_L:
			_open_leaderboard()
		elif key == KEY_E:
			start_run()
		elif key == KEY_B:
			open_equipment("shop")
		elif key == KEY_Q:
			hero_index = (hero_index + 1) % HEROES.size()
			hero_page = int(hero_index / HEROES_PER_PAGE)
		elif key == KEY_LEFT:
			change_hero_page(-1)
		elif key == KEY_RIGHT:
			change_hero_page(1)
	elif state == "cards":
		var index := -1
		if key == KEY_1: index = 0
		if key == KEY_2: index = 1
		if key == KEY_3: index = 2
		if index >= 0 and index < choices.size():
			choose_skill(index)
	queue_redraw()

func reset_touch_joystick() -> void:
	touch_id = -1
	touch_direction = Vector2.ZERO

func touch_pause_rect() -> Rect2:
	return Rect2(662, 14, 58, 50)

func start_run() -> void:
	reset_touch_joystick()
	state = "dungeon"
	player = Vector2(480, 350)
	facing = Vector2.RIGHT
	hp = max_health()
	run_coins = 0
	run_kills = 0
	card_progress = 0
	card_goal = 5
	fusions.clear()
	levels.clear()
	for skill in SKILLS: levels[skill] = 0
	levels[HEROES[hero_index].skill] = 1
	if HEROES[hero_index].has("extra"): levels[HEROES[hero_index].extra] = 1
	enemies.clear()
	loot.clear()
	gear_drops.clear()
	pickup_flights.clear()
	gear_pickup_flash = 0.0
	bullets.clear()
	enemy_bullets.clear()
	sparks.clear()
	fx_particles.clear()
	fx_rings.clear()
	water_splashes.clear()
	footprints.clear()
	step_timer = 0.0
	meteors.clear()
	fire_fields.clear()
	tornadoes.clear()
	ice_traps.clear()
	enemy_marks.clear()
	chain_arcs.clear()
	explosions.clear()
	moving = false
	walk_clock = 0.0
	elapsed = 0.0
	spawn_timer = 0.5
	boss_timer = 30.0
	boss_round = 0
	boss_alive = false
	wave_index = 0
	challenge_warned = false
	challenge_spawned = false
	whip_timer = 0.0
	bullet_timer = 0.0
	shield_timer = 0.0
	shield_recharge = 0.0
	lightning_timer = 0.0
	orbit_timer = 0.0
	regen_timer = 10.0
	spread_timer = 0.0
	meteor_timer = 0.0
	pulse_timer = 0.0
	fireball_timer = 0.0
	water_timer = 0.0
	firefield_timer = 0.0
	tornado_timer = 0.0
	chain_timer = 0.0
	scythe_timer = 0.0
	trap_timer = 0.0
	thorns_flash = 0.0
	pulse_flash = 0.0
	orbit_angle = 0.0
	lightning_flash = 0.0
	lightning_points.clear()
	whip_flash = 0.0
	shield_flash = 0.0
	regen_flash = 0.0
	level_flash = 0.0
	hurt_flash = 0.0
	pickup_flash = 0.0
	invulnerable = 0.0
	for i in range(5): spawn_enemy("normal")
	notice_time = 0.0

func set_preview_fusion(index: int) -> void:
	fusion_preview_index = index
	start_run()
	for skill in SKILLS: levels[skill] = 0
	var id: String = FUSION_PREVIEW_ORDER[index]
	for part in FUSIONS[id].parts: levels[part] = -1
	fusions[id] = true
	hp = 999
	enemies.clear()
	for i in range(24):
		var angle := TAU * i / 24.0
		var ring := 190.0 if i % 2 == 0 else 275.0
		var previous := enemies.size()
		spawn_enemy("normal", player + Vector2.from_angle(angle) * ring)
		if enemies.size() > previous:
			enemies.back().hp = 12
			enemies.back().max_hp = 12
	show_notice("试玩：%s  ·  按 1 - 9 / 0 切换  ·  Esc 退出" % FUSIONS[id].name, 9999.0)

func _process(delta: float) -> void:
	if notice_time > 0: notice_time -= delta
	if state == "shop" and shop_screen == "roster": camp_clock += delta
	if state != "dungeon":
		queue_redraw()
		return
	if touch_enabled and OS.has_feature("web") and bool(JavaScriptBridge.eval("window.matchMedia('(orientation: portrait)').matches", true)):
		reset_touch_joystick()
		pause_return = "dungeon"
		state = "paused"
		queue_redraw()
		return
	elapsed += delta
	if not fusion_preview:
		var current_wave := int(elapsed / 90.0)
		if current_wave > wave_index:
			wave_index = current_wave
			var wave_names := ["群怪来袭", "疾影包围", "远程压制", "重甲推进"]
			show_notice("第 %d 波：%s" % [wave_index + 1, wave_names[wave_index % wave_names.size()]], 3.5)
		if elapsed >= 585.0 and not challenge_warned:
			challenge_warned = true
			show_notice("远古守卫即将降临", 5.0)
	whip_flash = maxf(0.0, whip_flash - delta)
	shield_flash = maxf(0.0, shield_flash - delta)
	regen_flash = maxf(0.0, regen_flash - delta)
	level_flash = maxf(0.0, level_flash - delta)
	hurt_flash = maxf(0.0, hurt_flash - delta)
	pickup_flash = maxf(0.0, pickup_flash - delta)
	gear_pickup_flash = maxf(0.0, gear_pickup_flash - delta)
	update_pickup_flights(delta)
	pulse_flash = maxf(0.0, pulse_flash - delta)
	thorns_flash = maxf(0.0, thorns_flash - delta)
	for explosion in explosions.duplicate():
		explosion.life -= delta
		if explosion.life <= 0: explosions.erase(explosion)
	lightning_flash = maxf(0.0, lightning_flash - delta)
	orbit_angle += delta * 2.4
	for particle in fx_particles.duplicate():
		particle.life -= delta
		particle.pos += particle.velocity * delta
		particle.velocity *= maxf(0.0, 1.0 - delta * 2.0)
		if particle.life <= 0: fx_particles.erase(particle)
	for ring in fx_rings.duplicate():
		ring.life -= delta
		if ring.life <= 0: fx_rings.erase(ring)
	for arc in chain_arcs.duplicate():
		arc.life -= delta
		if arc.life <= 0: chain_arcs.erase(arc)
	for splash in water_splashes.duplicate():
		splash.life -= delta
		if splash.life <= 0: water_splashes.erase(splash)
	for spark in sparks.duplicate():
		spark.life -= delta
		spark.pos += spark.velocity * delta
		if spark.life <= 0: sparks.erase(spark)
	for footprint in footprints.duplicate():
		footprint.life -= delta
		if footprint.life <= 0: footprints.erase(footprint)
	invulnerable = maxf(0.0, invulnerable - delta)
	shield_recharge = maxf(0.0, shield_recharge - delta)
	var direction := Vector2(
		float(Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT)) - float(Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT)),
		float(Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN)) - float(Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP))
	).normalized()
	if touch_direction.length() > 0.12: direction = touch_direction.normalized()
	moving = false
	if direction != Vector2.ZERO:
		facing = direction
		var previous := player
		player = move_with_obstacles(player, direction * 180.0 * delta, 12.0)
		moving = player.distance_squared_to(previous) > 0.0001
		if moving:
			walk_clock += delta
			step_timer -= delta
			if step_timer <= 0:
				step_timer = 0.16
				footprints.append({"pos": player + Vector2(0, 16) - facing * 6, "life": 0.36})
	else:
		step_timer = 0.0
	spawn_timer -= delta
	if spawn_timer <= 0:
		var pool := ["normal", "normal", "normal"]
		if elapsed >= 10: pool.append("bat")
		if elapsed >= 25: pool.append("wisp")
		if elapsed >= 55: pool.append("splitter")
		if elapsed >= 35: pool.append("caster")
		if elapsed >= 45: pool.append("charger")
		if elapsed >= 70: pool.append("brute")
		if elapsed >= 90: pool.append("spitter")
		if elapsed >= 55: pool.append("bomber")
		if elapsed >= 110: pool.append("summoner")
		if elapsed >= 145: pool.append("armored")
		if not fusion_preview and wave_index > 0:
			match wave_index % 4:
				1: pool.append_array(["bat", "bat", "charger"])
				2: pool.append_array(["caster", "spitter", "bomber"])
				3: pool.append_array(["brute", "armored", "armored"])
				0: pool.append_array(["normal", "normal", "summoner"])
		spawn_enemy(pool[rng.randi_range(0, pool.size() - 1)])
		spawn_timer = 0.25 if fusion_preview else maxf(0.24, 0.62 - elapsed * 0.004)
	if not boss_alive:
		boss_timer -= delta
		var challenge_due := not fusion_preview and elapsed >= 600.0 and not challenge_spawned
		if boss_timer <= 0 or challenge_due:
			var before := enemies.size()
			var boss_kind: String = "grove" if challenge_due else ["mini", "boss", "mini", "grove"][boss_round % 4]
			spawn_enemy(boss_kind)
			if enemies.size() > before:
				boss_alive = true
				if challenge_due:
					challenge_spawned = true
					var guardian: Dictionary = enemies.back()
					guardian.challenge = true
					guardian.hp *= 4
					guardian.max_hp = guardian.hp
				GameAudio.play_effect("boss", 1.0)
				boss_round += 1
				show_notice("远古守卫降临" if challenge_due else ("森林巨像出现" if boss_kind == "grove" else ("小 Boss 出现" if boss_kind == "mini" else "大 Boss 出现")), 4.0)
			else:
				boss_timer = 1.0
	update_skills(delta)
	update_bullets(delta)
	update_meteors(delta)
	update_fire_fields(delta)
	update_new_skills(delta)
	update_enemy_marks(delta)
	update_enemies(delta)
	if state == "dungeon": update_enemy_bullets(delta)
	if state == "dungeon" and not fusion_preview: collect_equipment()
	if state == "dungeon" and not fusion_preview: collect_coins()
	queue_redraw()

# Stable coordinates produce the same terrain whenever the player returns.
func terrain_at(cell: Vector2i) -> Dictionary:
	if absi(cell.x) <= 1 and absi(cell.y) <= 1: return {}
	var value: int = absi(hash("%d,%d,scavenger" % [cell.x, cell.y]))
	var roll := value % 100
	if roll >= 18: return {}
	var kind := "tree" if roll < 11 else ("rock" if roll < 16 else "lake")
	var radius := 21.0 if kind == "tree" else (38.0 if kind == "rock" else 42.0)
	var offset := Vector2(float((value / 100) % 45) - 22.0, float((value / 4500) % 45) - 22.0)
	var pos := Vector2(cell) * CELL + Vector2(CELL / 2, CELL / 2) + offset
	if pos.distance_to(Vector2(480, 350)) < 210: return {}
	return {"pos": pos, "radius": radius, "kind": kind}

func obstacles_near(pos: Vector2, reach: float) -> Array:
	var result: Array = []
	var low := Vector2i(floori((pos.x - reach) / CELL), floori((pos.y - reach) / CELL))
	var high := Vector2i(floori((pos.x + reach) / CELL), floori((pos.y + reach) / CELL))
	for x in range(low.x, high.x + 1):
		for y in range(low.y, high.y + 1):
			var obstacle := terrain_at(Vector2i(x, y))
			if not obstacle.is_empty(): result.append(obstacle)
	return result

func can_occupy(pos: Vector2, radius: float) -> bool:
	for obstacle in obstacles_near(pos, radius + 70.0):
		if pos.distance_to(obstacle.pos) < radius + obstacle.radius: return false
	return true

func move_with_obstacles(pos: Vector2, movement: Vector2, radius: float) -> Vector2:
	# Separate axes allow sliding along terrain rather than sticking to it.
	var next := pos + Vector2(movement.x, 0)
	if can_occupy(next, radius): pos = next
	next = pos + Vector2(0, movement.y)
	if can_occupy(next, radius): pos = next
	return pos

func spawn_enemy(kind: String, around: Vector2 = Vector2.INF) -> void:
	var pos := player
	var found := false
	for attempt in range(24):
		var angle := rng.randf_range(0.0, TAU)
		pos = (player + Vector2.from_angle(angle) * rng.randf_range(270.0, 350.0)) if around == Vector2.INF else (around + Vector2.from_angle(angle) * rng.randf_range(25.0, 45.0))
		if can_occupy(pos, 34.0 if kind in ["boss", "grove"] else 24.0):
			found = true
			break
	if not found: return
	var minutes := elapsed / 60.0
	var health := 1 + int(minutes * 0.75 + minutes * minutes * 0.12)
	var speed := 48.0 + minf(elapsed * 0.12, 24.0)
	var radius := 12.0
	if kind == "bat":
		speed *= 1.6
		radius = 11.0
	elif kind == "wisp":
		health += 1
		speed *= 1.15
		radius = 12.0
	elif kind == "splitter":
		health += 2
		speed *= 0.8
		radius = 16.0
	elif kind == "caster":
		health += 1
		speed *= 0.8
		radius = 14.0
	elif kind == "charger":
		health += 1
		speed *= 0.9
		radius = 13.0
	elif kind == "brute":
		health += 4
		speed *= 0.65
		radius = 20.0
	elif kind == "spitter":
		health += 2
		speed *= 0.7
		radius = 15.0
	elif kind == "bomber":
		health += 1
		speed *= 0.85
		radius = 13.0
	elif kind == "summoner":
		health += 2
		speed *= 0.7
		radius = 15.0
	elif kind == "armored":
		health += 3
		speed *= 0.72
		radius = 16.0
	elif kind == "mini":
		health = 18 + boss_round * 3 + int(elapsed / 60.0) * 3
		speed = 62.0
		radius = 23.0
	elif kind == "boss":
		health = 45 + boss_round * 5 + int(elapsed / 60.0) * 5
		speed = 48.0
		radius = 32.0
	elif kind == "grove":
		health = 55 + boss_round * 5 + int(elapsed / 60.0) * 5
		speed = 43.0
		radius = 32.0
	enemies.append({"heading": Vector2.LEFT, "slow_time": 0.0, "armed": false, "pos": pos, "hp": health, "max_hp": health, "speed": speed, "radius": radius, "kind": kind, "attack_timer": rng.randf_range(1.5, 2.4), "charge": 0.0, "dash_time": 0.0, "dash_dir": Vector2.ZERO})

func nearest_enemy(max_distance: float) -> Dictionary:
	var nearest: Dictionary = {}
	var distance := max_distance
	for enemy in enemies:
		var d: float = player.distance_to(enemy.pos)
		if d < distance:
			distance = d
			nearest = enemy
	return nearest

# Visual randomness is separate from loot and combat randomness.
func emit_fx(position: Vector2, color: Color, count: int, speed: float = 80.0) -> void:
	if not fx_full: return
	for i in range(count):
		if fx_particles.size() >= 220: fx_particles.pop_front()
		var angle := fx_rng.randf_range(0.0, TAU)
		var life := fx_rng.randf_range(0.25, 0.55)
		fx_particles.append({"pos": position, "velocity": Vector2.from_angle(angle) * fx_rng.randf_range(speed * 0.4, speed), "life": life, "max_life": life, "color": color, "size": fx_rng.randf_range(2.0, 4.5)})

func emit_ring(position: Vector2, color: Color, radius: float) -> void:
	if not fx_full: return
	if fx_rings.size() >= 24: fx_rings.pop_front()
	fx_rings.append({"pos": position, "color": color, "radius": radius, "life": 0.38, "max_life": 0.38})

func update_skills(delta: float) -> void:
	if fusions.has("briar_lash"):
		whip_timer -= delta
		if whip_timer <= 0:
			whip_timer = 0.42
			var target := nearest_enemy(190.0)
			attack_direction = facing if target.is_empty() else (target.pos - player).normalized()
			whip_flash = 0.15
			for enemy in enemies.duplicate():
				var offset: Vector2 = enemy.pos - player
				if offset.length() < 185 + enemy.radius and (offset.length() < 25 or attack_direction.dot(offset.normalized()) > 0.15):
					hit_enemy(enemy, combat_damage() + 7)
			GameAudio.play_effect("attack", 0.25)
	if fusions.has("phoenix_volley"):
		spread_timer -= delta
		if spread_timer <= 0:
			spread_timer = 1.2
			var target := nearest_enemy(700)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			for i in range(5):
				bullets.append({"pos": player, "velocity": aim.rotated((i - 2) * 0.18) * 300.0, "damage": combat_damage() + 5, "kind": "phoenix_arrow", "radius": 40.0})
			GameAudio.play_effect("projectile", 0.22)
	if fusions.has("glacial_meteor"):
		meteor_timer -= delta
		if meteor_timer <= 0:
			meteor_timer = 2.4
			var target := nearest_enemy(600)
			var landing: Vector2 = player + facing * 180 if target.is_empty() else target.pos
			meteors.append({"pos": landing, "delay": 0.75, "radius": 92.0, "damage": combat_damage() + 9, "ice": true})
			GameAudio.play_effect("cast", 0.3)
	if fusions.has("meteor_rain"):
		meteor_timer -= delta
		if meteor_timer <= 0:
			meteor_timer = 3.5
			var target := nearest_enemy(600)
			var center: Vector2 = player + facing * 180 if target.is_empty() else target.pos
			for i in range(4):
				var offset := Vector2.from_angle(TAU * i / 4.0 + elapsed * 0.4) * (35.0 if i else 0.0)
				meteors.append({"pos": center + offset, "delay": 0.75 + i * 0.18, "radius": 62.0, "damage": combat_damage() + 7, "fusion": true})
			GameAudio.play_effect("cast", 0.3)
	if fusions.has("radiant_guard"):
		pulse_timer -= delta
		if pulse_timer <= 0:
			pulse_timer = 1.65
			pulse_flash = 0.4
			emit_ring(player, Color("ffe5a1"), 185.0)
			for enemy in enemies.duplicate():
				if player.distance_to(enemy.pos) < 185 + enemy.radius:
					hit_enemy(enemy, combat_damage() + 6)
			GameAudio.play_effect("cast", 0.3)
	if fusions.has("thunder_scythe"):
		scythe_timer -= delta
		if scythe_timer <= 0:
			scythe_timer = 1.5
			var target := nearest_enemy(700)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			for angle in [-0.25, 0.0, 0.25]:
				bullets.append({"pos": player, "velocity": aim.rotated(angle) * 260.0, "kind": "thunder_scythe", "damage": combat_damage() + 5, "life": 2.4, "outbound": true, "travel": 0.0, "hit": []})
			GameAudio.play_effect("projectile", 0.2)
	if fusions.has("glacier_volley"):
		spread_timer -= delta
		if spread_timer <= 0:
			spread_timer = 0.9
			var target := nearest_enemy(700)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			for i in range(7):
				bullets.append({"pos": player, "velocity": aim.rotated((i - 3) * 0.16) * 320.0, "damage": combat_damage() + 5, "kind": "glacier_arrow"})
			GameAudio.play_effect("projectile", 0.22)
	if fusions.has("storm_tide"):
		water_timer -= delta
		if water_timer <= 0:
			water_timer = 1.35
			var target := nearest_enemy(700)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			for i in range(6):
				var direction := aim.rotated(TAU * i / 6.0)
				bullets.append({"pos": player + direction * 20, "velocity": direction * 270.0, "damage": combat_damage() + 8, "kind": "storm_tide", "hit": [], "life": 2.0})
				water_splash(player + direction * 22, direction, false)
			emit_ring(player, Color("93eaff"), 125.0)
			GameAudio.play_effect("cast", 0.3)
	if fusions.has("flame_vortex"):
		tornado_timer -= delta
		if tornado_timer <= 0:
			tornado_timer = 3.2
			var target := nearest_enemy(600)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			for i in range(3):
				var direction := aim.rotated(TAU * i / 3.0)
				tornadoes.append({"pos": player + direction * 58, "velocity": direction * 78.0, "life": 4.5, "tick": 0.0, "radius": 86.0, "fusion": true, "trail": 0.0})
			emit_ring(player, Color("ffb75f"), 145.0)
			GameAudio.play_effect("cast", 0.3)
	if fusions.has("ice_blades"):
		orbit_timer -= delta
		if orbit_timer <= 0:
			orbit_timer = 0.3
			for enemy in enemies.duplicate():
				for point in orbit_positions():
					if point.distance_to(enemy.pos) < enemy.radius + 14:
						enemy.slow_time = 2.0
						hit_enemy(enemy, combat_damage() + 5, point)
						break
	if levels.whip > 0:
		whip_timer -= delta
		if whip_timer <= 0:
			whip_timer = maxf(0.25, 0.58 - 0.05 * (levels.whip - 1))
			var target := nearest_enemy(125.0 + levels.whip * 12)
			attack_direction = facing
			if not target.is_empty() and player.distance_to(target.pos) > 0:
				attack_direction = (target.pos - player).normalized()
			whip_flash = 0.15
			emit_fx(player + attack_direction * 35, Color("ffd78b"), 4, 55.0)
			GameAudio.play_effect("attack", 0.25)
			for enemy in enemies.duplicate():
				var offset: Vector2 = enemy.pos - player
				if offset.length() < 100 + levels.whip * 12 + enemy.radius and (offset.length() < 25 or attack_direction.dot(offset.normalized()) > 0.25):
					hit_enemy(enemy, combat_damage() + levels.whip - 1)
	if levels.bullet > 0:
		bullet_timer -= delta
		if bullet_timer <= 0:
			bullet_timer = maxf(0.25, 0.9 - levels.bullet * 0.1)
			var target := nearest_enemy(1000)
			var aim := facing
			if not target.is_empty() and player.distance_to(target.pos) > 0:
				aim = (target.pos - player).normalized()
			GameAudio.play_effect("projectile", 0.22)
			bullets.append({"pos": player, "velocity": aim * 340.0, "damage": combat_damage() + levels.bullet - 1})
	if levels.shield > 0:
		shield_timer -= delta
		if shield_timer <= 0:
			shield_timer = maxf(0.8, 2.8 - levels.shield * 0.25)
			shield_flash = 0.25
			emit_ring(player, Color("8edbe7"), 65.0 + levels.shield * 6)
			for enemy in enemies.duplicate():
				if player.distance_to(enemy.pos) < 65 + levels.shield * 6 + enemy.radius:
					hit_enemy(enemy, combat_damage() + levels.shield - 1)

	if levels.lightning > 0:
		lightning_timer -= delta
		if lightning_timer <= 0:
			lightning_timer = maxf(0.8, 2.5 - levels.lightning * 0.25)
			var targets := enemies.duplicate()
			targets.sort_custom(func(a, b): return player.distance_squared_to(a.pos) < player.distance_squared_to(b.pos))
			lightning_points.clear()
			for enemy in targets:
				if player.distance_to(enemy.pos) > 270 or lightning_points.size() >= levels.lightning + 1: break
				lightning_points.append(enemy.pos)
				hit_enemy(enemy, combat_damage() + levels.lightning)
			if lightning_points.is_empty(): lightning_points.append(player + facing * 105.0)
			lightning_flash = 0.32
			for point in lightning_points: emit_fx(point, Color("b7e8f0"), 4, 70.0)
			GameAudio.play_effect("cast", 0.3)
	if levels.orbit > 0:
		orbit_timer -= delta
		if orbit_timer <= 0:
			orbit_timer = 0.22
			for enemy in enemies.duplicate():
				for point in orbit_positions():
					if point.distance_to(enemy.pos) < enemy.radius + 9:
						hit_enemy(enemy, combat_damage() + levels.orbit - 1)
						break
	if levels.regen > 0:
		regen_timer -= delta
		if regen_timer <= 0:
			regen_timer = 4.0 - 0.4 * (levels.regen - 5) if levels.regen > 5 else maxf(4.0, 14.0 - levels.regen * 2.0)
			if hp < max_health():
				hp += 1
				regen_flash = 1.1

	if levels.spread > 0:
		spread_timer -= delta
		if spread_timer <= 0:
			spread_timer = maxf(0.55, 1.5 - levels.spread * 0.1)
			var target := nearest_enemy(700)
			var aim := facing
			if not target.is_empty() and player.distance_to(target.pos) > 0:
				aim = (target.pos - player).normalized()
			GameAudio.play_effect("projectile", 0.22)
			var count: int = levels.spread + 2
			for i in range(count):
				var angle: float = (i - (count - 1) / 2.0) * 0.18
				bullets.append({"pos": player, "velocity": aim.rotated(angle) * 300.0, "damage": combat_damage() + int((levels.spread - 1) / 2), "kind": "arrow"})
	if levels.meteor > 0:
		meteor_timer -= delta
		if meteor_timer <= 0:
			var target := nearest_enemy(600)
			var landing: Vector2 = player + facing * 180.0
			if not target.is_empty(): landing = target.pos
			meteor_timer = maxf(1.2, 3.3 - levels.meteor * 0.3)
			GameAudio.play_effect("cast", 0.3)
			meteors.append({"pos": landing, "delay": 0.75, "radius": 45.0 + levels.meteor * 7, "damage": combat_damage() + levels.meteor * 2})
	if levels.pulse > 0:
		pulse_timer -= delta
		if pulse_timer <= 0:
			pulse_timer = maxf(1.0, 3.4 - levels.pulse * 0.3)
			pulse_flash = 0.4
			emit_fx(player, Color("e3c9fa"), 12, 115.0)
			GameAudio.play_effect("cast", 0.3)
			var radius: float = 110 + levels.pulse * 15
			for enemy in enemies.duplicate():
				if player.distance_to(enemy.pos) < radius + enemy.radius:
					hit_enemy(enemy, combat_damage() + levels.pulse - 1)

	if levels.fireball > 0:
		fireball_timer -= delta
		if fireball_timer <= 0:
			var target := nearest_enemy(700)
			fireball_timer = maxf(0.8, 2.1 - levels.fireball * 0.15)
			var aim := facing
			if not target.is_empty() and player.distance_to(target.pos) > 0:
				aim = (target.pos - player).normalized()
			GameAudio.play_effect("projectile", 0.22)
			bullets.append({"pos": player, "velocity": aim * 250.0, "damage": combat_damage() + levels.fireball, "kind": "fireball", "radius": 34.0 + levels.fireball * 5})

	if levels.waterwave > 0:
		water_timer -= delta
		if water_timer <= 0:
			water_timer = maxf(0.8, 2.2 - levels.waterwave * 0.15)
			var target := nearest_enemy(700)
			var aim := facing
			if not target.is_empty() and player.distance_to(target.pos) > 0:
				aim = (target.pos - player).normalized()
			bullets.append({"pos": player, "velocity": aim * 230.0, "damage": combat_damage() + levels.waterwave - 1, "kind": "waterwave", "hit": [], "life": 2.0})
			water_splash(player + aim * 12.0, aim, false)
			GameAudio.play_effect("cast", 0.3)
	if levels.tornado > 0:
		tornado_timer -= delta
		if tornado_timer <= 0:
			tornado_timer = maxf(2.0, 5.0 - levels.tornado * 0.35)
			var target := nearest_enemy(600)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			tornadoes.append({"pos": player + aim * 35, "velocity": aim * 55.0, "life": 3.2, "tick": 0.0, "radius": 42.0 + levels.tornado * 4})
			GameAudio.play_effect("cast", 0.3)
	if levels.chain > 0:
		chain_timer -= delta
		if chain_timer <= 0:
			chain_timer = maxf(0.8, 2.4 - levels.chain * 0.2)
			cast_chain()
	if levels.scythe > 0:
		scythe_timer -= delta
		if scythe_timer <= 0:
			scythe_timer = maxf(1.0, 2.6 - levels.scythe * 0.2)
			var target := nearest_enemy(700)
			var aim: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			bullets.append({"pos": player, "velocity": aim * 260.0, "kind": "scythe", "damage": combat_damage() + levels.scythe - 1, "life": 2.4, "outbound": true, "travel": 0.0, "hit": []})
			GameAudio.play_effect("projectile", 0.2)
	if levels.ice_trap > 0:
		trap_timer -= delta
		if trap_timer <= 0:
			trap_timer = maxf(1.0, 3.2 - levels.ice_trap * 0.25)
			var target := nearest_enemy(250)
			var direction: Vector2 = facing if target.is_empty() else (target.pos - player).normalized()
			if ice_traps.size() >= 6: ice_traps.pop_front()
			ice_traps.append({"pos": player + direction * 65.0, "life": 9.0, "radius": 22.0 + levels.ice_trap * 2})
			GameAudio.play_effect("cast", 0.3)
	if levels.firefield > 0:
		firefield_timer -= delta
		if firefield_timer <= 0:
			firefield_timer = maxf(2.5, 5.5 - levels.firefield * 0.35)
			var target := nearest_enemy(450)
			var position: Vector2 = player + facing * 130.0
			if not target.is_empty(): position = target.pos
			emit_ring(position, Color("f7954f"), 45.0 + levels.firefield * 7)
			emit_fx(position, Color("ffc073"), 12, 80.0)
			fire_fields.append({"pos": position, "life": 3.0, "tick": 0.0, "radius": 45.0 + levels.firefield * 7, "damage": combat_damage() + int((levels.firefield - 1) / 2)})
			GameAudio.play_effect("cast", 0.3)

func cast_chain() -> void:
	var current := player
	var visited: Array = []
	for jump in range(2 + levels.chain):
		var best: Dictionary = {}
		var distance := 300.0 if jump == 0 else 130.0
		for enemy in enemies:
			if visited.has(enemy): continue
			var d: float = current.distance_to(enemy.pos)
			if d < distance:
				best = enemy
				distance = d
		if best.is_empty(): break
		visited.append(best)
		var next: Vector2 = best.pos
		chain_arcs.append({"from": current, "to": next, "life": 0.25})
		hit_enemy(best, combat_damage() + int((levels.chain - 1) / 2), current)
		current = next
	if visited.is_empty(): chain_arcs.append({"from": player, "to": player + facing * 80.0, "life": 0.25})
	GameAudio.play_effect("cast", 0.3)

func update_new_skills(delta: float) -> void:
	for tornado in tornadoes.duplicate():
		tornado.life -= delta
		tornado.pos += tornado.velocity * delta
		tornado.tick -= delta
		if tornado.get("fusion", false):
			tornado.trail -= delta
			if tornado.trail <= 0:
				tornado.trail = 0.55
				fire_fields.append({"pos": tornado.pos, "life": 1.2, "tick": 0.0, "radius": 32.0, "damage": combat_damage() + 2})
		for enemy in enemies.duplicate():
			var offset: Vector2 = tornado.pos - enemy.pos
			if offset.length() < tornado.radius + enemy.radius:
				if enemy.kind not in ["mini", "boss", "grove"] and offset.length() > 4.0:
					enemy.pos += offset.normalized() * minf(offset.length() - 4.0, 42.0 * delta)
				if tornado.tick <= 0: hit_enemy(enemy, combat_damage() + (7 if tornado.get("fusion", false) else int((levels.tornado - 1) / 2)), tornado.pos)
		if tornado.tick <= 0: tornado.tick = 0.6
		if tornado.life <= 0: tornadoes.erase(tornado)
	for trap in ice_traps.duplicate():
		trap.life -= delta
		if trap.has("fuse"):
			trap.fuse -= delta
			if trap.fuse <= 0:
				for enemy in enemies.duplicate():
					if enemy.pos.distance_to(trap.pos) <= trap.radius + enemy.radius:
						enemy.slow_time = 2.0 + levels.ice_trap * 0.25
						hit_enemy(enemy, combat_damage() + levels.ice_trap, trap.pos)
				water_splash(trap.pos, Vector2.UP, true)
				explosions.append({"pos": trap.pos, "radius": trap.radius, "life": 0.4, "ice": true})
				ice_traps.erase(trap)
				continue
		else:
			for enemy in enemies:
				if enemy.pos.distance_to(trap.pos) <= trap.radius + enemy.radius:
					trap.fuse = 0.65
					break
		if trap.life <= 0 and not trap.has("fuse"): ice_traps.erase(trap)

func damage_player(amount := 1) -> void:
	if invulnerable > 0 or state != "dungeon": return
	if (levels.shield > 0 or fusions.has("radiant_guard")) and shield_recharge <= 0:
		shield_recharge = 3.0 if fusions.has("radiant_guard") else maxf(3.0, 8.0 - levels.shield)
		shield_flash = 0.4
		invulnerable = 0.5
	else:
		hp -= amount
		hurt_flash = 0.25
		invulnerable = 1.0
		GameAudio.play_effect("hurt", 0.3)
		if hp <= 0: end_run()

func update_enemy_marks(delta: float) -> void:
	for mark in enemy_marks.duplicate():
		mark.delay -= delta
		if mark.delay <= 0:
			if player.distance_to(mark.pos) < mark.radius + 11.0: damage_player(mark.get("damage", 1))
			explosions.append({"pos": mark.pos, "radius": mark.radius, "life": 0.4, "enemy": true})
			GameAudio.play_effect("impact", 0.2)
			enemy_marks.erase(mark)

func update_fire_fields(delta: float) -> void:
	for field in fire_fields.duplicate():
		field.life -= delta
		if field.life <= 0:
			fire_fields.erase(field)
			continue
		field.tick -= delta
		if field.tick <= 0:
			field.tick = 0.6
			for enemy in enemies.duplicate():
				if enemy.pos.distance_to(field.pos) < field.radius + enemy.radius:
					hit_enemy(enemy, field.damage)

func update_meteors(delta: float) -> void:
	for meteor in meteors.duplicate():
		meteor.delay -= delta
		if meteor.delay <= 0:
			GameAudio.play_effect("impact", 0.12)
			emit_ring(meteor.pos, Color("9be8ff") if meteor.get("ice", false) else Color("ffb36c"), meteor.radius)
			emit_fx(meteor.pos, Color("d8faff") if meteor.get("ice", false) else Color("ffc784"), 16, 145.0)
			for enemy in enemies.duplicate():
				if enemy.pos.distance_to(meteor.pos) < meteor.radius + enemy.radius:
					if meteor.get("ice", false): enemy.slow_time = 3.0
					hit_enemy(enemy, meteor.damage)
			explosions.append({"pos": meteor.pos, "radius": meteor.radius, "life": 0.4, "ice": meteor.get("ice", false)})
			if meteor.get("fusion", false):
				fire_fields.append({"pos": meteor.pos, "life": 2.0, "tick": 0.0, "radius": 38.0, "damage": combat_damage() + 2})
			meteors.erase(meteor)

func orbit_positions() -> Array:
	var points: Array = []
	for i in range(6 if fusions.has("ice_blades") else maxi(0, levels.orbit)):
		var angle: float = orbit_angle + TAU * i / (6 if fusions.has("ice_blades") else levels.orbit)
		points.append(player + Vector2.from_angle(angle) * 70.0)
	return points

func update_bullets(delta: float) -> void:
	for bullet in bullets.duplicate():
		if bullet.get("kind", "") in ["scythe", "thunder_scythe"]:
			bullet.life -= delta
			bullet.travel += delta
			if bullet.outbound and bullet.travel >= 0.65:
				bullet.outbound = false
				bullet.hit.clear()
			if not bullet.outbound:
				var back: Vector2 = player - bullet.pos
				if back.length() < 18.0 or bullet.life <= 0:
					bullets.erase(bullet)
					continue
				bullet.velocity = back.normalized() * 300.0
		bullet.pos += bullet.velocity * delta
		if bullet.get("kind", "bullet") in ["waterwave", "storm_tide"]:
			bullet.life -= delta
			if bullet.life <= 0:
				water_splash(bullet.pos, bullet.velocity.normalized(), true)
				bullets.erase(bullet)
				continue
		if bullet.pos.distance_to(player) > 800 or not can_occupy(bullet.pos, 3.0):
			if bullet.get("kind", "bullet") in ["waterwave", "storm_tide"]: water_splash(bullet.pos, bullet.velocity.normalized(), true)
			bullets.erase(bullet)
			continue
		for enemy in enemies.duplicate():
			var hit_radius: float = 58.0 if bullet.get("kind", "bullet") == "storm_tide" else (18.0 if bullet.get("kind", "bullet") == "waterwave" else 6.0)
			if bullet.pos.distance_to(enemy.pos) < enemy.radius + hit_radius:
				if bullet.get("kind", "bullet") in ["scythe", "thunder_scythe"]:
					if not bullet.hit.has(enemy):
						bullet.hit.append(enemy)
						hit_enemy(enemy, bullet.damage, bullet.pos - bullet.velocity.normalized() * 20.0)
						if bullet.kind == "thunder_scythe":
							for other in enemies.duplicate():
								if other != enemy and other.pos.distance_to(enemy.pos) < 110:
									chain_arcs.append({"from": enemy.pos, "to": other.pos, "life": 0.25})
									hit_enemy(other, maxi(1, int(bullet.damage / 2)), enemy.pos)
									break
					continue
				if bullet.get("kind", "bullet") in ["waterwave", "storm_tide"]:
					if not bullet.hit.has(enemy):
						bullet.hit.append(enemy)
						water_splash(enemy.pos, bullet.velocity.normalized(), true)
						hit_enemy(enemy, bullet.damage)
						if bullet.kind == "storm_tide":
							var struck := 0
							for other in enemies.duplicate():
								if other != enemy and other.pos.distance_to(enemy.pos) < 130 and struck < 3:
									chain_arcs.append({"from": enemy.pos, "to": other.pos, "life": 0.25})
									hit_enemy(other, maxi(1, int(bullet.damage / 2)), enemy.pos)
									struck += 1
					continue
				if bullet.get("kind", "bullet") == "glacier_arrow":
					for victim in enemies.duplicate():
						if victim.pos.distance_to(bullet.pos) < 32 + victim.radius:
							victim.slow_time = 2.0
							hit_enemy(victim, bullet.damage if victim == enemy else maxi(1, int(bullet.damage / 2)), bullet.pos)
					water_splash(bullet.pos, bullet.velocity.normalized(), true)
					emit_ring(bullet.pos, Color("adf0ff"), 32.0)
				elif bullet.get("kind", "bullet") in ["fireball", "phoenix_arrow"]:
					for victim in enemies.duplicate():
						if victim.pos.distance_to(bullet.pos) < bullet.radius + victim.radius:
							hit_enemy(victim, bullet.damage)
					explosions.append({"pos": bullet.pos, "radius": bullet.radius, "life": 0.4})
				else:
					hit_enemy(enemy, bullet.damage)
				bullets.erase(bullet)
				break

func hit_enemy(enemy: Dictionary, amount: int, source: Vector2 = Vector2.INF) -> void:
	if not enemies.has(enemy): return
	if source == Vector2.INF: source = player
	if enemy.kind == "armored":
		var incoming: Vector2 = (source - enemy.pos).normalized()
		if incoming.dot(enemy.get("heading", Vector2.LEFT)) > 0.35:
			amount = maxi(1, ceili(amount * 0.5))
	enemy.hp -= amount
	GameAudio.play_effect("impact", 0.18)
	var hit_color := Color("ffe5a4") if enemy.hp <= 0 else Color("f5bba3")
	emit_fx(enemy.pos, hit_color, 8 if enemy.hp <= 0 else 4, 120.0)
	if enemy.hp <= 0: emit_ring(enemy.pos, hit_color, 24.0 if enemy.kind == "normal" else 40.0)
	for i in range(4 if fx_full else 1):
		if sparks.size() >= 160: sparks.pop_front()
		sparks.append({"pos": enemy.pos, "velocity": Vector2.from_angle(fx_rng.randf_range(0, TAU)) * fx_rng.randf_range(35, 100), "life": 0.22, "color": hit_color})
	if enemy.hp <= 0:
		run_kills += 1
		if fusion_preview:
			enemies.erase(enemy)
			return
		if enemy.kind == "splitter" and enemies.size() < 88:
			for i in range(2): spawn_enemy("bat", enemy.pos)
		if enemy.kind in ["mini", "boss", "grove"] or rng.randf() < 0.02:
			var item: Dictionary = equipment.generate(rng, elapsed, "boss" if enemy.kind == "grove" else enemy.kind)
			gear_drops.append({"pos": enemy.pos, "item": item, "boss_reward": enemy.kind in ["mini", "boss", "grove"]})
		var count := 25 if enemy.get("challenge", false) else (5 if enemy.kind == "mini" else (10 if enemy.kind in ["boss", "grove"] else 1))
		for i in range(count):
			loot.append(enemy.pos + Vector2(rng.randf_range(-22, 22), rng.randf_range(-22, 22)))
		if enemy.kind in ["mini", "boss", "grove"]:
			if enemy.kind == "grove": enemy_marks.clear()
			boss_alive = false
			boss_timer = 30.0
			show_notice("远古守卫已击败" if enemy.get("challenge", false) else "Boss 已击败")
		enemies.erase(enemy)

func update_enemies(delta: float) -> void:
	for enemy in enemies.duplicate():
		var offset: Vector2 = player - enemy.pos
		if offset.length() > 1600 and enemy.kind not in ["mini", "boss", "grove"]:
			enemies.erase(enemy)
			continue
		enemy.slow_time = maxf(0.0, enemy.get("slow_time", 0.0) - delta)
		if enemy.kind == "armored" and offset.length() > 1.0:
			enemy.heading = enemy.heading.lerp(offset.normalized(), minf(1.0, delta * 0.75)).normalized()
		if enemy.kind == "bomber":
			if offset.length() < 90.0 and not enemy.armed:
				enemy.armed = true
				enemy.attack_timer = 1.0
			if enemy.armed:
				enemy.attack_timer -= delta
				enemy.charge = maxf(0.01, enemy.attack_timer)
				if enemy.attack_timer <= 0.0:
					if player.distance_to(enemy.pos) < 55.0: damage_player()
					explosions.append({"pos": enemy.pos, "radius": 48.0, "life": 0.4, "enemy": true})
					enemies.erase(enemy)
					continue
		if enemy.kind == "summoner":
			enemy.attack_timer -= delta
			if enemy.attack_timer <= 0:
				if enemies.size() < 90:
					for i in range(2): spawn_enemy("normal", enemy.pos)
				enemy.attack_timer = 7.0
		if enemy.kind == "grove":
			enemy.attack_timer -= delta
			if enemy.attack_timer <= 0:
				var marked: Vector2 = player
				var challenge: bool = enemy.get("challenge", false)
				enemy_marks.append({"pos": marked, "radius": 60.0 if challenge else 52.0, "delay": 1.2 if challenge else 1.0, "duration": 1.2 if challenge else 1.0, "damage": 2 if challenge else 1})
				if enemy.hp <= enemy.max_hp * 0.5:
					for side in [-1.0, 1.0]:
						enemy_marks.append({"pos": marked + Vector2(side * 90.0, 0), "radius": 42.0, "delay": 1.35 if challenge else 1.15, "duration": 1.35 if challenge else 1.15, "damage": 2 if challenge else 1})
				enemy.attack_timer = 2.8 if challenge else 3.8
		if enemy.kind == "caster" or enemy.kind == "spitter" or enemy.kind == "mini" or enemy.kind == "boss":
			enemy.attack_timer -= delta
			enemy.charge = maxf(0.0, enemy.get("charge", 0.0) - delta)
			if enemy.attack_timer <= 0.55 and enemy.attack_timer > 0:
				enemy.charge = enemy.attack_timer
			if enemy.attack_timer <= 0:
				var aim := offset.normalized() if offset.length() > 0 else Vector2.LEFT
				var angles := [-0.22, 0.0, 0.22] if enemy.kind == "boss" or enemy.kind == "spitter" else [0.0]
				for angle in angles:
					enemy_bullets.append({"pos": enemy.pos, "velocity": aim.rotated(angle) * (135.0 if enemy.kind == "boss" else 145.0), "life": 4.0})
				enemy.attack_timer = 3.5 if enemy.kind == "caster" or enemy.kind == "spitter" else 2.7
				enemy.charge = 0.0
		if enemy.kind == "charger":
			enemy.dash_time = maxf(0.0, enemy.dash_time - delta)
			if enemy.dash_time <= 0:
				enemy.attack_timer -= delta
				if enemy.attack_timer <= 0.7 and enemy.attack_timer > 0:
					enemy.charge = enemy.attack_timer
				if enemy.attack_timer <= 0:
					enemy.dash_dir = offset.normalized() if offset.length() > 0 else Vector2.LEFT
					enemy.dash_time = 0.48
					enemy.attack_timer = 3.5
					enemy.charge = 0.0
		if offset.length() > 1:
			var slow := 0.55 if enemy.slow_time > 0.0 else 1.0
			if levels.frost > 0 and offset.length() < 100 + levels.frost * 18:
				slow = minf(slow, maxf(0.45, 0.8 - levels.frost * 0.06))
			var direction := offset.normalized()
			if enemy.kind == "wisp":
				direction = (direction + direction.orthogonal() * sin(elapsed * 3.0 + enemy.pos.x * 0.02) * 0.8).normalized()
			if enemy.kind == "caster" or enemy.kind == "spitter" or enemy.kind == "summoner":
				if offset.length() < 150: direction = -direction
				elif offset.length() < 240: direction = Vector2.ZERO
			if enemy.kind == "bomber" and enemy.armed: direction = Vector2.ZERO
			if enemy.kind == "armored": direction = enemy.heading
			if enemy.kind == "charger":
				if enemy.dash_time > 0: direction = enemy.dash_dir
				elif enemy.charge > 0: direction = Vector2.ZERO
			var multiplier := 3.8 if enemy.kind == "charger" and enemy.dash_time > 0 else 1.0
			var step: Vector2 = direction * enemy.speed * slow * multiplier * delta
			# Enemies pass through scenery so terrain never stalls the survivor loop.
			enemy.pos += step
		if state != "dungeon": return
		if enemy.kind != "bomber" and offset.length() < enemy.radius + 11 and invulnerable <= 0:
			if levels.thorns > 0 or fusions.has("briar_lash"):
				thorns_flash = 0.45
				for victim in enemies.duplicate():
					if player.distance_to(victim.pos) < (110 if fusions.has("briar_lash") else 45 + levels.thorns * 8) + victim.radius:
						hit_enemy(victim, combat_damage() + (6 if fusions.has("briar_lash") else levels.thorns))
			damage_player()
			if state != "dungeon": return

func update_enemy_bullets(delta: float) -> void:
	for bullet in enemy_bullets.duplicate():
		bullet.pos += bullet.velocity * delta
		bullet.life -= delta
		if bullet.life <= 0 or bullet.pos.distance_to(player) > 900:
			enemy_bullets.erase(bullet)
			continue
		if bullet.pos.distance_to(player) < 16:
			enemy_bullets.erase(bullet)
			damage_player()
			if state != "dungeon": return

# Pickup is committed immediately; this bounded list only animates the already-collected item.
func start_pickup_flight(origin: Vector2, kind: String, quality: int = 0) -> void:
	if pickup_flights.size() >= 100: pickup_flights.pop_front()
	var distance := origin.distance_to(player)
	var duration := clampf(0.22 + distance / 700.0, 0.24, 0.55)
	pickup_flights.append({"start": origin, "pos": origin, "previous": origin, "kind": kind, "quality": quality, "elapsed": 0.0, "duration": duration})

func update_pickup_flights(delta: float) -> void:
	for flight in pickup_flights.duplicate():
		flight.elapsed += delta
		var t: float = clampf(flight.elapsed / flight.duration, 0.0, 1.0)
		var eased: float = t * t * (3.0 - 2.0 * t)
		flight.previous = flight.pos
		var target := player + Vector2(0, -5)
		flight.pos = flight.start.lerp(target, eased) + Vector2(0, -sin(t * PI) * 10.0)
		if t >= 1.0:
			if flight.kind == "gear": gear_pickup_flash = 0.35
			else: pickup_flash = 0.3
			pickup_flights.erase(flight)

func collect_coins() -> void:
	for coin in loot.duplicate():
		if player.distance_to(coin) > 2000:
			loot.erase(coin)
			continue
		if player.distance_to(coin) <= pickup_radius():
			loot.erase(coin)
			start_pickup_flight(coin, "coin")
			GameAudio.play_effect("coin", 0.12)
			run_coins += 1
			card_progress += 1
			if card_progress >= card_goal:
				show_cards()
				if state == "cards": return

func show_cards() -> void:
	choices.clear()
	var available: Array = []
	var learned: Array = []
	for skill in SKILLS:
		if levels[skill] >= 0 and levels[skill] < MAX_LEVEL:
			available.append(skill)
			if levels[skill] > 0: learned.append(skill)
	available.shuffle()
	learned.shuffle()
	if not learned.is_empty():
		choices.append(learned[0])
		available.erase(learned[0])
	while choices.size() < 3 and not available.is_empty():
		choices.append(available.pop_back())
	choices.shuffle()
	var eligible: Array = []
	for fusion in FUSIONS:
		if not fusions.has(fusion) and FUSIONS[fusion].parts.all(func(part): return levels[part] >= FUSION_LEVEL):
			eligible.append(fusion)
	eligible.shuffle()
	if not eligible.is_empty():
		if choices.size() >= 3: choices.pop_back()
		choices.push_front(eligible[0])
	if choices.is_empty():
		card_progress = 0
		return
	reset_touch_joystick()
	state = "cards"

func choose_skill(index: int) -> void:
	GameAudio.play_effect("select", 0.05)
	var skill: String = choices[index]
	if FUSIONS.has(skill):
		for part in FUSIONS[skill].parts: levels[part] = -1
		fusions[skill] = true
		show_notice("融合成功：%s！" % FUSIONS[skill].name)
	else:
		levels[skill] += 1
		show_notice("%s 升至 %d 级！" % [NAMES[skill], levels[skill]])
	level_flash = 0.75
	card_progress -= card_goal
	card_goal += 3
	state = "dungeon"

func end_run(quit_early := false) -> void:
	if state != "dungeon" and state != "cards" and state != "paused": return
	var old_leaderboard: Dictionary = save_data.get("leaderboard", {}).duplicate(true)
	if not fusion_preview and int(elapsed) >= 1 and not leaderboard_url.is_empty():
		_queue_run()
	if not _save_progress():
		save_data["leaderboard"] = old_leaderboard
		if state != "paused": pause_return = state
		state = "paused"
		show_notice("结算保存失败，请检查存档后重试。", 30.0)
		return
	state = "shop"
	_send_pending_scores()
	var result := "已结束本局" if quit_early else "本局结束"
	show_notice("%s：生存 %d 秒。" % [result, int(elapsed)], 20.0)

func show_notice(message: String, duration := 4.0) -> void:
	notice = message
	notice_time = duration

func combat_damage() -> int:
	return 1 + int(equipment.totals(HEROES[hero_index].name).attack)

func max_health() -> int:
	return 6 + int(equipment.totals(HEROES[hero_index].name).health)

func pickup_radius() -> float:
	return 35.0 + levels.magnet * 35.0 + int(equipment.totals(HEROES[hero_index].name).pickup)

func collect_equipment() -> void:
	for drop in gear_drops.duplicate():
		if player.distance_to(drop.pos) <= pickup_radius():
			var previous: Dictionary = equipment.serialize().duplicate(true)
			var old_hp := hp
			var old_max := max_health()
			equipment.inventory.append(drop.item)
			var hero: String = HEROES[hero_index].name
			var recommendations: Dictionary = equipment.recommend_items(hero)
			var changes := 0
			for slot in EquipmentModel.SLOTS:
				if not recommendations.has(slot): continue
				var item: Dictionary = recommendations[slot]
				if equipment.equipped_item(hero, slot).get("id", "") == item.id: continue
				equipment.equip(hero, item)
				changes += 1
			hp = clampi(hp + maxi(0, max_health() - old_max), 1, max_health())
			if _save_progress():
				gear_drops.erase(drop)
				start_pickup_flight(drop.pos, "gear", int(drop.item.quality))
				GameAudio.play_effect("coin", 0.12)
				show_notice(("已穿戴" if changes > 0 else "获得") + " %s · %s" % [EquipmentModel.RARITIES[drop.item.quality], drop.item.name])
			else:
				equipment.restore(previous)
				hp = old_hp
				show_notice("装备保存失败，请检查存档；物品仍在地上。")

func _save_progress() -> bool:
	if save_blocked: return false
	var data := save_data.duplicate(true)
	data["save_version"] = 1
	data["equipment"] = equipment.serialize()
	var temp := SAVE_PATH + ".tmp"
	var file := FileAccess.open(temp, FileAccess.WRITE)
	if not file: return false
	file.store_string(JSON.stringify(data))
	file.flush()
	var err := file.get_error()
	file.close()
	if err != OK: return false
	var temp_abs := ProjectSettings.globalize_path(temp)
	var save_abs := ProjectSettings.globalize_path(SAVE_PATH)
	if FileAccess.file_exists(SAVE_PATH):
		if DirAccess.copy_absolute(save_abs, save_abs + ".bak") != OK: return false
	if DirAccess.rename_absolute(temp_abs, save_abs) != OK: return false
	save_data = data
	return true

func _load_progress() -> void:
	if not FileAccess.file_exists(SAVE_PATH): return
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if not file:
		save_blocked = true
		return
	var data = JSON.parse_string(file.get_as_text())
	if not data is Dictionary or not data.get("equipment", {}) is Dictionary or int(data.get("save_version", 0)) > 1 or not EquipmentModel.valid_save(data.get("equipment", {})):
		save_blocked = true
		show_notice("存档无法读取，已暂停写入；请保留原文件。", 60.0)
		return
	save_data = data
	equipment.restore(data.get("equipment", {}))

func _setup_leaderboard() -> void:
	leaderboard_url = OS.get_environment("SCAVENGER_LEADERBOARD_URL").strip_edges().trim_suffix("/")
	if leaderboard_url.is_empty() and OS.has_feature("web"):
		var origin = JavaScriptBridge.eval("window.location.origin", true)
		if origin is String and (origin.begins_with("https://") or origin.begins_with("http://")):
			leaderboard_url = origin
	leaderboard_input = LineEdit.new()
	leaderboard_input.position = Vector2(465, 136)
	leaderboard_input.size = Vector2(230, 38)
	leaderboard_input.max_length = 16
	leaderboard_input.placeholder_text = "输入昵称（最多16字）"
	leaderboard_input.add_theme_font_override("font", font)
	leaderboard_input.add_theme_font_size_override("font_size", 16)
	leaderboard_input.add_theme_color_override("font_color", Color("f3ead3"))
	leaderboard_input.add_theme_color_override("font_placeholder_color", Color("a8bcb1"))
	leaderboard_input.add_theme_color_override("caret_color", Color("f1ce8b"))
	var input_style := StyleBoxFlat.new()
	input_style.bg_color = Color("172b2b")
	input_style.border_color = Color("779888")
	input_style.set_border_width_all(1)
	input_style.content_margin_left = 10
	input_style.content_margin_right = 10
	var focused_style := input_style.duplicate()
	focused_style.border_color = Color("e4c27e")
	leaderboard_input.add_theme_stylebox_override("normal", input_style)
	leaderboard_input.add_theme_stylebox_override("focus", focused_style)
	leaderboard_input.hide()
	add_child(leaderboard_input)
	leaderboard_input.text_submitted.connect(func(value):
		_save_nickname(value)
		leaderboard_input.release_focus()
		_refresh_leaderboard())
	if not fusion_preview and not leaderboard_url.is_empty(): call_deferred("_send_pending_scores")

func _leaderboard_data() -> Dictionary:
	var data = save_data.get("leaderboard", {})
	return data if data is Dictionary else {}

func _queue_run() -> void:
	var data := _leaderboard_data().duplicate(true)
	var crypto := Crypto.new()
	if not data.get("player_id", "") is String or data.get("player_id", "").length() != 32:
		data.player_id = crypto.generate_random_bytes(16).hex_encode()
		data.secret = crypto.generate_random_bytes(32).hex_encode()
	if not data.get("secret", "") is String or data.get("secret", "").length() != 64:
		data.player_id = crypto.generate_random_bytes(16).hex_encode()
		data.secret = crypto.generate_random_bytes(32).hex_encode()
	var pending: Array = data.get("pending", []) if data.get("pending", []) is Array else []
	pending.append({"run_id": crypto.generate_random_bytes(16).hex_encode(), "duration_seconds": mini(int(elapsed), 86400), "kills": mini(run_kills, 1000000), "hero": HEROES[hero_index].name})
	data.pending = pending
	if not data.has("nickname"): data.nickname = "冒险者"
	save_data["leaderboard"] = data

func _save_nickname(value: String) -> void:
	var nickname := value.strip_edges()
	if nickname.is_empty(): nickname = "冒险者"
	var previous := _leaderboard_data().duplicate(true)
	var data := previous.duplicate(true)
	data.nickname = nickname.left(16)
	var queued = data.get("pending", [])
	var last = data.get("last_sent", {})
	if queued is Array and last is Dictionary and not last.is_empty() and not queued.any(func(run): return run.get("run_id", "") == last.get("run_id", "")):
		queued.append(last.duplicate(true))
		data.pending = queued
	save_data["leaderboard"] = data
	if not _save_progress():
		save_data["leaderboard"] = previous
		leaderboard_status = "昵称保存失败，请检查存档"
	else:
		leaderboard_status = "昵称已保存，正在同步已有成绩"
		_send_pending_scores()

func _open_leaderboard() -> void:
	shop_screen = "leaderboard"
	leaderboard_input.text = str(_leaderboard_data().get("nickname", "冒险者"))
	leaderboard_input.show()
	_refresh_leaderboard()
	_send_pending_scores()

func _refresh_leaderboard() -> void:
	if leaderboard_url.is_empty():
		leaderboard_status = "当前版本未连接排行榜服务"
		return
	leaderboard_status = "正在加载排行榜…"
	var request := HTTPRequest.new()
	request.timeout = 12.0
	add_child(request)
	request.request_completed.connect(func(result, code, _headers, body):
		var parsed = null
		if result == HTTPRequest.RESULT_SUCCESS and code == 200:
			var json := JSON.new()
			if json.parse(body.get_string_from_utf8()) == OK: parsed = json.data
		if result == HTTPRequest.RESULT_SUCCESS and code == 200 and parsed is Dictionary and parsed.get("entries", null) is Array:
			leaderboard_entries = parsed.entries
			leaderboard_status = "暂无成绩" if leaderboard_entries.is_empty() else ""
		else:
			leaderboard_status = "排行榜暂时不可用，请稍后刷新"
		request.queue_free()
		queue_redraw())
	var player_id: String = str(_leaderboard_data().get("player_id", ""))
	var url := leaderboard_url + "/api/leaderboard"
	if player_id.length() == 32: url += "?player_id=" + player_id.uri_encode()
	if request.request(url) != OK:
		leaderboard_status = "无法连接排行榜服务"
		request.queue_free()

func _send_pending_scores() -> void:
	if leaderboard_sending or leaderboard_url.is_empty() or fusion_preview: return
	var data := _leaderboard_data()
	var pending = data.get("pending", [])
	if not pending is Array or pending.is_empty(): return
	var score: Dictionary = pending[0].duplicate(true)
	score.player_id = data.get("player_id", "")
	score.secret = data.get("secret", "")
	score.nickname = data.get("nickname", "冒险者")
	var request := HTTPRequest.new()
	request.timeout = 12.0
	add_child(request)
	leaderboard_sending = true
	request.request_completed.connect(func(result, code, _headers, body):
		leaderboard_sending = false
		var parsed = null
		if result == HTTPRequest.RESULT_SUCCESS and code == 200:
			var json := JSON.new()
			if json.parse(body.get_string_from_utf8()) == OK: parsed = json.data
		if result == HTTPRequest.RESULT_SUCCESS and code == 200 and parsed is Dictionary and parsed.get("ok", false):
			var current := _leaderboard_data().duplicate(true)
			var queued: Array = current.get("pending", [])
			if not queued.is_empty() and queued[0].get("run_id", "") == score.run_id:
				var before := current.duplicate(true)
				current.last_sent = queued[0].duplicate(true)
				queued.pop_front()
				if current.get("nickname", "冒险者") != score.nickname:
					queued.push_front(current.last_sent.duplicate(true))
				current.pending = queued
				save_data["leaderboard"] = current
				if not _save_progress(): save_data["leaderboard"] = before
				else: call_deferred("_send_pending_scores")
			if shop_screen == "leaderboard": _refresh_leaderboard()
		else:
			leaderboard_status = "成绩暂未上传，打开排行榜时会重试"
		request.queue_free()
		queue_redraw())
	var error := request.request(leaderboard_url + "/api/leaderboard", ["Content-Type: application/json"], HTTPClient.METHOD_POST, JSON.stringify(score))
	if error != OK:
		leaderboard_sending = false
		leaderboard_status = "成绩暂未上传，打开排行榜时会重试"
		request.queue_free()

func label(pos: Vector2, message: String, size := 20, color := Color("e9e4d1")) -> void:
	draw_string(font, pos, message, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)
	draw_string(font, pos + Vector2(0.35, 0), message, HORIZONTAL_ALIGNMENT_LEFT, -1, size, color)

func label_centered(center_x: float, baseline_y: float, message: String, size := 20, color := Color("e9e4d1")) -> void:
	var width := font.get_string_size(message, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	label(Vector2(center_x - width * 0.5, baseline_y), message, size, color)

func label_wrapped(pos: Vector2, message: String, width: float, size: int, color: Color) -> void:
	var line := ""
	var baseline := pos
	for character in message:
		if character == "\n":
			if not line.is_empty(): label(baseline, line, size, color)
			baseline.y += size + 4
			line = ""
			continue
		var candidate: String = line + character
		if not line.is_empty() and font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
			label(baseline, line, size, color)
			baseline.y += size + 4
			line = character
		else:
			line = candidate
	if not line.is_empty(): label(baseline, line, size, color)

func draw_menu_background() -> void:
	draw_rect(Rect2(0, 0, 960, 640), Color("101a21"))
	for i in range(16):
		draw_rect(Rect2(0, i * 40, 960, 40), Color(0.12, 0.24, 0.22, 0.10 * (1.0 - float(i) / 16.0)))
	for i in range(26):
		var x := float((i * 157 + 37) % 960)
		var y := float((i * 89 + 31) % 640)
		draw_rect(Rect2(x, y, 2 if i % 3 else 3, 2), Color("d8c79222"))

func draw_panel(rect: Rect2, accent := false) -> void:
	draw_rect(Rect2(rect.position + Vector2(3, 4), rect.size), Color("080f1590"))
	draw_rect(rect, Color("1d3031"))
	draw_rect(rect, Color("506a60"), false, 1)
	draw_line(rect.position + Vector2(8, 7), rect.position + Vector2(rect.size.x - 8, 7), Color("b6c8a91b"), 1)
	if accent:
		draw_rect(Rect2(rect.position, Vector2(3, rect.size.y)), Color("d3ae6d"))
		draw_rect(Rect2(rect.position + Vector2(3, 0), Vector2(30, 2)), Color("d3ae6d"))

func draw_equipment_panel(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(3, 4), rect.size), Color("06101680"))
	draw_rect(rect, Color("0e242bdc"))
	draw_rect(rect, Color("9fa98b77"), false, 1)
	draw_line(rect.position + Vector2(14, 8), rect.position + Vector2(rect.size.x - 14, 8), Color("d8c08b50"), 1)

func draw_button_surface(rect: Rect2, kind := "secondary", enabled := true) -> void:
	var hovered := enabled and rect.has_point(get_global_mouse_position())
	var colors := {"primary": [Color("6e5237"), Color("e3bb77")], "secondary": [Color("253a39"), Color("8eaa98")], "danger": [Color("4b3031"), Color("d79884")]}
	var fill: Color = colors[kind][0]
	var edge: Color = colors[kind][1]
	if hovered: fill = fill.lightened(0.15)
	if not enabled:
		fill = Color("273432")
		edge = Color("53665c")
	var p := rect.position
	var w := rect.size.x
	var h := rect.size.y
	var corners := PackedVector2Array([p + Vector2(6, 0), p + Vector2(w - 6, 0), p + Vector2(w, 6), p + Vector2(w, h - 6), p + Vector2(w - 6, h), p + Vector2(6, h), p + Vector2(0, h - 6), p + Vector2(0, 6)])
	draw_colored_polygon(corners, fill)
	var outline := corners.duplicate()
	outline.append(corners[0])
	draw_polyline(outline, edge, 1.0)
	draw_line(p + Vector2(8, 4), p + Vector2(w - 8, 4), Color(edge, 0.28), 1)
	if hovered: draw_line(p + Vector2(8, h - 4), p + Vector2(w - 8, h - 4), edge, 2)

func action_button(rect: Rect2, text: String, kind := "secondary", size := 15, enabled := true) -> void:
	draw_button_surface(rect, kind, enabled)
	var color := Color("f9e5ba") if kind == "primary" else (Color("f2c6b5") if kind == "danger" else Color("dce9d8"))
	if not enabled: color = Color("91a398")
	var width := font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x
	var baseline := rect.position + Vector2((rect.size.x - width) * 0.5, (rect.size.y + size) * 0.5 - 2)
	label(baseline, text, size, color)

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 640), Color("171d24"))
	if state == "equipment":
		draw_equipment_screen()
	elif state == "shop":
		if shop_screen == "roster":
			draw_texture_rect(CAMP_BACKGROUND, Rect2(0, 0, 960, 640), false)
			draw_rect(Rect2(0, 0, 960, 640), Color("0919208a"))
			draw_camp_embers()
		else:
			draw_texture_rect(CAMP_BACKGROUND, Rect2(0, 0, 960, 640), false)
			draw_rect(Rect2(0, 0, 960, 640), Color("091920aa"))
		draw_shop()
		draw_rect(Rect2(0, 0, 960, 92), Color("101d23b8") if shop_screen == "roster" else Color("1a2930"))
		if shop_screen != "roster": draw_line(Vector2(0, 91), Vector2(960, 91), Color("6e897077"), 1)
		label(Vector2(32, 35), "荒野奇遇团", 25, Color("f5d88e"))
		if shop_screen != "leaderboard":
			if shop_screen == "roster":
				var nickname: String = str(_leaderboard_data().get("nickname", ""))
				action_button(Rect2(326, 24, 165, 43), "设置昵称" if nickname.is_empty() or nickname == "冒险者" else nickname.left(8) + "  ✎", "secondary", 14)
			action_button(Rect2(502, 24, 152, 43), "排行榜", "secondary", 16)
		if fullscreen_supported: action_button(Rect2(790, 24, 138, 43), "全屏", "secondary", 15)
	else:
		draw_dungeon()
		draw_game_hud()
		if state == "dungeon" and touch_enabled: draw_touch_controls()
		if state == "cards": draw_cards()
		if state == "paused": draw_pause_menu()
	if notice_time > 0:
		if state == "shop":
			draw_rect(Rect2(0, 600, 960, 40), Color("11171dcc"))
			label(Vector2(28, 627), notice, 18, Color("f5d88e"))
		elif state == "dungeon":
			var notice_width: float = minf(760.0, font.get_string_size(notice, HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x + 30.0)
			var notice_x := (960.0 - notice_width) * 0.5
			draw_rect(Rect2(notice_x, 77, notice_width, 27), Color("172528d9"))
			label(Vector2(notice_x + 15, 96), notice, 14, Color("f5d88e"))

func draw_touch_controls() -> void:
	if fullscreen_supported: action_button(Rect2(596, 14, 54, 50), "⛶", "secondary", 22)
	var button := touch_pause_rect()
	draw_rect(button, Color("13262ddb"))
	draw_rect(button, Color("a5bc9588"), false, 1)
	draw_rect(Rect2(button.position + Vector2(20, 14), Vector2(6, 22)), Color("f4e2bd"))
	draw_rect(Rect2(button.position + Vector2(32, 14), Vector2(6, 22)), Color("f4e2bd"))
	var center := touch_origin if touch_id >= 0 else Vector2(100, 525)
	var handle := center + touch_direction * 70.0
	draw_circle(center, 57, Color("152a2c66"))
	draw_arc(center, 57, 0, TAU, 48, Color("d5deb88a"), 2)
	draw_circle(handle, 22, Color("e7d6aa8c"))
	draw_arc(handle, 22, 0, TAU, 32, Color("fff0cfb0"), 1)

func draw_game_hud() -> void:
	# Three compact overlays retain the information needed during combat.
	draw_rect(Rect2(12, 12, 180, 50), Color("101f26db"))
	draw_rect(Rect2(12, 12, 180, 50), Color("8ba49372"), false, 1)
	draw_rect(Rect2(12, 12, 3, 50), Color("d6b878"))
	label(Vector2(24, 33), HEROES[hero_index].name, 16, Color("f5e7cb"))
	label(Vector2(98, 33), "试玩" if fusion_preview else "%d / %d" % [maxi(hp, 0), max_health()], 13, Color("c5d6c4"))
	draw_rect(Rect2(24, 44, 151, 10), Color("354743"))
	draw_rect(Rect2(24, 44, 151 * clampf(float(hp) / max_health(), 0.0, 1.0), 10), Color("e48f7d"))

	draw_rect(Rect2(416, 12, 128, 58), Color("101f26db"))
	draw_rect(Rect2(416, 12, 128, 58), Color("8ba49372"), false, 1)
	label_centered(480, 37, "%02d:%02d" % [int(elapsed) / 60, int(elapsed) % 60], 20, Color("f6e6c4"))
	var boss_text := "首领来袭" if boss_alive else ("试玩模式" if fusion_preview else "首领 %d 秒" % int(ceil(boss_timer)))
	label_centered(480, 58, boss_text, 12, Color("f1bc91") if boss_alive else Color("b8cbb9"))

	draw_rect(Rect2(746, 12, 202, 60), Color("101f26db"))
	draw_rect(Rect2(746, 12, 202, 60), Color("8ba49372"), false, 1)
	draw_circle(Vector2(762, 29), 6, Color("e6b852"))
	draw_circle(Vector2(762, 29), 3, Color("fff0a8"))
	label(Vector2(776, 35), "%d" % run_coins, 17, Color("f5d581"))
	label(Vector2(841, 33), "%d / %d" % [card_progress, card_goal], 12, Color("d6dfcc"))
	draw_rect(Rect2(761, 46, 168, 8), Color("354743"))
	draw_rect(Rect2(761, 46, 168 * clampf(float(card_progress) / maxf(1, card_goal), 0.0, 1.0), 8), Color("d7bd73"))
	label(Vector2(763, 67), "选卡进度", 10, Color("a8bdb0"))

func draw_camp_embers() -> void:
	for i in range(9):
		var phase := fposmod(camp_clock * (0.11 + float(i % 3) * 0.02) + float(i) / 9.0, 1.0)
		var fade := sin(phase * PI) * 0.65
		var x := 866.0 + float(i % 3) * 15.0 + sin(camp_clock * 1.3 + i * 2.0) * 6.0
		var y := 504.0 - phase * 78.0
		draw_rect(Rect2(x, y, 2, 2), Color(1.0, 0.67, 0.30, fade))

func hero_rect(slot: int) -> Rect2:
	return Rect2(28 + slot * 58, 535, 52, 64)

func page_prev_rect() -> Rect2:
	return Rect2(28, 501, 34, 28)

func page_next_rect() -> Rect2:
	return Rect2(475, 501, 34, 28)

func change_hero_page(direction: int) -> void:
	var page_count := ceili(float(HEROES.size()) / HEROES_PER_PAGE)
	hero_page = clampi(hero_page + direction, 0, page_count - 1)

func start_button_rect() -> Rect2:
	return Rect2(475, 453, 220, 54)

func equipment_entry_rect() -> Rect2:
	return Rect2(610, 545, 150, 50)

func lore_entry_rect() -> Rect2:
	return Rect2(775, 545, 150, 50)

func lore_prev_rect() -> Rect2:
	return Rect2(240, 518, 110, 40)

func lore_next_rect() -> Rect2:
	return Rect2(610, 518, 110, 40)

func back_button_rect() -> Rect2:
	return Rect2(55, 124, 125, 38)

func draw_shop() -> void:
	if shop_screen == "lore":
		draw_lore_screen()
		return
	if shop_screen == "leaderboard":
		draw_leaderboard_screen()
		return
	var mouse := get_global_mouse_position()
	var hero: Dictionary = HEROES[hero_index]
	# The scene is the background; the selected adventurer is the focal point.
	draw_circle(Vector2(235, 300), 145, Color("c6bf9120"))
	draw_arc(Vector2(235, 300), 145, 0, TAU, 64, Color("dfd6ac47"), 1)
	draw_arc(Vector2(235, 300), 159, 0, TAU, 64, Color("dfd6ac18"), 1)
	draw_texture_rect(HERO_ART[hero_index], Rect2(92, 104, 286, 429), false)
	label(Vector2(475, 220), hero.name, 38, Color("fff0cf"))
	label(Vector2(477, 249), hero.title, 16, Color("d0dec9"))
	draw_line(Vector2(475, 276), Vector2(756, 276), Color("c8d3ad66"), 1)
	draw_rect(Rect2(475, 292, 46, 46), Color("172f30d9"))
	draw_rect(Rect2(475, 292, 46, 46), Color("a9bd9c"), false, 1)
	draw_skill_picture(hero.skill, Rect2(477, 294, 42, 42))
	label(Vector2(536, 307), "初始技能", 12, Color("bbcdbc"))
	var initial: String = NAMES[hero.skill]
	if hero.has("extra"): initial += " + " + NAMES[hero.extra]
	label(Vector2(536, 329), initial, 18, Color("f6e7c7"))
	draw_line(Vector2(475, 355), Vector2(756, 355), Color("c8d3ad66"), 1)
	draw_rect(Rect2(468, 363, 345, 61), Color("0b1b24b8"))
	label_wrapped(Vector2(477, 381), hero.story, 320, 14, Color("e5e8d6"))
	action_button(start_button_rect(), "开始冒险  ›", "primary", 20)
	draw_rect(Rect2(16, 524, 930, 85), Color("0e2225c9"))
	for slot in range(HEROES_PER_PAGE):
		var i: int = hero_page * HEROES_PER_PAGE + slot
		if i >= HEROES.size(): break
		var rect := hero_rect(slot)
		var chosen := i == hero_index
		var hovered := rect.has_point(mouse)
		draw_rect(rect, Color("3b5b4cd9") if chosen else (Color("36534bd9") if hovered else Color("213a39e8")))
		draw_rect(rect, Color("f2d28c") if chosen else (Color("c2d3b4") if hovered else Color("6e9182")), false, 2 if chosen else 1)
		var portrait := Rect2(rect.position + Vector2(7, 2), Vector2(38, 57))
		draw_texture_rect(HERO_ART[i], portrait, false)
		if chosen: draw_rect(Rect2(rect.position, Vector2(rect.size.x, 2)), Color("f4d38f"))
	var page_count := ceili(float(HEROES.size()) / HEROES_PER_PAGE)
	if page_count > 1:
		action_button(page_prev_rect(), "‹", "secondary", 17, hero_page > 0)
		action_button(page_next_rect(), "›", "secondary", 17, hero_page + 1 < page_count)
		label_centered(268, 521, "%d / %d" % [hero_page + 1, page_count], 13, Color("e7e3c9"))
	action_button(equipment_entry_rect(), "装备仓库", "secondary", 16)
	action_button(lore_entry_rect(), "冒险手记", "secondary", 14)

func lore_lines(message: String, width: float, size: int) -> Array[String]:
	var lines: Array[String] = []
	var line := ""
	for character in message:
		var candidate: String = line + character
		if not line.is_empty() and font.get_string_size(candidate, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x > width:
			lines.append(line)
			line = character
		else:
			line = candidate
	if not line.is_empty(): lines.append(line)
	return lines

func draw_lore_screen() -> void:
	draw_equipment_panel(Rect2(26, 105, 908, 475))
	action_button(back_button_rect(), "‹  返回")
	label(Vector2(210, 150), "冒险手记", 23, Color("f5d88e"))
	draw_line(Vector2(58, 170), Vector2(902, 170), Color("8da68a55"), 1)
	var paragraphs: Array = WORLD_LORE.slice(0, 2) if lore_page == 0 else WORLD_LORE.slice(2, 4)
	if lore_page < 2:
		label(Vector2(70, 210), "灯塔与长夜" if lore_page == 0 else "篝火与冒险团", 24, Color("fff0cf"))
	else:
		var hero: Dictionary = HEROES[lore_page - 2]
		label(Vector2(70, 210), hero.name, 24, Color("fff0cf"))
		label(Vector2(145, 210), hero.title, 15, Color("b8caba"))
		paragraphs = [HERO_BIOGRAPHIES[lore_page - 2] if lore_page - 2 < HERO_BIOGRAPHIES.size() else hero.story.replace("\n", "")]
	var y := 246.0
	for paragraph in paragraphs:
		for line in lore_lines(paragraph, 510, 15):
			label(Vector2(70, y), line, 15, Color("e5e8d6"))
			y += 23.0
		y += 12.0
	draw_rect(Rect2(640, 190, 245, 302), Color("102426a8"))
	draw_rect(Rect2(640, 190, 245, 302), Color("a5bc9555"), false, 1)
	if lore_page >= 2:
		draw_texture_rect(HERO_ART[lore_page - 2], Rect2(663, 192, 200, 300), false)
	else:
		# A small lighthouse silhouette anchors the world chapter.
		draw_circle(Vector2(762, 303), 73, Color("eabf6830"))
		draw_circle(Vector2(762, 303), 46, Color("f2c97732"))
		draw_colored_polygon(PackedVector2Array([Vector2(724, 432), Vector2(740, 296), Vector2(784, 296), Vector2(800, 432)]), Color("9aa896"))
		draw_rect(Rect2(746, 314, 32, 38), Color("263f40"))
		draw_rect(Rect2(752, 320, 20, 26), Color("f1ca79"))
		draw_rect(Rect2(734, 285, 56, 12), Color("425d58"))
		draw_colored_polygon(PackedVector2Array([Vector2(732, 285), Vector2(762, 260), Vector2(792, 285)]), Color("536b5f"))
		draw_rect(Rect2(714, 432, 96, 8), Color("536b5f"))
	draw_line(Vector2(58, 503), Vector2(902, 503), Color("8da68a55"), 1)
	action_button(lore_prev_rect(), "‹  上一页", "secondary", 14, lore_page > 0)
	label_centered(480, 544, "%d / %d" % [lore_page + 1, HEROES.size() + 2], 15, Color("e5e8d6"))
	action_button(lore_next_rect(), "下一页  ›", "secondary", 14, lore_page < HEROES.size() + 1)

func draw_leaderboard_screen() -> void:
	draw_equipment_panel(Rect2(26, 105, 908, 475))
	action_button(back_button_rect(), "‹  返回")
	label(Vector2(210, 154), "生存排行榜", 24, Color("f5d88e"))
	label(Vector2(380, 161), "昵称", 14, Color("bacdb9"))
	action_button(Rect2(710, 136, 140, 38), "保存并刷新", "primary", 15)
	label(Vector2(64, 200), leaderboard_status, 14, Color("afc5b2"))
	draw_rect(Rect2(54, 219, 850, 31), Color("2d453f"))
	label(Vector2(70, 240), "排名", 14, Color("d9c899"))
	label(Vector2(150, 240), "冒险者", 14, Color("d9c899"))
	label(Vector2(455, 240), "生存时间", 14, Color("d9c899"))
	label(Vector2(620, 240), "击败", 14, Color("d9c899"))
	label(Vector2(740, 240), "角色", 14, Color("d9c899"))
	for i in range(mini(8, leaderboard_entries.size())):
		var entry = leaderboard_entries[i]
		if not entry is Dictionary: continue
		var y := 277.0 + i * 35.0
		draw_rect(Rect2(54, y - 23, 850, 32), Color("d3b86733") if entry.get("is_self", false) else (Color("ffffff09") if i % 2 == 0 else Color("ffffff03")))
		var seconds := maxi(0, int(entry.get("duration_seconds", 0)))
		label(Vector2(74, y), "%02d" % (i + 1), 16, Color("f5d88e") if i < 3 else Color("b5c9b7"))
		label(Vector2(150, y), str(entry.get("nickname", "冒险者")).left(16), 16, Color("f1ead6"))
		if entry.get("is_self", false): label(Vector2(370, y), "我", 13, Color("f5d88e"))
		label(Vector2(455, y), "%02d:%02d" % [int(seconds / 60), seconds % 60], 16, Color("f1ead6"))
		label(Vector2(620, y), str(int(entry.get("kills", 0))), 16, Color("c1d2c1"))
		label(Vector2(740, y), str(entry.get("hero", "")), 16, Color("c1d2c1"))
# Tiny hand-drawn pixel sprites; one character is one colored pixel.
func pixel_sprite(center: Vector2, rows: Array, palette: Dictionary, scale: int, flip := false) -> void:
	var width: int = rows[0].length()
	var origin := center - Vector2(width * scale / 2.0, rows.size() * scale / 2.0)
	for y in range(rows.size()):
		var row: String = rows[y]
		for x in range(row.length()):
			var symbol := row.substr(x, 1)
			if palette.has(symbol):
				var px: int = width - x - 1 if flip else x
				draw_rect(Rect2(origin + Vector2(px * scale, y * scale), Vector2(scale, scale)), palette[symbol])

func direction_row(direction: Vector2) -> int:
	if absf(direction.x) >= absf(direction.y): return 2
	return 1 if direction.y < 0 else 0

func draw_player() -> void:
	draw_hero(player, hero_index, moving)

func draw_hero(pos: Vector2, index: int, walk: bool, _scale := 3) -> void:
	var sheet: Texture2D = hero_walk_sheets[index] if index < hero_walk_sheets.size() else null
	if sheet == null or state == "shop":
		var sprite_size := Vector2(52, 78) if state == "shop" else Vector2(34, 51)
		draw_rect(Rect2(pos + Vector2(-12, sprite_size.y * 0.4), Vector2(24, 4)), Color("101b2188"))
		draw_texture_rect(HERO_ART[index], Rect2(pos - sprite_size * 0.5, sprite_size), false)
		return
	var row := direction_row(facing)
	var frame := int(walk_clock * 7.0) % 4 if walk else 1
	var cell_size := Vector2(sheet.get_width() / 4.0, sheet.get_height() / 3.0)
	var source := Rect2(Vector2(frame * cell_size.x, row * cell_size.y), cell_size)
	var sprite_size := Vector2(64, 64)
	draw_rect(Rect2(pos + Vector2(-11, 22), Vector2(22, 4)), Color("101b2188"))
	if row == 2 and facing.x < 0:
		draw_set_transform(VIEW_CENTER - player + pos, 0.0, Vector2(-1, 1))
		draw_texture_rect_region(sheet, Rect2(-sprite_size * 0.5, sprite_size), source)
		draw_set_transform(VIEW_CENTER - player)
	else:
		draw_texture_rect_region(sheet, Rect2(pos - sprite_size * 0.5, sprite_size), source)

func draw_monster(enemy: Dictionary) -> void:
	var pos: Vector2 = enemy.pos
	var kind: String = enemy.kind
	draw_rect(Rect2(pos + Vector2(-enemy.radius, enemy.radius * 0.7), Vector2(enemy.radius * 2, 5)), Color("101b21aa"))
	if kind == "normal":
		var rows := ["...gggg...", "..gGGGGg..", ".gGGGGGGg.", "gGGwGGwGGg", "gGGkGGkGGg", "gGGGGGGGGg", ".gGGmmGGg.", "..gggggg.."]
		pixel_sprite(pos, rows, {"g": Color("27534b"), "G": Color("6eae7e"), "w": Color("e6f3c5"), "k": Color("263a36"), "m": Color("397a5e")}, 3)
	elif kind == "bat":
		var rows := ["b........b", "bb..bb..bb", "bBBbBBbBBb", ".bBwwwwBb.", "..bRbbRb..", "...bBBb...", "....bb...."]
		pixel_sprite(pos, rows, {"b": Color("44364f"), "B": Color("9776a1"), "w": Color("eee5d4"), "R": Color("d47675")}, 3)
	elif kind == "wisp":
		var rows := ["....bb....", "...bCCb...", "..bCCCCb..", ".bCwCCwCb.", "bCCkCCkCCb", ".bCCCCCCb.", "..bCbbCb..", ".bb....bb."]
		pixel_sprite(pos, rows, {"b": Color("294e73"), "C": Color("73cce3"), "w": Color("f4f6d4"), "k": Color("253a55")}, 3)
	elif kind == "splitter":
		var rows := ["...vvvv...", "..vVVVVv..", ".vVVwwVVv.", "vVVVkkVVVv", "vVVVVVVVVv", "vVVvVVvVVv", ".vVVVVVVv.", "..vvvvvv.."]
		pixel_sprite(pos, rows, {"v": Color("523564"), "V": Color("c383b7"), "w": Color("fff0cb"), "k": Color("34283f")}, 3)
	elif kind == "caster":
		var rows := ["....hh....", "...hHHh...", "..hHHHHh..", ".hhhhhhhh.", "..sseeSs..", "..sssssS..", ".mmMMMMmm.", ".mMMMMMMm.", "..mMMMMm..", "...mmmm..."]
		pixel_sprite(pos, rows, {"h": Color("454158"), "H": Color("8b75a4"), "s": Color("d9c8a8"), "S": Color("b49d8f"), "e": Color("35303a"), "m": Color("4b455f"), "M": Color("756a91")}, 3)
	elif kind == "charger":
		var rows := ["h........h", "hh..hh..hh", ".hRRRRRRh.", "hRRwwwwRRh", "hRRkkkRRRh", ".hRRRRRRh.", "..hRRRRh..", ".hh....hh."]
		pixel_sprite(pos, rows, {"h": Color("593b35"), "R": Color("ca8463"), "w": Color("f9e4bc"), "k": Color("352d2c")}, 3)
	elif kind == "brute":
		var rows := ["..ssssss..", ".sSSSSSSs.", "sSSSSSSSSs", "sSSwwwwSSs", "sSSkkSSSSs", "sSSSSSSSSs", ".sSSSSSSs.", "..ss..ss.."]
		pixel_sprite(pos, rows, {"s": Color("474c4b"), "S": Color("92988a"), "w": Color("e8dcbf"), "k": Color("393c39")}, 4)
	elif kind == "spitter":
		var rows := ["..gggggg..", ".gGGGGGGg.", "gGGwwwwGGg", "gGGkkkkGGg", "gGGGGGGGGg", ".gGmmmmGg.", "..gggggg..", ".gg....gg."]
		pixel_sprite(pos, rows, {"g": Color("355a47"), "G": Color("90a963"), "w": Color("f1eacb"), "k": Color("493a39"), "m": Color("b56d69")}, 3)
	elif kind == "bomber":
		var rows := ["...rrrr...", "..rRRRRr..", ".rRRRRRRr.", "rRRwRRwRRr", "rRRkRRkRRr", "rRRYYYYRRr", ".rRRRRRRr.", "..rrrrrr.."]
		pixel_sprite(pos, rows, {"r": Color("6b3735"), "R": Color("d86d55"), "w": Color("fff0d3"), "k": Color("392b2b"), "Y": Color("ffd079")}, 3)
		if enemy.get("armed", false):
			var r: float = 48.0 * (1.0 - clampf(enemy.attack_timer, 0.0, 1.0))
			draw_circle(pos, 48.0, Color("e62c3b45"))
			draw_arc(pos, 48.0, 0, TAU, 24, Color("ff5577dd"), 2)
			draw_arc(pos, maxf(1.0, r), 0, TAU, 24, Color("ff9b9bee"), 3)
	elif kind == "summoner":
		var rows := ["....pp....", "...pPPp...", "..pPPPPp..", ".pppppppp.", "..wwkkww..", "..ssssss..", ".ppPPPPpp.", ".pPPggPPp.", "..pPPPPp..", "...pppp..."]
		pixel_sprite(pos, rows, {"p": Color("41365f"), "P": Color("9077ae"), "s": Color("c8ae9d"), "w": Color("faf1d6"), "k": Color("302b39"), "g": Color("85d29b")}, 3)
	elif kind == "armored":
		var rows := ["...bbbb...", "..bBBBBb..", ".bBSSSSBb.", "bBSSwwSSBb", "bBSSkkSSBb", ".bBSSSSBb.", "..bBBBBb..", ".bb....bb."]
		pixel_sprite(pos, rows, {"b": Color("374b50"), "B": Color("6a8582"), "S": Color("a2b6a1"), "w": Color("f0e9be"), "k": Color("293b35")}, 3)
		var heading: Vector2 = enemy.get("heading", Vector2.LEFT)
		var front := pos + heading * 16.0
		draw_line(front - heading.orthogonal() * 11.0, front + heading.orthogonal() * 11.0, Color("d8e4c0"), 3)
	elif kind == "grove":
		var rows := ["...gg..gg...", "..gGGggGGg..", ".gGGGGGGGGg.", "..bbbbbbbb..", ".bBBwwwwBBb.", "bBBBkBBkBBBb", "bBBBBBBBBBBb", ".bBBGGGGBBb.", "..bBBBBBBb..", ".bb......bb."]
		var challenge: bool = enemy.get("challenge", false)
		pixel_sprite(pos, rows, {"g": Color("563356") if challenge else Color("31523d"), "G": Color("bd7397") if challenge else Color("719957"), "b": Color("503c32"), "B": Color("9b7650"), "w": Color("fff0c0"), "k": Color("382f29")}, 6)
		if challenge: draw_arc(pos, 45, 0, TAU, 32, Color("f1a7c1aa"), 3)
		draw_rect(Rect2(pos + Vector2(-32, -enemy.radius - 22), Vector2(64, 6)), Color("35262e"))
		draw_rect(Rect2(pos + Vector2(-32, -enemy.radius - 22), Vector2(64.0 * enemy.hp / enemy.max_hp, 6)), Color("a8d183"))
	else:
		var rows := ["h........h", "hh......hh", ".hHHHHHHh.", "hHHHHHHHHh", "hHwwHHwwHh", "hHkkHHkkHh", "hHHHHHHHHh", ".hHMMMMHh.", "..hHHHHh..", ".hh....hh."]
		var boss := kind == "boss"
		var palette := {"h": Color("472d3f"), "H": Color("995c82") if boss else Color("b7794f"), "w": Color("ffe3aa"), "k": Color("322530"), "M": Color("543343")}
		pixel_sprite(pos, rows, palette, 6 if boss else 5)
		draw_rect(Rect2(pos + Vector2(-30, -enemy.radius - 20), Vector2(60, 6)), Color("35262e"))
		draw_rect(Rect2(pos + Vector2(-30, -enemy.radius - 20), Vector2(60.0 * enemy.hp / enemy.max_hp, 6)), Color("f2a298"))
	if enemy.get("slow_time", 0.0) > 0:
		draw_arc(pos, enemy.radius + 4.0, 0, TAU, 20, Color("a7ecf4aa"), 2)
	if enemy.get("charge", 0.0) > 0 and kind != "bomber":
		draw_arc(pos, enemy.radius + 8, 0, TAU, 24, Color("ffd28bcc"), 3)

func draw_whip() -> void:
	var radius: float = 185.0 if fusions.has("briar_lash") else 100 + levels.whip * 12
	var progress: float = clampf(1.0 - whip_flash / 0.15, 0.0, 1.0)
	var sweep: float = attack_direction.angle() - 1.15 + progress * 2.3
	var fade: float = minf(1.0, whip_flash / 0.055)
	# A curved, tapered lash follows the sweep rather than a solid radial bar.
	var lash := PackedVector2Array()
	for i in range(13):
		var t: float = float(i) / 12.0
		var angle: float = sweep - (1.0 - t) * 0.42 * sin(progress * PI)
		lash.append(player + Vector2.from_angle(angle) * (20.0 + t * radius * 0.8))
	draw_polyline(lash, Color(0.14, 0.29, 0.14, fade) if fusions.has("briar_lash") else Color(0.30, 0.19, 0.16, fade), 5.0, true)
	draw_polyline(lash, Color(0.66, 0.89, 0.35, fade) if fusions.has("briar_lash") else Color(0.86, 0.58, 0.32, fade), 3.0, true)
	if fusions.has("briar_lash"):
		for i in range(2, 12, 2):
			var dir := (lash[i] - player).normalized()
			draw_line(lash[i], lash[i] + dir.orthogonal() * (8.0 if i % 4 == 0 else -8.0), Color(0.75, 0.96, 0.47, fade), 2.0)
	var tip: Vector2 = lash[-1]
	draw_circle(tip, 2.5, Color(1.0, 0.88, 0.61, fade))
	if fx_full:
		draw_arc(player, radius * 0.84, sweep - 0.4, sweep, 12, Color(1.0, 0.83, 0.52, fade * 0.38), 3.0)

func draw_terrain(obstacle: Dictionary) -> void:
	var pos: Vector2 = obstacle.pos
	if obstacle.kind in ["tree", "rock"]:
		var width := 25.0 if obstacle.kind == "tree" else 38.0
		var shadow := PackedVector2Array()
		for i in range(16):
			var angle := TAU * i / 16.0
			shadow.append(pos + Vector2(cos(angle) * width, 13 + sin(angle) * 8.0))
		draw_colored_polygon(shadow, Color("152b2290"))
	match obstacle.kind:
		"tree":
			var sprite_size := FOREST_OBSTACLES.get_width() / 2.0
			draw_texture_rect_region(FOREST_OBSTACLES, Rect2(pos + Vector2(-44, -57), Vector2(88, 88)), Rect2(0, 0, sprite_size, FOREST_OBSTACLES.get_height()))
		"rock":
			var sprite_size := FOREST_OBSTACLES.get_width() / 2.0
			draw_texture_rect_region(FOREST_OBSTACLES, Rect2(pos + Vector2(-54, -50), Vector2(108, 90)), Rect2(sprite_size, 0, sprite_size, FOREST_OBSTACLES.get_height()))
		"lake":
			var shoreline := PackedVector2Array([Vector2(-55, -12), Vector2(-40, -34), Vector2(-15, -42), Vector2(3, -35), Vector2(22, -42), Vector2(49, -25), Vector2(57, 2), Vector2(42, 25), Vector2(13, 32), Vector2(-5, 40), Vector2(-34, 31), Vector2(-53, 12)])
			var water := PackedVector2Array()
			for point in shoreline: water.append(pos + point * 0.88)
			for i in range(shoreline.size()): shoreline[i] += pos
			draw_colored_polygon(shoreline, Color("9ca77a"))
			draw_colored_polygon(water, Color("397e8c"))
			draw_rect(Rect2(pos + Vector2(-24, -12), Vector2(28, 4)), Color("87b7b2"))
			draw_rect(Rect2(pos + Vector2(3, 8), Vector2(23, 4)), Color("87b7b2"))

func draw_flying_knife(point: Vector2) -> void:
	var direction: Vector2 = (point - player).normalized().rotated(PI / 2)
	var side := direction.orthogonal()
	# The blade points along its orbit; a contrasting guard and handle make it readable.
	var tip := point + direction * 16
	var blade := PackedVector2Array([tip, point + direction * 2 + side * 5, point - direction * 5 + side * 4, point - direction * 5 - side * 4, point + direction * 2 - side * 5])
	draw_line(point - direction * 21, point + direction * 2, Color("b4edf144"), 8)
	draw_rect(Rect2(point - direction * 18 - Vector2(2, 2), Vector2(4, 4)), Color("e6f7ed88"))
	draw_colored_polygon(blade, Color("cadfdf"))
	draw_line(point - direction * 3, tip, Color("f4fff2"), 2)
	draw_line(point - direction * 5 + side * 6, point - direction * 5 - side * 6, Color("e2b765"), 3)
	draw_line(point - direction * 6, point - direction * 14, Color("644c43"), 4)

func draw_lightning(target: Vector2) -> void:
	var direction := target - player
	if direction.length_squared() < 1.0: return
	var side := direction.normalized().orthogonal()
	var fade: float = clampf(lightning_flash / 0.32, 0.0, 1.0)
	var phase: int = int((0.32 - lightning_flash) * 20.0)
	var points := PackedVector2Array([player])
	for i in range(1, 8):
		var t: float = i / 8.0
		var jag: float = sin(float(i * 13 + phase * 7)) * 8.0 * sin(t * PI)
		points.append(player + direction * t + side * jag)
	points.append(target)
	if fx_full: draw_polyline(points, Color(0.35, 0.66, 0.91, 0.25 * fade), 6.0, true)
	draw_polyline(points, Color(0.78, 0.94, 1.0, 0.9 * fade), 1.6, true)
	for index in [3, 5]:
		var branch := PackedVector2Array([points[index], points[index] + direction * 0.10 + side * (13.0 if index == 3 else -12.0), points[index] + direction * 0.17 + side * (17.0 if index == 3 else -18.0)])
		draw_polyline(branch, Color(0.67, 0.87, 1.0, 0.65 * fade), 1.0, true)
	draw_arc(target, 5.0 + (1.0 - fade) * 8.0, 0, TAU, 12, Color(0.75, 0.92, 1.0, fade * 0.7), 1.5)

func draw_frost() -> void:
	var radius: float = 100 + levels.frost * 18
	draw_circle(player, radius, Color("75cfe219"))
	draw_arc(player, radius, 0, TAU, 48, Color("b8ebef55"), 2)
	# Deterministic drifting flakes stay inside the actual slow zone.
	for i in range(24 if fx_full else 8):
		var x: float = (float(posmod(i * 53, 191)) / 190.0 * 2.0 - 1.0) * radius * 0.9
		var span: float = sqrt(maxf(0.0, radius * radius - x * x)) * 0.9
		var y: float = fposmod(elapsed * (24.0 + (i % 4) * 5.0) + i * 31.0, span * 2.0) - span
		var p := player + Vector2(x + sin(elapsed * 1.5 + i) * 3, y)
		var size := 2.0 if i % 3 else 3.0
		draw_rect(Rect2(p, Vector2(size, size)), Color("d7f6f2aa"))
	for i in range(8):
		var angle: float = TAU * i / 8.0 + elapsed * 0.15
		var p := player + Vector2.from_angle(angle) * (radius - 8)
		var flake := PackedVector2Array([p + Vector2(0, -5), p + Vector2(2, -2), p + Vector2(5, 0), p + Vector2(2, 2), p + Vector2(0, 5), p + Vector2(-2, 2), p + Vector2(-5, 0), p + Vector2(-2, -2)])
		draw_colored_polygon(flake, Color("d9f9f5aa"))

func draw_shield() -> void:
	var radius: float = 65 + levels.shield * 6
	var ready := shield_recharge <= 0
	var a: float = 0.7 if ready else 0.25
	# Distinct plates indicate a protective barrier and rotate slowly with it.
	for i in range(6):
		var angle: float = elapsed * 0.22 + TAU * i / 6.0
		var p := player + Vector2.from_angle(angle) * radius
		var tangent := Vector2.from_angle(angle).orthogonal()
		var normal := Vector2.from_angle(angle)
		var plate := PackedVector2Array([p - tangent * 11.0 - normal * 2.0, p - tangent * 8.0 + normal * 3.0, p + tangent * 8.0 + normal * 3.0, p + tangent * 11.0 - normal * 2.0])
		draw_colored_polygon(plate, Color(0.45, 0.78, 0.89, a * 0.45))
		draw_line(plate[1], plate[2], Color(0.74, 0.95, 1.0, a), 1.5)
	if shield_flash > 0:
		var progress: float = 1.0 - shield_flash / 0.25
		draw_arc(player, radius * (0.75 + progress * 0.5), 0, TAU, 40, Color(0.72, 0.96, 1.0, (1.0 - progress) * 0.7), 2.5)

func draw_support_effects() -> void:
	if levels.magnet > 0:
		var a: float = elapsed * 1.1
		var p := player + Vector2.from_angle(a) * 29
		draw_arc(player, 29, a - 0.8, a, 10, Color("eacb8177"), 1.5)
		draw_circle(p, 3.0, Color("e9b752"))
		draw_circle(p + Vector2(-1, -1), 1.0, Color("fff0b4"))
	if levels.regen > 0 and hp < max_health():
		var p := player + Vector2(19, -12 + sin(elapsed * 2.0) * 2)
		draw_rect(Rect2(p + Vector2(-1, -4), Vector2(2, 8)), Color("ade4b799"))
		draw_rect(Rect2(p + Vector2(-4, -1), Vector2(8, 2)), Color("ade4b799"))
	if pickup_flash > 0:
		var radius: float = 22 + (0.3 - pickup_flash) * 95
		draw_arc(player, radius, 0, TAU, 24, Color("ffe391aa"), 2)
	if gear_pickup_flash > 0:
		var fade: float = gear_pickup_flash / 0.35
		draw_arc(player, 18.0 + (1.0 - fade) * 12.0, 0, TAU, 20, Color(0.65, 0.88, 1.0, fade * 0.75), 2.0)
		for i in range(4):
			var sparkle := player + Vector2.from_angle(TAU * i / 4.0 + 0.4) * (18.0 + (1.0 - fade) * 8.0)
			draw_line(sparkle - Vector2(2, 0), sparkle + Vector2(2, 0), Color(0.8, 0.95, 1.0, fade), 1.0)
	if regen_flash > 0:
		var progress: float = 1.0 - regen_flash / 1.1
		var fade: float = clampf(regen_flash / 0.45, 0.0, 1.0)
		draw_circle(player, 22 + progress * 8, Color(0.35, 0.9, 0.55, 0.15 * fade))
		draw_arc(player, 18 + progress * 22, 0, TAU, 32, Color(0.65, 1.0, 0.72, 0.6 * fade), 2)
		for i in range(6):
			var offset := Vector2(sin(i * 2.4 + progress * 2) * (15 + i * 2), 9 - progress * 40 - (i % 3) * 7)
			var p := player + offset
			draw_rect(Rect2(p + Vector2(-1, -4), Vector2(3, 9)), Color(0.7, 1.0, 0.76, 0.8 * fade))
			draw_rect(Rect2(p + Vector2(-4, -1), Vector2(9, 3)), Color(0.7, 1.0, 0.76, 0.8 * fade))
		label(player + Vector2(12, -30 - progress * 18), "+1", 16, Color(0.69, 1.0, 0.73, fade))
	if level_flash > 0:
		var progress: float = 1.0 - level_flash / 0.75
		var fade: float = clampf(level_flash / 0.3, 0.0, 1.0)
		draw_circle(player, 23, Color(1.0, 0.89, 0.57, 0.14 * fade))
		draw_arc(player, 18 + progress * 32, 0, TAU, 32, Color(1.0, 0.89, 0.57, 0.65 * fade), 2)
		for i in range(5):
			var p := player + Vector2.from_angle(TAU * i / 5.0 + progress) * (20 + progress * 20)
			draw_rect(Rect2(p - Vector2(2, 2), Vector2(4, 4)), Color(1.0, 0.94, 0.72, fade))
	if hurt_flash > 0:
		var fade: float = hurt_flash / 0.25
		draw_circle(player, 20, Color(1.0, 0.32, 0.25, 0.18 * fade))
		draw_arc(player, 25, 0, TAU, 24, Color(1.0, 0.55, 0.45, 0.65 * fade), 2)

func draw_meteor(meteor: Dictionary) -> void:
	var target: Vector2 = meteor.pos
	var remaining: float = clampf(meteor.delay / 0.75, 0.0, 1.0)
	var center: Vector2 = target + Vector2(-110, -200) * remaining * remaining
	# A quiet ground marker gives way to the falling, pixel-shaped rock.
	var marker_radius: float = 18.0 if meteor.get("fusion", false) else meteor.radius
	draw_circle(target, marker_radius, Color("8edfff20") if meteor.get("ice", false) else Color("ee9b5720"))
	var marker_color := Color(0.60, 0.91, 1.0, 0.35 + 0.35 * (1.0 - remaining)) if meteor.get("ice", false) else Color(0.96, 0.7, 0.36, 0.35 + 0.35 * (1.0 - remaining))
	draw_arc(target, marker_radius, 0, TAU, 32, marker_color, 2)
	var flight: Vector2 = Vector2(110, 200).normalized()
	if meteor.get("ice", false):
		draw_line(center - flight * 65, center, Color("8ce4ff88"), 12.0)
		draw_line(center - flight * 50, center, Color("e1ffffbb"), 4.0)
		var crystal := PackedVector2Array([center + flight * 22, center + flight.orthogonal() * 14, center - flight * 22, center - flight.orthogonal() * 14])
		draw_colored_polygon(crystal, Color("6ec5e6"))
		draw_colored_polygon(PackedVector2Array([crystal[0], center, crystal[3]]), Color("d6faff"))
		draw_line(crystal[0], crystal[2], Color("ffffff"), 2.0)
		return
	draw_flame(center, flight, 23.0, elapsed, 0.85)
	for i in range(3):
		var ember := center - flight * (28.0 + i * 12.0) + flight.orthogonal() * sin(elapsed * 7.0 + i * 4.0) * 7.0
		draw_rect(Rect2(ember, Vector2(3, 3)), Color("ffd17cbb"))
	pixel_sprite(center, ["..rrrr..", ".rRRRRr.", "rRRFRRRr", "rRFFRRRr", "rRRRRRRr", ".rRRRRr.", "..rrrr.."], {"r": Color("613e35"), "R": Color("a26a48"), "F": Color("ffd07c")}, 4)

func draw_explosion(blast: Dictionary) -> void:
	var progress: float = clampf(1.0 - blast.life / 0.4, 0.0, 1.0)
	var fade: float = 1.0 - progress
	var radius: float = blast.radius * (0.25 + progress * 0.75)
	if blast.get("enemy", false):
		draw_circle(blast.pos, radius, Color(0.95, 0.16, 0.25, fade * 0.25))
		draw_arc(blast.pos, radius, 0, TAU, 32, Color(1.0, 0.35, 0.39, fade), 4.0)
		return
	if blast.get("ice", false):
		draw_circle(blast.pos, radius, Color(0.35, 0.77, 0.95, fade * 0.18))
		draw_arc(blast.pos, radius, 0, TAU, 32, Color(0.7, 0.97, 1.0, fade), 3.0)
		for i in range(8):
			var dir := Vector2.from_angle(TAU * i / 8.0)
			var tip: Vector2 = blast.pos + dir * radius
			var side := dir.orthogonal()
			draw_colored_polygon(PackedVector2Array([tip + dir * 13, tip + side * 4, tip - dir * 8, tip - side * 4]), Color(0.74, 0.96, 1.0, fade))
		return
	# Irregular flame tongues move out from the impact and then collapse.
	for i in range(9):
		var angle: float = TAU * i / 9.0 + 0.13
		var dir := Vector2.from_angle(angle)
		var side := dir.orthogonal()
		var root: Vector2 = blast.pos + dir * radius * 0.35
		var tip: Vector2 = blast.pos + dir * radius * (0.78 + 0.15 * sin(i * 4.0))
		var flame := PackedVector2Array([root - side * radius * 0.12, tip, root + side * radius * 0.12])
		draw_colored_polygon(flame, Color(1.0, 0.53 + (i % 2) * 0.12, 0.22, fade * 0.75))
	draw_circle(blast.pos, maxf(0.0, radius * 0.4 * (1.0 - progress)), Color(1.0, 0.89, 0.61, fade * 0.75))

func draw_coin(pos: Vector2) -> void:
	# The shadow anchors the coin; its inset and glint distinguish it from loot particles.
	draw_rect(Rect2(pos + Vector2(-7, 7), Vector2(14, 3)), Color("17251d77"))
	var rows := ["..ddd..", ".dgggd.", "dglllgd", "dglhlgd", "dglllgd", ".dgggd.", "..ddd.."]
	pixel_sprite(pos, rows, {"d": Color("8a592d"), "g": Color("d99a3b"), "l": Color("f5ca68"), "h": Color("fff0ac")}, 2)
	var phase := fposmod(elapsed * 1.4 + pos.x * 0.027 + pos.y * 0.019, 4.0)
	if phase < 0.35:
		var glint := pos + Vector2(5, -7)
		draw_rect(Rect2(glint + Vector2(-3, -1), Vector2(7, 2)), Color("fff1bd"))
		draw_rect(Rect2(glint + Vector2(-1, -3), Vector2(2, 7)), Color("fff1bd"))

func draw_thorns() -> void:
	var max_radius: float = 110.0 if fusions.has("briar_lash") else 45 + levels.thorns * 8
	var progress: float = clampf(1.0 - thorns_flash / 0.45, 0.0, 1.0)
	var extension: float = minf(1.0, progress / 0.28)
	var fade: float = 1.0 if progress < 0.55 else clampf((1.0 - progress) / 0.45, 0.0, 1.0)
	var base_radius := 20.0
	var tip_radius: float = lerpf(base_radius + 3.0, max_radius, extension)
	draw_arc(player, base_radius, 0, TAU, 32, Color(0.28, 0.43, 0.25, 0.6 * fade), 3)
	for i in range(6):
		var angle: float = TAU * i / 6.0 + 0.2
		var direction := Vector2.from_angle(angle)
		var side := direction.orthogonal()
		var base := player + direction * base_radius
		var bend := player + direction * lerpf(base_radius, tip_radius, 0.55) + side * 6.0 * extension
		var tip := player + direction * tip_radius + side * 3.0 * extension
		draw_line(base, bend, Color(0.29, 0.48, 0.25, 0.8 * fade), 4)
		draw_line(bend, tip, Color(0.38, 0.58, 0.29, 0.8 * fade), 3)
		var spike := PackedVector2Array([bend - side * 2, bend + side * 6 * extension, bend + direction * 7 * extension])
		draw_colored_polygon(spike, Color(0.59, 0.75, 0.39, 0.8 * fade))

# A moving crescent: its silhouette and foam follow the direction of travel.
# Coordinates stay in world space so the camera transform is preserved.
func water_point(origin: Vector2, direction: Vector2, forward: float, across: float) -> Vector2:
	return origin + direction * forward + direction.orthogonal() * across

func water_splash(position: Vector2, direction: Vector2, impact: bool) -> void:
	if water_splashes.size() >= 30: water_splashes.pop_front()
	water_splashes.append({"pos": position, "direction": direction, "life": 0.38 if impact else 0.3, "duration": 0.38 if impact else 0.3, "impact": impact})

func draw_water_wave(bullet: Dictionary) -> void:
	var direction: Vector2 = bullet.velocity.normalized()
	var origin: Vector2 = bullet.pos
	var age: float = 2.0 - bullet.life
	var fade: float = minf(1.0, minf(age / 0.12 + 0.15, bullet.life / 0.22))
	var pulse: float = sin(age * 11.0) * 1.6
	var crest := PackedVector2Array()
	var back := PackedVector2Array()
	for i in range(17):
		var y: float = -21.0 + i * 42.0 / 16.0
		var curve: float = 9.0 - 0.025 * y * y + pulse * (1.0 - absf(y) / 21.0)
		var thickness: float = 2.0 + 10.0 * (1.0 - absf(y) / 21.0)
		crest.append(water_point(origin, direction, curve, y))
		back.append(water_point(origin, direction, curve - thickness, y))
	var body := crest.duplicate()
	back.reverse()
	body.append_array(back)
	draw_colored_polygon(body, Color(0.19, 0.68, 0.78, 0.78 * fade))
	# The foam bends with the crest, rather than forming a straight bar.
	draw_polyline(crest, Color(0.78, 0.97, 0.96, 0.95 * fade), 2.6, true)
	var inner := PackedVector2Array()
	for i in range(11):
		var y: float = -13.0 + i * 26.0 / 10.0
		inner.append(water_point(origin, direction, 5.0 - 0.025 * y * y + pulse - 3.0, y))
	draw_polyline(inner, Color(0.48, 0.88, 0.91, 0.8 * fade), 1.4, true)
	# Two small droplets travel with the curling tips.
	for side in [-1.0, 1.0]:
		var droplet := water_point(origin, direction, -5.0 + sin(age * 9.0 + side) * 2.0, side * 24.0)
		draw_circle(droplet, 2.0, Color(0.72, 0.96, 0.96, 0.8 * fade))

func draw_storm_tide(bullet: Dictionary) -> void:
	var direction: Vector2 = bullet.velocity.normalized()
	var origin: Vector2 = bullet.pos
	var age: float = 2.0 - bullet.life
	var fade: float = minf(1.0, minf(age / 0.15 + 0.2, bullet.life / 0.25))
	var crest := PackedVector2Array()
	var back := PackedVector2Array()
	for i in range(25):
		var across := -58.0 + i * 116.0 / 24.0
		var t := absf(across) / 58.0
		var forward := 30.0 * (1.0 - t * t) - 12.0 + sin(age * 8.0 + across * 0.09) * 2.5
		crest.append(water_point(origin, direction, forward, across))
		back.append(water_point(origin, direction, forward - (11.0 + 23.0 * (1.0 - t)), across))
	var body := crest.duplicate()
	back.reverse()
	body.append_array(back)
	draw_colored_polygon(body, Color(0.05, 0.38, 0.60, 0.78 * fade))
	var inner := PackedVector2Array()
	for i in range(17):
		var across := -50.0 + i * 100.0 / 16.0
		var t := absf(across) / 58.0
		inner.append(water_point(origin, direction, 30.0 * (1.0 - t * t) - 24.0 + sin(age * 8.0 + across * 0.09) * 2.5, across))
	draw_polyline(inner, Color(0.22, 0.82, 1.0, 0.6 * fade), 3.5, true)
	draw_polyline(crest, Color(0.26, 0.77, 0.94, 0.40 * fade), 9.0, true)
	draw_polyline(crest, Color(0.72, 0.98, 1.0, 0.95 * fade), 3.0, true)
	var bolt := PackedVector2Array()
	for i in range(9):
		var across := -48.0 + i * 12.0
		var forward := 4.0 - absf(across) * 0.17 + (6.0 if i % 2 else -5.0) + sin(age * 16.0 + i * 2.1) * 2.0
		bolt.append(water_point(origin, direction, forward, across))
	draw_polyline(bolt, Color(0.45, 0.8, 1.0, 0.5 * fade), 7.0, true)
	draw_polyline(bolt, Color(0.92, 0.98, 1.0, fade), 2.2, true)
	for side in [-1.0, 1.0]:
		var tip := water_point(origin, direction, -11.0, side * 58.0)
		draw_arc(tip, 7.0, age * 5.0, age * 5.0 + PI * 1.2, 12, Color(0.7, 0.95, 1.0, 0.8 * fade), 2.0)
		draw_circle(water_point(origin, direction, -25.0, side * 46.0), 3.0, Color(0.65, 0.94, 1.0, fade))
		for i in range(3):
			var trail := water_point(origin, direction, -31.0 - i * 10.0, side * (12.0 + i * 11.0))
			draw_line(trail - direction * 8.0, trail + direction * 4.0, Color(0.45, 0.88, 1.0, fade * (0.7 - i * 0.14)), 2.0)

func draw_water_splash(splash: Dictionary) -> void:
	var progress: float = 1.0 - splash.life / splash.duration
	var alpha: float = (1.0 - progress) * (0.8 if splash.impact else 0.5)
	var direction: Vector2 = splash.direction
	var origin: Vector2 = splash.pos
	var radius: float = (4.0 + progress * (18.0 if splash.impact else 13.0))
	for side in [-1.0, 1.0]:
		var arc := PackedVector2Array()
		for i in range(7):
			var t: float = float(i) / 6.0
			arc.append(water_point(origin, direction, radius * (0.35 + 0.65 * sin(t * PI)), side * radius * (0.25 + t * 0.8)))
		draw_polyline(arc, Color(0.56, 0.9, 0.94, alpha), 2.0 * (1.0 - progress * 0.5), true)
		if splash.impact:
			var drop := water_point(origin, direction, radius * 0.9, side * radius * 1.1)
			draw_circle(drop, 2.0 * (1.0 - progress * 0.5), Color(0.8, 0.98, 0.98, alpha))

func draw_flame(origin: Vector2, direction: Vector2, size: float, phase: float, alpha: float) -> void:
	var side := direction.orthogonal()
	var flicker := sin(phase * 8.0) * size * 0.12
	var flame := PackedVector2Array([origin - side * size * 0.5, origin - direction * size * 0.3 - side * size * 0.42, origin - direction * size * 1.6 + side * flicker, origin - direction * size * 0.65 + side * size * 0.43, origin + side * size * 0.5, origin + direction * size * 0.45])
	draw_colored_polygon(flame, Color(0.95, 0.32, 0.16, alpha * 0.82))
	var core := PackedVector2Array([origin - side * size * 0.24, origin - direction * size * 0.85 + side * flicker * 0.5, origin + side * size * 0.24, origin + direction * size * 0.27])
	draw_colored_polygon(core, Color(1.0, 0.78, 0.35, alpha * 0.95))

func draw_fire_field(field: Dictionary) -> void:
	var radius: float = field.radius
	var fade: float = minf(1.0, field.life / 0.45)
	draw_circle(field.pos, radius, Color(0.56, 0.23, 0.12, 0.2 * fade))
	for i in range(12):
		var angle: float = TAU * i / 12.0
		var p: Vector2 = field.pos + Vector2.from_angle(angle) * radius * (0.58 + 0.12 * sin(i * 7.0))
		var size: float = 8.0 + 3.0 * sin(elapsed * 4.0 + i * 2.0)
		draw_flame(p, Vector2.DOWN, size, elapsed + i * 0.37, fade * 0.8)

func draw_projectile(bullet: Dictionary) -> void:
	var direction: Vector2 = bullet.velocity.normalized()
	var side := direction.orthogonal()
	var pos: Vector2 = bullet.pos
	var kind: String = bullet.get("kind", "bullet")
	if kind == "phoenix_arrow":
		draw_flame(pos, direction, 10.0, elapsed, 0.9)
		var head := PackedVector2Array([pos + direction * 14, pos + side * 5, pos - direction * 5, pos - side * 5])
		draw_colored_polygon(head, Color("ffc15e"))
		draw_line(pos, pos + direction * 13, Color("fff1bd"), 2.0)
	elif kind == "fireball":
		draw_flame(pos, direction, 12.0, elapsed, 1.0)
		draw_circle(pos, 4.0, Color("fff0bb"))
	elif kind == "glacier_arrow":
		draw_line(pos - direction * 22, pos + direction * 4, Color("8fe8ff88"), 4.0)
		var crystal := PackedVector2Array([pos + direction * 15, pos + side * 5, pos - direction * 9, pos - side * 5])
		draw_colored_polygon(crystal, Color("68bfdc"))
		draw_colored_polygon(PackedVector2Array([pos + direction * 15, pos, pos - side * 5]), Color("e2ffff"))
		draw_line(pos - direction * 8, pos + direction * 13, Color("ffffff"), 1.2)
	elif kind == "arrow":
		draw_line(pos - direction * 15.0, pos + direction * 6.0, Color("8b633f"), 2.0)
		var head := PackedVector2Array([pos + direction * 11.0, pos + side * 3.5, pos - direction * 1.0 - side * 3.5])
		draw_colored_polygon(head, Color("e8e5c7"))
		var feather := PackedVector2Array([pos - direction * 12.0, pos - direction * 18.0 + side * 4.0, pos - direction * 15.0, pos - direction * 18.0 - side * 4.0])
		draw_colored_polygon(feather, Color("d7b375"))
	else:
		var bolt := PackedVector2Array([pos + direction * 8.0, pos - direction * 5.0 + side * 3.0, pos - direction * 9.0, pos - direction * 5.0 - side * 3.0])
		draw_colored_polygon(bolt, Color("8ad9e6"))
		draw_line(pos - direction * 4.0, pos + direction * 5.0, Color("e8fff5"), 1.5)
		if fx_full: draw_line(pos - direction * 15.0, pos - direction * 8.0, Color("96dce68a"), 2.0)

func draw_pulse() -> void:
	var progress: float = 1.0 - pulse_flash / 0.4
	var radius: float = (185.0 if fusions.has("radiant_guard") else 110 + levels.pulse * 15) * progress
	var fade: float = 1.0 - progress
	if fusions.has("radiant_guard"):
		draw_arc(player, radius, 0, TAU, 48, Color(1.0, 0.79, 0.38, fade * 0.8), 4.0)
		draw_arc(player, radius * 0.88, 0, TAU, 48, Color(1.0, 0.96, 0.74, fade * 0.75), 1.5)
	for i in range(8):
		var angle: float = TAU * i / 8.0 + 0.12
		draw_arc(player, radius, angle, angle + 0.52, 6, Color(0.88, 0.77, 1.0, fade * 0.8), 2.5)
		var dir := Vector2.from_angle(angle + 0.26)
		var point := player + dir * radius
		var side := dir.orthogonal()
		draw_colored_polygon(PackedVector2Array([point + dir * 5.0, point + side * 2.5, point - dir * 5.0, point - side * 2.5]), Color(0.93, 0.87, 1.0, fade))

func draw_tornado(tornado: Dictionary) -> void:
	var pos: Vector2 = tornado.pos
	if tornado.get("fusion", false):
		draw_flame_vortex(tornado)
		return
	var radius: float = tornado.radius
	var fade: float = minf(1.0, tornado.life / 0.4)
	var height := radius * 1.55
	var top := pos + Vector2(sin(elapsed * 2.4 + pos.x * 0.01) * 5.0, -height)
	var funnel := PackedVector2Array([top + Vector2(-radius * 0.68, 0), top + Vector2(radius * 0.68, 0), pos + Vector2(9, 8), pos + Vector2(-9, 8)])
	draw_colored_polygon(funnel, Color(0.24, 0.68, 0.77, 0.25 * fade))
	for i in range(5):
		var t := float(i) / 4.0
		var center := top.lerp(pos, t) + Vector2(sin(elapsed * 3.0 + i * 0.8) * 3.0, 0)
		var width := radius * (0.68 - t * 0.5)
		var phase := elapsed * 3.2 + i * 1.1
		var points := PackedVector2Array()
		for j in range(13):
			var x := float(j) / 12.0 * 2.0 - 1.0
			points.append(center + Vector2(x * width, sin(x * PI + phase) * (3.0 + 4.0 * (1.0 - t))))
		draw_polyline(points, Color(0.70, 0.97, 0.96, (0.42 + 0.08 * i) * fade), 2.4, true)

func draw_flame_vortex(tornado: Dictionary) -> void:
	var pos: Vector2 = tornado.pos
	var fade := minf(1.0, tornado.life / 0.6)
	# Shift narrow horizontal bands to animate the flame silhouette as it rises.
	var sway := sin(elapsed * 3.8 + pos.x * 0.01) * 4.0
	var pulse := 1.0 + 0.035 * sin(elapsed * 5.1 + pos.y * 0.02)
	var size := Vector2(172.0, 205.0) * pulse
	var origin := pos + Vector2(sway - size.x * 0.5, 12.0 - size.y)
	var texture_size := FIRE_VORTEX_ART.get_size()
	var band_count := 10 if fx_full else 1
	for band in range(band_count):
		var t := float(band) / band_count
		var shift := sin(elapsed * 6.0 - t * 9.0 + pos.x * 0.01) * (4.0 - t * 2.0)
		var destination := Rect2(origin + Vector2(shift, size.y * t), Vector2(size.x, size.y / band_count + 0.2))
		var source := Rect2(0.0, texture_size.y * t, texture_size.x, texture_size.y / band_count)
		draw_texture_rect_region(FIRE_VORTEX_ART, destination, source, Color(1, 1, 1, 0.92 * fade))
	for i in range(8):
		var a := elapsed * 3.0 + TAU * i / 8.0
		var ember := pos + Vector2(cos(a) * (40 + i * 3), -18 - i * 12 + sin(a) * 6)
		draw_circle(ember, 2.0 + (i % 2), Color(1.0, 0.77, 0.31, fade))

func draw_ice_blade(point: Vector2) -> void:
	var dir := (point - player).normalized()
	var side := dir.orthogonal()
	var blade := PackedVector2Array([point + dir * 18, point + side * 6, point - dir * 12, point - side * 6])
	draw_colored_polygon(blade, Color("5dbbd6"))
	draw_colored_polygon(PackedVector2Array([point + dir * 18, point, point - side * 6]), Color("d9fcff"))
	draw_line(point + dir * 18, point - dir * 12, Color("f1ffff"), 1.5)
	draw_arc(point, 11, elapsed * 2, elapsed * 2 + PI, 10, Color("a8f1ff88"), 1.5)

func draw_ice_trap(trap: Dictionary) -> void:
	var pos: Vector2 = trap.pos
	var fade: float = minf(1.0, trap.life)
	if trap.has("fuse"):
		var progress: float = clampf(1.0 - trap.fuse / 0.65, 0.0, 1.0)
		draw_circle(pos, trap.radius, Color(0.38, 0.84, 1.0, 0.12 + progress * 0.22))
		draw_arc(pos, trap.radius * progress, -PI / 2, -PI / 2 + TAU, 24, Color("d8fbff"), 3.0)
	draw_arc(pos, trap.radius, 0, TAU, 24, Color(0.5, 0.85, 0.95, fade * 0.45), 1.5)
	var crystal := PackedVector2Array([pos + Vector2(0, -19), pos + Vector2(10, -5), pos + Vector2(6, 8), pos + Vector2(0, 12), pos + Vector2(-7, 8), pos + Vector2(-10, -5)])
	draw_colored_polygon(crystal, Color(0.46, 0.8, 0.91, fade * 0.85))
	draw_line(pos + Vector2(0, -16), pos + Vector2(0, 8), Color(0.88, 0.98, 1.0, fade), 2)

func draw_chain_arc(arc: Dictionary) -> void:
	var start: Vector2 = arc.from
	var finish: Vector2 = arc.to
	var direction: Vector2 = finish - start
	var side := direction.normalized().orthogonal()
	var points := PackedVector2Array([start])
	for i in range(1, 6):
		points.append(start + direction * (i / 6.0) + side * (5.0 if i % 2 else -5.0))
	points.append(finish)
	var fade: float = clampf(arc.life / 0.25, 0.0, 1.0)
	draw_polyline(points, Color(0.6, 0.85, 1.0, fade * 0.35), 5.0, true)
	draw_polyline(points, Color(0.95, 0.97, 1.0, fade), 1.5, true)

func draw_scythe(bullet: Dictionary) -> void:
	var pos: Vector2 = bullet.pos
	var angle: float = elapsed * 12.0
	var direction := Vector2.from_angle(angle)
	var side := direction.orthogonal()
	var blade := PackedVector2Array([pos + direction * 15.0, pos + side * 12.0, pos - direction * 13.0, pos - direction * 5.0 + side * 3.0, pos + direction * 5.0])
	draw_colored_polygon(blade, Color("95d8d3"))
	draw_polyline(PackedVector2Array([blade[0], blade[1], blade[2]]), Color("edfff3"), 2.0, true)
	draw_circle(pos, 3.0, Color("ca9d5c"))
	if bullet.get("kind", "") == "thunder_scythe":
		var bolt := PackedVector2Array([pos - direction * 22, pos - direction * 8 + side * 4, pos - direction * 5 - side * 4, pos + direction * 7])
		draw_polyline(bolt, Color("9bbfffaa"), 5.0, true)
		draw_polyline(bolt, Color("effaff"), 1.5, true)

func draw_pickup_flight(flight: Dictionary) -> void:
	var pos: Vector2 = flight.pos
	var progress: float = clampf(flight.elapsed / flight.duration, 0.0, 1.0)
	var color: Color = Color("f5cf70") if flight.kind == "coin" else [Color("dfddd0"), Color("8fce85"), Color("82b9e8")][clampi(int(flight.quality), 0, 2)]
	if fx_full and progress > 0.04:
		var trail: Vector2 = flight.previous.lerp(flight.start, 0.12)
		draw_line(trail, pos, Color(color.r, color.g, color.b, 0.45 * (1.0 - progress)), 2.0)
	if flight.kind == "coin":
		draw_coin(pos)
	else:
		draw_rect(Rect2(pos + Vector2(-7, -8), Vector2(14, 16)), Color("263632"))
		draw_rect(Rect2(pos + Vector2(-5, -6), Vector2(10, 12)), color)
		draw_line(pos + Vector2(-2, -4), pos + Vector2(2, -4), Color("f3f5de"), 1)

func draw_dungeon() -> void:
	var world_origin := player - VIEW_CENTER
	draw_set_transform(-world_origin)
	var left := floori((player.x - 540) / 48.0)
	var right := ceili((player.x + 540) / 48.0)
	var top := floori((player.y - 370) / 48.0)
	var bottom := ceili((player.y + 370) / 48.0)
	draw_rect(Rect2(left * 48, top * 48, (right - left + 1) * 48, (bottom - top + 1) * 48), Color("405c49"))
	for x in range(left, right + 1):
		for y in range(top, bottom + 1):
			var seed := posmod(x * 73 + y * 151 + x * y * 19, 997)
			var origin := Vector2(x * 48, y * 48)
			if seed % 3 == 0:
				var patch := origin + Vector2(4 + seed % 26, 5 + int(seed / 7) % 25)
				draw_rect(Rect2(patch, Vector2(12 + seed % 13, 4)), Color("76947518"))
				draw_rect(Rect2(patch + Vector2(4, 4), Vector2(16, 4)), Color("76947518"))
			if seed % 5 == 0:
				var tuft := origin + Vector2(8 + seed % 29, 8 + int(seed / 11) % 30)
				draw_rect(Rect2(tuft, Vector2(2, 5)), Color("88a17a99"))
				draw_rect(Rect2(tuft + Vector2(-3, 2), Vector2(2, 3)), Color("76967099"))
				draw_rect(Rect2(tuft + Vector2(3, 1), Vector2(2, 4)), Color("76967099"))
			if seed % 37 == 0:
				draw_rect(Rect2(origin + Vector2(27, 24), Vector2(3, 3)), Color("d9c792a0"))
	for obstacle in obstacles_near(player, 750): draw_terrain(obstacle)
	for footprint in footprints:
		var alpha: float = clampf(footprint.life / 0.36, 0.0, 1.0) * 0.5
		draw_rect(Rect2(footprint.pos + Vector2(-5, 0), Vector2(4, 3)), Color(0.83, 0.8, 0.64, alpha))
		draw_rect(Rect2(footprint.pos + Vector2(2, -2), Vector2(3, 3)), Color(0.9, 0.86, 0.7, alpha))
	for mark in enemy_marks:
		draw_circle(mark.pos, mark.radius, Color("e62c3b45"))
		draw_arc(mark.pos, mark.radius, 0, TAU, 32, Color("ff5577dd"), 3)
		var progress: float = clampf(1.0 - mark.delay / float(mark.get("duration", 1.0)), 0.0, 1.0)
		draw_arc(mark.pos, mark.radius * progress, 0, TAU, 32, Color("ffb2a9ee"), 2)
	for tornado in tornadoes: draw_tornado(tornado)
	for trap in ice_traps: draw_ice_trap(trap)
	for arc in chain_arcs: draw_chain_arc(arc)
	for field in fire_fields: draw_fire_field(field)
	if levels.frost > 0: draw_frost()
	for point in orbit_positions():
		if fusions.has("ice_blades"): draw_ice_blade(point)
		else: draw_flying_knife(point)
	if fusions.has("ice_blades"):
		draw_arc(player, 70, 0, TAU, 48, Color("8fe5ff66"), 2.0)
	if lightning_flash > 0:
		for point in lightning_points: draw_lightning(point)
	for meteor in meteors: draw_meteor(meteor)
	for blast in explosions: draw_explosion(blast)
	if pulse_flash > 0: draw_pulse()
	for drop in gear_drops:
		var color: Color = [Color("dfddd0"), Color("8fce85"), Color("82b9e8")][drop.item.quality]
		draw_rect(Rect2(drop.pos + Vector2(-7, -8), Vector2(14, 16)), Color("263632"))
		draw_rect(Rect2(drop.pos + Vector2(-5, -6), Vector2(10, 12)), color)
		draw_line(drop.pos + Vector2(0, -9), drop.pos + Vector2(0, -15), color, 2)
	for coin in loot: draw_coin(coin)
	for flight in pickup_flights: draw_pickup_flight(flight)
	for ring in fx_rings:
		var t: float = 1.0 - ring.life / ring.max_life
		var c: Color = ring.color
		c.a = 0.7 * (1.0 - t)
		draw_arc(ring.pos, ring.radius * (0.3 + 0.7 * t), 0, TAU, 32, c, 3)
	for particle in fx_particles:
		var c: Color = particle.color
		c.a = clampf(particle.life / particle.max_life, 0.0, 1.0) * 0.8
		var size: float = particle.size
		draw_rect(Rect2(particle.pos - Vector2(size * 0.5, size * 0.5), Vector2(size, size)), c)
	for splash in water_splashes: draw_water_splash(splash)
	for bullet in bullets:
		var direction: Vector2 = bullet.velocity.normalized()
		if bullet.get("kind", "bullet") in ["scythe", "thunder_scythe"]:
			draw_scythe(bullet)
			continue
		if bullet.get("kind", "bullet") in ["waterwave", "storm_tide"]:
			if bullet.kind == "storm_tide": draw_storm_tide(bullet)
			else: draw_water_wave(bullet)
			continue
		draw_projectile(bullet)
	for bullet in enemy_bullets:
		draw_line(bullet.pos - bullet.velocity.normalized() * 12, bullet.pos, Color("ff335588"), 7)
		draw_colored_polygon(PackedVector2Array([bullet.pos + Vector2(0, -8), bullet.pos + Vector2(7, 0), bullet.pos + Vector2(0, 8), bullet.pos + Vector2(-7, 0)]), Color("ef3e5c"))
		draw_circle(bullet.pos, 3, Color("ffe7d4"))
	for enemy in enemies: draw_monster(enemy)
	if thorns_flash > 0: draw_thorns()
	if invulnerable <= 0 or int(invulnerable * 10) % 2 == 0: draw_player()
	if whip_flash > 0: draw_whip()
	if levels.shield > 0: draw_shield()
	if fusions.has("radiant_guard"):
		var alpha := 0.85 if shield_recharge <= 0 else 0.3
		draw_arc(player, 29, elapsed * 0.7, elapsed * 0.7 + TAU, 32, Color(1.0, 0.85, 0.47, alpha), 2.5)
		for i in range(4):
			var point := player + Vector2.from_angle(elapsed * 0.8 + TAU * i / 4) * 29
			draw_colored_polygon(PackedVector2Array([point + Vector2(0, -5), point + Vector2(3, 0), point + Vector2(0, 5), point + Vector2(-3, 0)]), Color(1.0, 0.96, 0.72, alpha))
	draw_support_effects()
	for spark in sparks: draw_rect(Rect2(spark.pos - Vector2(2, 2), Vector2(4, 4)), spark.color)
	draw_set_transform(Vector2.ZERO)
	draw_skill_bar()

func draw_skill_bar() -> void:
	var items: Array = []
	for fusion in fusions:
		items.append({"id": fusion, "fusion": true})
	for skill in SKILLS:
		if levels[skill] <= 0: continue
		items.append({"id": skill, "fusion": false})
	if items.is_empty(): return
	draw_rect(Rect2(12, 592, 12 + items.size() * 34, 40), Color("17272bdb"))
	var hovered := -1
	for i in range(items.size()):
		var item: Dictionary = items[i]
		var rect := Rect2(18 + i * 34, 597, 30, 30)
		var fusion: bool = item.fusion
		var skill: String = item.id
		draw_rect(rect, Color("71533d") if fusion else Color("354e49"))
		draw_rect(rect, Color("e3ba72") if fusion else Color("6c8a7d"), false, 1)
		var icon_id: String = FUSIONS[skill].parts[0] if fusion else skill
		draw_skill_picture(icon_id, Rect2(rect.position + Vector2(2, 2), Vector2(26, 26)))
		label(rect.position + Vector2(21, 28), "✦" if fusion else str(levels[skill]), 9, Color("ffe2a4"))
		if rect.has_point(get_global_mouse_position()): hovered = i
	if hovered >= 0 and state == "dungeon":
		var item: Dictionary = items[hovered]
		var skill: String = item.id
		var text: String = ("✦ " + FUSIONS[skill].name + " · " + FUSIONS[skill].detail) if item.fusion else (NAMES[skill] + "  Lv." + str(levels[skill]))
		var width: float = minf(880.0, font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x + 20.0)
		var x := clampf(18 + hovered * 34, 12, 948 - width)
		draw_rect(Rect2(x, 560, width, 27), Color("17272bef"))
		label(Vector2(x + 10, 579), text, 13, Color("f3e3bf"))

func draw_skill_picture(skill: String, destination: Rect2) -> void:
	var is_starting: bool = STARTING_SKILL_INDEX.has(skill)
	var art: Texture2D = STARTING_SKILL_ART if is_starting else ADVANCED_SKILL_ART
	var icon_index: int = STARTING_SKILL_INDEX.get(skill, -1) if is_starting else ADVANCED_SKILL_INDEX.get(skill, -1)
	if icon_index < 0:
		draw_skill_icon(skill, destination.get_center(), 2)
		return
	var columns := 4
	var rows := 2 if is_starting else 3
	var cell_size := Vector2(art.get_width() / float(columns), art.get_height() / float(rows))
	var source := Rect2(Vector2(icon_index % columns, int(icon_index / columns)) * cell_size, cell_size)
	draw_texture_rect_region(art, destination, source)

func draw_skill_icon(skill: String, center: Vector2, icon_scale := 2) -> void:
	# Tiny hand-drawn sprites use a dark outline and two colors, like the monsters and pickups.
	var sprites := {
		"whip": ["........", ".aaaa...", "aa..aa..", "a....aa.", "......a.", ".....aa.", "...aaa..", "..aa...."],
		"bullet": ["...aa...", "..abba..", "..abba..", "..abba..", "..abba..", "..abba..", "..aaaa..", "........"],
		"shield": [".aaaaaa.", ".abbbba.", ".abbbba.", ".abbbba.", "..abba..", "..abba..", "...aa...", "........"],
		"lightning": ["....aa..", "...ab...", "..aba...", ".abbbba.", "...aba..", "..aba...", "..aa....", "........"],
		"orbit": [".....aa.", "....aba.", "...aba..", "..aba...", ".aba....", ".aa.....", "........", "........"],
		"frost": ["...aa...", ".a.aa.a.", "..aaaa..", "aaaaaaaa", "..aaaa..", ".a.aa.a.", "...aa...", "........"],
		"magnet": [".aa..aa.", ".bb..bb.", ".aa..aa.", ".aa..aa.", ".aa..aa.", "..aaaa..", "...aa...", "........"],
		"regen": ["...aa...", "..abba..", ".abbbba.", "abbbbbba", ".abbbba.", "..abba..", "...aa...", "........"],
		"spread": ["a..aa..a", ".a.aa.a.", "..aaaa..", "...aa...", "..aaaa..", ".a.aa.a.", "a..aa..a", "........"],
		"meteor": ["aa......", ".aa.....", "..aa.aa.", "...aabba", "...abbba", "...abbaa", "....aaa.", "........"],
		"pulse": ["..aaaa..", ".a....a.", "a..aa..a", "a.a..a.a", "a..aa..a", ".a....a.", "..aaaa..", "........"],
		"fireball": ["...a....", "..aba...", ".abbba..", ".abbbba.", "abbbbba.", ".abbba..", "..aaa...", "........"],
		"thorns": ["a..aa..a", ".a.aa.a.", "..abba..", "aabbbbaa", "..abba..", ".a.aa.a.", "a..aa..a", "........"],
		"waterwave": ["....a...", "...aba..", "..abbba.", ".abbba..", "abbba..a", ".abba.aa", "..aaaa..", "........"],
		"firefield": [".a..a.a.", ".ba.aba.", "abbabbba", "abbbbbaa", ".abbbba.", ".aaaaaa.", "aaaaaaaa", "........"],
		"tornado": ["aaaaaaaa", ".abbbbba", "..aaaaa.", "...abba.", "....aaa.", "....aa..", "...aa...", "........"],
		"chain": [".aaa....", "abbaa...", "aba.aa..", ".aa..aa.", "..aa.aba", "...aabba", "....aaa.", "........"],
		"scythe": ["..aaaaa.", ".abbbbaa", "aa...aa.", "....aa..", "...aa...", "..aa....", ".aa.....", "........"],
		"ice_trap": ["...aa...", "..abba..", ".abbbba.", "abbbbbba", ".abbbba.", "..abba..", "...aa...", "........"]
	}
	var cool := skill in ["waterwave", "frost", "ice_trap", "shield", "pulse"]
	var warm := skill in ["fireball", "firefield", "meteor"]
	var base := Color("65c8dc") if cool else (Color("f09b54") if warm else Color("e4c781"))
	var highlight := Color("d2f6ef") if cool else (Color("ffdfa2") if warm else Color("fff1ce"))
	pixel_sprite(center, sprites.get(skill, sprites.bullet), {"a": base, "b": highlight}, icon_scale)

func pause_button_rect(index: int) -> Rect2:
	return Rect2(319, 262 + index * 62, 322, 52)

func draw_pause_menu() -> void:
	draw_rect(Rect2(0, 0, 960, 640), Color("10191cbf"))
	# Offset shadow, double frame and small corner accents keep the panel grounded in the game's pixel style.
	draw_rect(Rect2(282, 160, 404, 350), Color("09141699"))
	draw_rect(Rect2(276, 154, 404, 350), Color("182b2d"))
	draw_rect(Rect2(276, 154, 404, 350), Color("8eaa91"), false, 2)
	draw_rect(Rect2(282, 160, 392, 338), Color("526c60"), false, 1)
	draw_rect(Rect2(276, 154, 54, 3), Color("e5bd78"))
	draw_rect(Rect2(626, 501, 54, 3), Color("e5bd78"))
	label(Vector2(319, 187), "游戏暂停", 23, Color("f5dda7"))
	draw_rect(Rect2(319, 199, 322, 1), Color("62796b"))
	label(Vector2(319, 222), "本局时间", 12, Color("9eb4a4"))
	label(Vector2(319, 245), "%02d:%02d" % [int(elapsed) / 60, int(elapsed) % 60], 19, Color("e9e6d1"))
	label(Vector2(462, 222), "本局金币", 12, Color("9eb4a4"))
	label(Vector2(462, 245), str(run_coins), 19, Color("f2d18c"))
	var mouse := get_global_mouse_position()
	for i in range(3):
		var rect := pause_button_rect(i)
		draw_button_surface(rect, ["primary", "secondary", "danger"][i])
		draw_rect(Rect2(rect.position + Vector2(12, 11), Vector2(30, 30)), Color("253d37") if i == 0 else Color("1d302f"))
		var icon := rect.position + Vector2(20, 19)
		var ink := Color("f3dfb0") if i != 2 else Color("eab8a6")
		if i == 0:
			draw_colored_polygon(PackedVector2Array([icon, icon + Vector2(0, 14), icon + Vector2(12, 7)]), ink)
		elif i == 1:
			draw_rect(Rect2(icon + Vector2(1, 3), Vector2(13, 12)), ink, false, 2)
			draw_rect(Rect2(icon + Vector2(5, 0), Vector2(5, 4)), ink, false, 1)
		else:
			draw_rect(Rect2(icon + Vector2(1, 0), Vector2(11, 15)), ink, false, 2)
			draw_line(icon + Vector2(5, 7), icon + Vector2(16, 7), ink, 2)
		var foreground := Color("f9e5ba") if i == 0 else Color("e4e6d5")
		label(rect.position + Vector2(55, 23 if i == 2 else 32), ["继续冒险", "装备仓库", "结束本局"][i], 16, foreground)
		if i == 2: label(rect.position + Vector2(55, 41), "已拾取的装备会保留", 11, Color("b7c1ae"))

func card_rect(index: int) -> Rect2:
	return Rect2(125 + index * 245, 235, 220, 190)

func draw_cards() -> void:
	draw_rect(Rect2(0, 0, 960, 640), Color("10191ce8"))
	label(Vector2(350, 164), "选择一张技能卡", 29, Color("f5d88e"))
	for i in range(choices.size()):
		var skill: String = choices[i]
		var rect := card_rect(i)
		var hovered := rect.has_point(get_global_mouse_position())
		draw_rect(Rect2(rect.position + Vector2(3, 5), rect.size), Color("080f1590"))
		draw_rect(rect, Color("355449") if hovered else Color("203735"))
		draw_rect(rect, Color("f2d18c") if hovered else Color("789384"), false, 2)
		draw_rect(Rect2(rect.position + Vector2(0, 0), Vector2(rect.size.x, 4)), Color("e9b65e") if FUSIONS.has(skill) else Color("87b9a0"))
		draw_rect(Rect2(rect.position + Vector2(14, 16), Vector2(48, 48)), Color("102728"))
		draw_rect(Rect2(rect.position + Vector2(14, 16), Vector2(48, 48)), Color("86a997"), false, 1)
		var icon_id: String = FUSIONS[skill].parts[0] if FUSIONS.has(skill) else skill
		draw_skill_picture(icon_id, Rect2(rect.position + Vector2(16, 18), Vector2(44, 44)))
		if FUSIONS.has(skill):
			draw_rect(rect, Color("e9b65e"), false, 3)
			label(rect.position + Vector2(72, 37), FUSIONS[skill].name, 20, Color("ffe4a0"))
			var parts: Array = FUSIONS[skill].parts
			label(rect.position + Vector2(72, 58), "融合技能", 12, Color("f3cf8a"))
			draw_line(rect.position + Vector2(16, 77), rect.position + Vector2(rect.size.x - 16, 77), Color("b49a6566"), 1)
			label_wrapped(rect.position + Vector2(16, 101), "%s + %s" % [NAMES[parts[0]], NAMES[parts[1]]], rect.size.x - 32, 12, Color("ffe0a1"))
			label_wrapped(rect.position + Vector2(16, 138), FUSIONS[skill].detail, rect.size.x - 32, 13, Color("d9e8d9"))
			label(rect.position + Vector2(16, 175), "替换原技能", 13, Color("f5d88e"))
			continue
		label(rect.position + Vector2(72, 37), NAMES[skill], 19, Color("f7e8c8"))
		label(rect.position + Vector2(72, 58), "解锁" if levels[skill] == 0 else "升至 %d 级" % (levels[skill] + 1), 12, Color("d8c38d"))
		draw_line(rect.position + Vector2(16, 77), rect.position + Vector2(rect.size.x - 16, 77), Color("91b9a066"), 1)
		label_wrapped(rect.position + Vector2(16, 105), DETAILS[skill], rect.size.x - 32, 13, Color("d0e0d2"))

func open_equipment(origin: String) -> void:
	equipment_origin = origin
	equipment_page = 0
	equipment_filter = -1
	equipment_filter_open = false
	equipment_sort = 0
	equipment_selected = -1
	selected_slot = "weapon"
	transfer_pending = ""
	state = "equipment"
	notice_time = 0.0

func close_equipment() -> void:
	state = equipment_origin
	transfer_pending = ""
	notice_time = 0.0

func auto_equip_rect() -> Rect2:
	return Rect2(500, 22, 155, 40)

func auto_equip_action() -> void:
	var hero: String = HEROES[hero_index].name
	var recommendations: Dictionary = equipment.recommend_items(hero)
	if recommendations.is_empty():
		show_notice("没有可穿戴的装备")
		return
	var previous: Dictionary = equipment.serialize().duplicate(true)
	var old_max := max_health()
	var old_hp := hp
	var changes := 0
	for slot in EquipmentModel.SLOTS:
		if not recommendations.has(slot): continue
		var item: Dictionary = recommendations[slot]
		if equipment.equipped_item(hero, slot).get("id", "") == item.id: continue
		equipment.equip(hero, item)
		changes += 1
	if changes == 0:
		show_notice("已穿戴推荐装备")
		return
	if equipment_origin == "paused": hp = clampi(hp + maxi(0, max_health() - old_max), 1, max_health())
	if not _save_progress():
		equipment.restore(previous)
		hp = old_hp
		show_notice("保存失败，穿戴没有生效。")
		return
	transfer_pending = ""
	show_notice("已穿戴 %d 件装备" % changes)

func equip_action(item: Dictionary) -> void:
	var hero: String = HEROES[hero_index].name
	var owner: String = equipment.equipped_by(item.id)
	if not owner.is_empty() and owner != hero and transfer_pending != item.id:
		transfer_pending = item.id
		show_notice("%s 正在使用；再次点击确认转移。" % owner, 30.0)
		return
	var previous := equipment.serialize().duplicate(true)
	var old_max := max_health()
	var old_hp := hp
	equipment.equip(hero, item)
	var new_max := max_health()
	if equipment_origin == "paused": hp = clampi(hp + maxi(0, new_max - old_max), 1, new_max)
	if not _save_progress():
		equipment.restore(previous)
		if equipment_origin == "paused": hp = old_hp
		show_notice("保存失败，穿戴没有生效。")
		return
	transfer_pending = ""
	selected_slot = item.slot
	show_notice("已穿戴 %s。" % item.name)

func unequip_action() -> void:
	var hero: String = HEROES[hero_index].name
	if equipment.equipped_item(hero, selected_slot).is_empty():
		show_notice("这个部位没有装备。")
		return
	var previous := equipment.serialize().duplicate(true)
	var old_hp := hp
	equipment.unequip(hero, selected_slot)
	if equipment_origin == "paused": hp = clampi(hp, 1, max_health())
	if not _save_progress():
		equipment.restore(previous)
		hp = old_hp
		show_notice("保存失败，装备没有卸下。")
		return
	transfer_pending = ""
	show_notice("已卸下%s装备。" % EquipmentModel.SLOT_NAMES[selected_slot])

func equipment_visible_indices() -> Array:
	var result: Array = []
	for i in range(equipment.inventory.size()):
		if equipment_filter < 0 or equipment.inventory[i].slot == EquipmentModel.SLOTS[equipment_filter]:
			result.append(i)
	if equipment_sort == 0:
		result.reverse()
	elif equipment_sort == 1:
		result.sort_custom(func(a, b):
			var qa: int = int(equipment.inventory[a].quality)
			var qb: int = int(equipment.inventory[b].quality)
			return qa > qb if qa != qb else a > b)
	else:
		result.sort_custom(func(a, b):
			var la: int = int(equipment.inventory[a].level)
			var lb: int = int(equipment.inventory[b].level)
			return la > lb if la != lb else a > b)
	return result

# The same rectangles drive drawing and hit testing, so visual slots stay clickable.
func worn_slot_rect(index: int) -> Rect2:
	var positions := [Vector2(40, 190), Vector2(226, 190), Vector2(40, 280), Vector2(226, 280), Vector2(133, 390)]
	return Rect2(positions[index], Vector2(66, 66))

func inventory_cell_rect(index: int) -> Rect2:
	return Rect2(326 + (index % 4) * 68, 166 + int(index / 4) * 75, 60, 66)

func equipment_tint(quality: int) -> Color:
	return [Color("b9c3bb"), Color("83c88f"), Color("79b9e8")][clampi(quality, 0, 2)]

# Small pixel illustrations are drawn locally for every supported equipment slot.
func gear_shape(points: PackedVector2Array, color: Color) -> void:
	draw_colored_polygon(points, color)
	var outline := points.duplicate()
	outline.append(points[0])
	draw_polyline(outline, Color("18232b"), 1.2, false)

func draw_gear_icon(center: Vector2, slot: String, tint: Color, scale_factor: float = 1.0) -> void:
	var empty := tint == Color("53666a")
	var colors := {"weapon": Color("c88d54"), "head": Color("b88c5a"), "body": Color("6295a0"), "feet": Color("b97956"), "accessory": Color("d4ae62")}
	var base: Color = Color("53666a") if empty else colors[slot]
	var accent: Color = base.lightened(0.3)
	draw_set_transform(center, 0.0, Vector2.ONE * scale_factor)
	match slot:
		"weapon":
			gear_shape(PackedVector2Array([Vector2(-7,9), Vector2(-4,10), Vector2(5,-7), Vector2(2,-9)]), base)
			gear_shape(PackedVector2Array([Vector2(2,-12), Vector2(7,-10), Vector2(9,-5), Vector2(5,-2), Vector2(0,-5)]), Color("78c4d0") if not empty else base)
			draw_line(Vector2(-5,5), Vector2(-2,7), accent, 1.5)
		"head":
			gear_shape(PackedVector2Array([Vector2(-6,2), Vector2(-5,-8), Vector2(-2,-11), Vector2(4,-10), Vector2(7,2)]), base)
			gear_shape(PackedVector2Array([Vector2(-9,2), Vector2(9,2), Vector2(8,5), Vector2(-8,5)]), accent)
			draw_line(Vector2(-5,-1), Vector2(6,-1), Color("596b60") if not empty else accent, 2)
		"body":
			gear_shape(PackedVector2Array([Vector2(-5,-10), Vector2(-9,-6), Vector2(-11,0), Vector2(-7,2), Vector2(-6,10), Vector2(6,10), Vector2(7,2), Vector2(11,0), Vector2(9,-6), Vector2(5,-10)]), base)
			gear_shape(PackedVector2Array([Vector2(-4,-10), Vector2(0,-4), Vector2(4,-10)]), accent)
			draw_line(Vector2(0,-3), Vector2(0,9), Color("d7c7a1") if not empty else accent, 1)
		"feet":
			gear_shape(PackedVector2Array([Vector2(-8,-10), Vector2(-2,-10), Vector2(-2,6), Vector2(-9,8), Vector2(-11,6), Vector2(-8,3)]), base)
			gear_shape(PackedVector2Array([Vector2(1,-10), Vector2(7,-10), Vector2(7,3), Vector2(10,6), Vector2(9,8), Vector2(1,6)]), base)
			draw_line(Vector2(-8,-5), Vector2(-3,-5), accent, 2)
			draw_line(Vector2(2,-5), Vector2(7,-5), accent, 2)
		"accessory":
			draw_arc(Vector2(0,-5), 6, 0, TAU, 12, accent, 1.5)
			gear_shape(PackedVector2Array([Vector2(0,-4), Vector2(7,1), Vector2(5,7), Vector2(0,11), Vector2(-5,7), Vector2(-7,1)]), base)
			gear_shape(PackedVector2Array([Vector2(0,-1), Vector2(3,2), Vector2(0,7), Vector2(-3,2)]), Color("8cc6d9") if not empty else accent)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2.ONE)

func draw_gear_cell(rect: Rect2, item: Dictionary, slot: String, selected: bool, worn: bool = false) -> void:
	var has_item := not item.is_empty()
	var tint := equipment_tint(int(item.get("quality", 0))) if has_item else Color("53666a")
	draw_rect(Rect2(rect.position + Vector2(2, 2), rect.size), Color("07141899"))
	draw_rect(rect, Color("284044e8") if has_item else Color("162d33c9"))
	draw_rect(rect, tint if has_item else Color("718d83"), false, 1)
	if has_item: draw_rect(Rect2(rect.position, Vector2(rect.size.x, 3)), tint)
	if selected: draw_rect(rect.grow(2), Color("f1cf80"), false, 2)
	if has_item:
		var slot_index: int = EquipmentModel.SLOTS.find(slot)
		# Individual bounds prevent neighbouring art from bleeding into the icon.
		var sources := [Rect2(55, 125, 330, 470), Rect2(395, 125, 455, 470), Rect2(865, 125, 425, 470), Rect2(1315, 125, 415, 470), Rect2(1775, 125, 365, 470)]
		var source: Rect2 = sources[slot_index]
		var icon_size: float = minf(rect.size.x, rect.size.y) - 10.0
		draw_texture_rect_region(EQUIPMENT_ART, Rect2(rect.get_center() - Vector2.ONE * icon_size * 0.5 + Vector2(0, 2), Vector2.ONE * icon_size), source)
	else:
		draw_gear_icon(rect.position + rect.size * 0.5 + Vector2(0, 4), slot, tint, 1.55)
	if has_item:
		var upgrade := int(item.get("upgrade", 0))
		if upgrade > 0: label(rect.position + Vector2(4, 15), "+%d" % upgrade, 13, Color("ffd16c"))
		label(rect.position + Vector2(4, rect.size.y - 4), "L%d" % int(item.level), 10, Color("d8e4dd"))
		if worn: label(rect.position + Vector2(rect.size.x - 16, 14), "●", 10, Color("a8e5a2"))

func handle_equipment_click(pos: Vector2) -> void:
	if equipment_filter_open:
		for i in range(EquipmentModel.SLOTS.size() + 1):
			if equipment_filter_option_rect(i).has_point(pos):
				equipment_filter = i - 1
				equipment_page = 0
				equipment_selected = -1
				transfer_pending = ""
				equipment_filter_open = false
				return
		equipment_filter_open = false
		if not Rect2(427, 106, 75, 30).has_point(pos): return
	if Rect2(28, 22, 120, 40).has_point(pos):
		close_equipment()
		return
	if auto_equip_rect().has_point(pos):
		auto_equip_action()
		return
	if equipment_origin == "shop":
		if Rect2(40, 100, 35, 30).has_point(pos):
			hero_index = posmod(hero_index - 1, HEROES.size())
			transfer_pending = ""
			return
		if Rect2(268, 100, 35, 30).has_point(pos):
			hero_index = (hero_index + 1) % HEROES.size()
			transfer_pending = ""
			return
	for i in range(EquipmentModel.SLOTS.size()):
		if worn_slot_rect(i).has_point(pos):
			selected_slot = EquipmentModel.SLOTS[i]
			var worn := equipment.equipped_item(HEROES[hero_index].name, selected_slot)
			equipment_selected = equipment.inventory.find(worn) if not worn.is_empty() else -1
			transfer_pending = ""
			return
	if Rect2(427, 106, 75, 30).has_point(pos):
		equipment_filter_open = not equipment_filter_open
		return
	if Rect2(511, 106, 75, 30).has_point(pos):
		equipment_sort = (equipment_sort + 1) % 3
		equipment_page = 0
		equipment_selected = -1
		transfer_pending = ""
		return
	var visible := equipment_visible_indices()
	for cell in range(16):
		var position := equipment_page * 16 + cell
		if position < visible.size() and inventory_cell_rect(cell).has_point(pos):
			equipment_selected = visible[position]
			selected_slot = equipment.inventory[equipment_selected].slot
			transfer_pending = ""
			return
	if Rect2(326, 500, 54, 35).has_point(pos):
		equipment_page = maxi(0, equipment_page - 1)
		return
	if Rect2(536, 500, 54, 35).has_point(pos):
		equipment_page = mini(maxi(0, ceili(float(visible.size()) / 16.0) - 1), equipment_page + 1)
		return
	if Rect2(640, 440, 265, 46).has_point(pos) and equipment_selected >= 0 and equipment_selected < equipment.inventory.size():
		equip_action(equipment.inventory[equipment_selected])
		return
	if Rect2(640, 495, 265, 40).has_point(pos):
		unequip_action()

func equipment_filter_option_rect(index: int) -> Rect2:
	return Rect2(427, 138 + index * 30, 110, 30)

func handle_equipment_right_click(pos: Vector2) -> void:
	if equipment_filter_open:
		equipment_filter_open = false
		return
	var visible := equipment_visible_indices()
	for cell in range(16):
		var position := equipment_page * 16 + cell
		if position >= visible.size() or not inventory_cell_rect(cell).has_point(pos): continue
		var index: int = visible[position]
		var item: Dictionary = equipment.inventory[index]
		if equipment_selected != index: transfer_pending = ""
		equipment_selected = index
		selected_slot = item.slot
		if equipment.equipped_by(item.id) == HEROES[hero_index].name:
			show_notice("已穿戴 %s" % item.name)
		else:
			equip_action(item)
		return

func draw_equipment_screen() -> void:
	draw_texture_rect(EQUIPMENT_BACKGROUND, Rect2(0, 0, 960, 640), false)
	draw_rect(Rect2(0, 0, 960, 640), Color("09192254"))
	draw_rect(Rect2(0, 0, 960, 72), Color("10232bd9"))
	draw_line(Vector2(0, 71), Vector2(960, 71), Color("6e897077"), 1)
	action_button(Rect2(28, 22, 120, 40), "‹  返回")
	label(Vector2(175, 49), "装备仓库", 24, Color("f5d88e"))
	action_button(auto_equip_rect(), "一键穿戴", "primary", 15)
	var hero: String = HEROES[hero_index].name
	# Character and the five actual equipment slots.
	draw_equipment_panel(Rect2(25, 85, 285, 475))
	label_centered(167.5, 123, hero + " 的装备", 18, Color("f2e5c8"))
	if equipment_origin == "shop":
		action_button(Rect2(40, 100, 35, 30), "‹", "secondary", 16)
		action_button(Rect2(268, 100, 35, 30), "›", "secondary", 16)
	draw_circle(Vector2(165, 267), 75, Color("cdbd8529"))
	draw_arc(Vector2(165, 267), 75, 0, TAU, 48, Color("e4ce9855"), 1)
	draw_texture_rect(HERO_ART[hero_index], Rect2(105, 166, 120, 200), false)
	for i in range(EquipmentModel.SLOTS.size()):
		var slot: String = EquipmentModel.SLOTS[i]
		var item := equipment.equipped_item(hero, slot)
		var rect := worn_slot_rect(i)
		draw_gear_cell(rect, item, slot, selected_slot == slot, not item.is_empty())
		label_centered(rect.get_center().x, rect.end.y + 17, EquipmentModel.SLOT_NAMES[slot], 12, Color("c3d0c8"))
	var totals: Dictionary = equipment.totals(hero)
	label(Vector2(42, 504), "攻击 +%d    生命 +%d" % [totals.attack, totals.health], 13, Color("dbe4d3"))
	label(Vector2(42, 529), "拾取 +%d" % totals.pickup, 13, Color("dbe4d3"))
	# Four by four inventory tiles, with quality-coloured borders.
	draw_equipment_panel(Rect2(315, 85, 287, 475))
	label(Vector2(328, 128), "背包  %d" % equipment.inventory.size(), 17, Color("f2e5c8"))
	action_button(Rect2(427, 106, 75, 30), "全部" if equipment_filter < 0 else EquipmentModel.SLOT_NAMES[EquipmentModel.SLOTS[equipment_filter]], "secondary", 13)
	draw_colored_polygon(PackedVector2Array([Vector2(490, 119), Vector2(496, 119), Vector2(493, 123)]), Color("dce9d8"))
	action_button(Rect2(511, 106, 75, 30), ["最新", "品质", "等级"][equipment_sort], "secondary", 13)
	var visible := equipment_visible_indices()
	for cell in range(16):
		var position := equipment_page * 16 + cell
		var rect := inventory_cell_rect(cell)
		if position < visible.size():
			var idx: int = visible[position]
			var item: Dictionary = equipment.inventory[idx]
			draw_gear_cell(rect, item, item.slot, idx == equipment_selected, not equipment.equipped_by(item.id).is_empty())
		else:
			draw_rect(rect, Color("152b31aa"))
			draw_rect(rect, Color("56756e88"), false, 1)
	if not equipment_filter_open:
		for cell in range(16):
			if equipment_page * 16 + cell < visible.size() and inventory_cell_rect(cell).has_point(get_global_mouse_position()):
				label(Vector2(328, 555), "右键穿戴", 12, Color("aabdaf"))
				break
	if visible.is_empty(): label_centered(458, 478, "暂无装备", 13, Color("aabdaf"))
	action_button(Rect2(326, 500, 54, 35), "‹", "secondary", 16, equipment_page > 0)
	action_button(Rect2(536, 500, 54, 35), "›", "secondary", 16, (equipment_page + 1) * 16 < visible.size())
	label_centered(458, 524, "%d / %d" % [equipment_page + 1, maxi(1, ceili(float(visible.size()) / 16.0))], 14)
	# The detail panel only describes the selected item and its actions.
	draw_equipment_panel(Rect2(610, 85, 325, 475))
	label(Vector2(630, 128), "装备详情", 18, Color("f2e5c8"))
	if equipment_selected >= 0 and equipment_selected < equipment.inventory.size():
		var item: Dictionary = equipment.inventory[equipment_selected]
		var tint := equipment_tint(int(item.quality))
		draw_gear_cell(Rect2(632, 150, 70, 74), item, item.slot, false, not equipment.equipped_by(item.id).is_empty())
		label(Vector2(718, 173), item.name, 19, tint)
		label(Vector2(718, 198), "%s · %s" % [EquipmentModel.RARITIES[int(item.quality)], EquipmentModel.SLOT_NAMES[item.slot]], 13, Color("c6d4c7"))
		var owner: String = equipment.equipped_by(item.id)
		label(Vector2(718, 219), "未穿戴" if owner.is_empty() else "%s 已穿戴" % owner, 12, Color("a9c5b0"))
		draw_line(Vector2(630, 241), Vector2(913, 241), Color("465d5a"), 1)
		var worn := equipment.equipped_item(hero, item.slot)
		var comparing_self: bool = worn.get("id", "") == item.id
		var y := 270
		for stat in EquipmentModel.STATS:
			var old_value: int = int(worn.get("stats", {}).get(stat, 0))
			var new_value: int = int(item.stats.get(stat, 0))
			if old_value == 0 and new_value == 0: continue
			var difference := new_value - old_value
			var stat_text: String = ("%s  +%d" % [EquipmentModel.STAT_NAMES[stat], new_value]) if comparing_self else ("%s  %d → %d" % [EquipmentModel.STAT_NAMES[stat], old_value, new_value])
			label(Vector2(638, y), stat_text, 14, Color("dbe5d5"))
			if not comparing_self and difference != 0: label(Vector2(850, y), "%+d" % difference, 14, Color("a6d7a9") if difference > 0 else Color("e9a49a"))
			y += 26
		if not comparing_self: label(Vector2(638, 361), "当前：" + ("空" if worn.is_empty() else worn.name + " +%d" % int(worn.get("upgrade", 0))), 13, Color("a8bca9"))
		action_button(Rect2(640, 440, 265, 46), "再次确认转移" if transfer_pending == item.id else ("已穿戴" if owner == hero else ("穿戴" if worn.is_empty() else "更换装备")), "primary", 16, owner != hero)
	else:
		label(Vector2(638, 180), "选择装备查看属性", 15, Color("b8cbbb"))
	action_button(Rect2(640, 495, 265, 40), "卸下选中部位", "secondary", 15, not equipment.equipped_item(hero, selected_slot).is_empty())
	if notice_time > 0:
		draw_rect(Rect2(0, 580, 960, 60), Color("101820"))
		label(Vector2(28, 617), notice, 14, Color("f5d88e"))
	if equipment_filter_open:
		for i in range(EquipmentModel.SLOTS.size() + 1):
			var option := equipment_filter_option_rect(i)
			draw_rect(option, Color("587463") if equipment_filter == i - 1 else Color("304842"))
			draw_rect(option, Color("789887"), false, 1)
			label(option.position + Vector2(9, 20), "全部部位" if i == 0 else EquipmentModel.SLOT_NAMES[EquipmentModel.SLOTS[i - 1]], 13, Color("e8ebd9"))
	elif auto_equip_rect().has_point(get_global_mouse_position()):
		var hint := Rect2(397, 67, 288, 28)
		draw_rect(hint, Color("10232bf5"))
		draw_rect(hint, Color("9fa98b"), false, 1)
		label_centered(hint.get_center().x, 86, "攻击与生命 ×4  ·  拾取 ×1", 12, Color("ecdec0"))

