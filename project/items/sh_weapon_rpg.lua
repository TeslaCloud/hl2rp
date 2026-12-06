--- The RPG: a heavy ranged weapon item that gives the weapon_rpg weapon when equipped; it holds
-- one rocket, loaded from a rocket item.

ITEM:base_off 'weapon'
ITEM.name = 'item.rpg.print_name'
ITEM.print_name = 'item.rpg.print_name'
ITEM.description = 'item.rpg.description'
ITEM.rarity = 'rare'
ITEM.weight = 6
ITEM.weapon_class = 'weapon_rpg'
ITEM.ammo = 'ammo_rocket'
ITEM.capacity = 1
ITEM.equip_slot = 'weapon.category.heavy'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (100):m()
ITEM.turns = 1
ITEM.model = 'models/weapons/w_rocket_launcher.mdl'
ITEM.width = 6
ITEM.height = 2
ITEM.icon_data = {
  origin = Vector(-0.29, -199.35, -16.11),
  angles = Angle(-5.26, 84.47, 0),
  fov    = 14.3
}
