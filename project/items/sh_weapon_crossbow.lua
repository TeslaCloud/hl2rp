--- The crossbow: a heavy ranged weapon item that gives the weapon_crossbow weapon when equipped;
-- it holds one bolt, loaded from a bundle of crossbow bolts.

ITEM:base_off 'weapon'
ITEM.name = 'item.crossbow.print_name'
ITEM.print_name = 'item.crossbow.print_name'
ITEM.description = 'item.crossbow.description'
ITEM.rarity = 'rare'
ITEM.weight = 5
ITEM.weapon_class = 'weapon_crossbow'
ITEM.ammo = 'ammo_crossbow_bolt'
ITEM.capacity = 1
ITEM.reload_sound = 'Weapon_Crossbow.Reload'
ITEM.equip_slot = 'weapon.category.heavy'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (64):m()
ITEM.turns = 1
ITEM.model = 'models/weapons/w_crossbow.mdl'
ITEM.width = 6
ITEM.height = 4
ITEM.icon_data = {
  origin = Vector(6, 0.34, 179.51),
  angles = Angle(90.55, 269.57, 0),
  fov    = 15.9
}
