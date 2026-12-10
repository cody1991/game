extends RefCounted

const SLOTS := ["weapon", "head", "body", "feet", "accessory"]
const SLOT_NAMES := {"weapon": "武器", "head": "头部", "body": "身体", "feet": "脚部", "accessory": "饰品"}
const ITEM_NAMES := {"weapon": "拾荒短杖", "head": "旅人帽", "body": "探险外套", "feet": "轻便靴", "accessory": "旧铜护符"}
const RARITIES := ["普通", "精良", "稀有"]
const STATS := ["attack", "health", "pickup"]
const STAT_NAMES := {"attack": "攻击", "health": "生命上限", "pickup": "拾取范围"}
const MAIN_STATS := {"weapon": "attack", "head": "health", "body": "health", "feet": "pickup", "accessory": "pickup"}
var inventory: Array = []
var loadouts: Dictionary = {}
var next_id := 1
var shards := 0
var crystals := 0
var pending: Dictionary = {}

func generate(rng: RandomNumberGenerator, elapsed: float, kind: String) -> Dictionary:
	var level := clampi(1 + int(elapsed / 75.0), 1, 10)
	var roll := rng.randf()
	var quality := 0
	if kind == "boss": quality = 2 if roll < 0.35 else 1
	elif kind == "mini": quality = 2 if roll < 0.15 else (1 if roll < 0.70 else 0)
	else: quality = 2 if roll < 0.05 else (1 if roll < 0.30 else 0)
	var slot: String = SLOTS[rng.randi_range(0, SLOTS.size() - 1)]
	var main: String = MAIN_STATS[slot]
	var values := {}
	values[main] = maxi(1, 1 + int((level - 1) / 3))
	var pool: Array = STATS.duplicate()
	pool.erase(main)
	for i in range(quality):
		var pick: int = rng.randi_range(0, pool.size() - 1)
		var stat: String = pool[pick]
		pool.remove_at(pick)
		values[stat] = 4 if stat == "pickup" else 1
	if main == "pickup": values[main] *= 4
	var id := "item_%d" % next_id
	next_id += 1
	return {"id": id, "name": ITEM_NAMES[slot], "slot": slot, "level": level, "quality": quality, "stats": values, "upgrade": 0, "locked": false}

func equipped_by(item_id: String) -> String:
	for hero in loadouts:
		var slots: Dictionary = loadouts[hero]
		for slot in slots:
			if slots[slot] == item_id: return hero
	return ""

func item_by_id(item_id: String) -> Dictionary:
	for item in inventory:
		if item.get("id", "") == item_id: return item
	return {}

func equipped_item(hero: String, slot: String) -> Dictionary:
	return item_by_id(loadouts.get(hero, {}).get(slot, ""))

func recommend_items(hero: String) -> Dictionary:
	# Attack and health are measured in points; pickup values are generated in steps of four.
	var result := {}
	for item in inventory:
		var owner := equipped_by(item.id)
		if not owner.is_empty() and owner != hero: continue
		var slot: String = item.slot
		var current: Dictionary = result.get(slot, {})
		if current.is_empty() or _better_recommendation(item, current, hero): result[slot] = item
	return result

func _better_recommendation(candidate: Dictionary, current: Dictionary, hero: String) -> bool:
	var candidate_stats: Dictionary = candidate.stats
	var current_stats: Dictionary = current.stats
	var candidate_score := 4 * int(candidate_stats.get("attack", 0)) + 4 * int(candidate_stats.get("health", 0)) + int(candidate_stats.get("pickup", 0))
	var current_score := 4 * int(current_stats.get("attack", 0)) + 4 * int(current_stats.get("health", 0)) + int(current_stats.get("pickup", 0))
	if candidate_score != current_score: return candidate_score > current_score
	var candidate_worn := equipped_by(candidate.id) == hero
	var current_worn := equipped_by(current.id) == hero
	if candidate_worn != current_worn: return candidate_worn
	if int(candidate.quality) != int(current.quality): return int(candidate.quality) > int(current.quality)
	if int(candidate.level) != int(current.level): return int(candidate.level) > int(current.level)
	return int(candidate.get("upgrade", 0)) > int(current.get("upgrade", 0))

func equip(hero: String, item: Dictionary) -> void:
	var item_id: String = item.id
	for owner in loadouts:
		var slots: Dictionary = loadouts[owner]
		for slot in slots.keys():
			if slots[slot] == item_id: slots.erase(slot)
	if not loadouts.has(hero): loadouts[hero] = {}
	loadouts[hero][item.slot] = item_id

func unequip(hero: String, slot: String) -> void:
	if loadouts.has(hero): loadouts[hero].erase(slot)

func totals(hero: String) -> Dictionary:
	var result := {"attack": 0, "health": 0, "pickup": 0}
	for slot in loadouts.get(hero, {}):
		var item := equipped_item(hero, slot)
		for stat in item.get("stats", {}):
			if result.has(stat): result[stat] += int(item.stats[stat])
	return result

func serialize() -> Dictionary:
	return {"inventory": inventory, "loadouts": loadouts, "next_id": next_id, "shards": shards, "crystals": crystals, "pending": pending}

func restore(data: Dictionary) -> void:
	inventory.clear()
	loadouts.clear()
	var seen := {}
	for item in data.get("inventory", []):
		if not item is Dictionary: continue
		var id: String = str(item.get("id", ""))
		if id.is_empty() or seen.has(id) or not SLOTS.has(item.get("slot", "")) or not item.get("stats", {}) is Dictionary: continue
		if not item.has("name") or not item.has("level") or not item.has("quality"): continue
		item.quality = clampi(int(item.quality), 0, 2)
		item.level = clampi(int(item.level), 1, 10)
		seen[id] = true
		inventory.append(item)
	var raw = data.get("loadouts", {})
	var claimed := {}
	if raw is Dictionary:
		for hero in raw:
			if not raw[hero] is Dictionary: continue
			loadouts[hero] = {}
			for slot in raw[hero]:
				var id: String = str(raw[hero][slot])
				var item := item_by_id(id)
				if not item.is_empty() and item.slot == slot and not claimed.has(id):
					loadouts[hero][slot] = id
					claimed[id] = true
	shards = maxi(0, int(data.get("shards", 0)))
	crystals = maxi(0, int(data.get("crystals", 0)))
	var raw_pending = data.get("pending", {})
	pending = raw_pending if raw_pending is Dictionary else {}
	next_id = maxi(1, int(data.get("next_id", 1)))
	for item in inventory:
		var id: String = item.id
		if id.begins_with("item_") and id.substr(5).is_valid_int(): next_id = maxi(next_id, int(id.substr(5)) + 1)

static func valid_save(data: Dictionary) -> bool:
	var items = data.get("inventory", [])
	var worn = data.get("loadouts", {})
	var pending_data = data.get("pending", {})
	if not items is Array or not worn is Dictionary or not pending_data is Dictionary: return false
	var ids := {}
	for item in items:
		if not item is Dictionary: return false
		var id: String = str(item.get("id", ""))
		if id.is_empty() or ids.has(id) or not SLOTS.has(item.get("slot", "")) or not item.get("stats", null) is Dictionary: return false
		if not item.has("name") or not item.has("level") or not item.has("quality"): return false
		if int(item.quality) < 0 or int(item.quality) >= RARITIES.size(): return false
		var stats: Dictionary = item.stats
		if not stats.has(MAIN_STATS[item.slot]): return false
		for stat in stats:
			if not STATS.has(stat) or (not stats[stat] is int and not stats[stat] is float) or int(stats[stat]) < 0: return false
		ids[id] = item
	var claimed := {}
	for hero in worn:
		if not worn[hero] is Dictionary: return false
		for slot in worn[hero]:
			var id: String = str(worn[hero][slot])
			if not ids.has(id) or claimed.has(id) or not SLOTS.has(slot) or ids[id].slot != slot: return false
			claimed[id] = true
	if not pending_data.is_empty():
		var item_id := str(pending_data.get("item_id", ""))
		var old_stat := str(pending_data.get("old_stat", ""))
		var new_stat := str(pending_data.get("new_stat", ""))
		if not ids.has(item_id) or not STATS.has(old_stat) or not STATS.has(new_stat) or not ids[item_id].stats.has(old_stat): return false
		if old_stat == MAIN_STATS[ids[item_id].slot] or new_stat == MAIN_STATS[ids[item_id].slot]: return false
		if new_stat != old_stat and ids[item_id].stats.has(new_stat): return false
		if not pending_data.has("new_value") or int(pending_data.new_value) < 1: return false
	return true
