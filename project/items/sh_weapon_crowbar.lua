--- The crowbar: a melee weapon item that gives the weapon_crowbar weapon when equipped.

ITEM:base_off 'weapon'
ITEM.name = 'item.crowbar.print_name'
ITEM.print_name = 'item.crowbar.print_name'
ITEM.description = 'item.crowbar.description'
ITEM.rarity = 'uncommon'
ITEM.weight = 2
ITEM.weapon_class = 'weapon_crowbar'
ITEM.equip_slot = 'weapon.category.melee'
ITEM.weapon_type = WEAPON_MELEE
ITEM.effective_distance = (2):m()
ITEM.turns = 2
ITEM.model = 'models/weapons/w_crowbar.mdl'
ITEM.width = 5
ITEM.height = 1
ITEM.icon_data = {
  origin = Vector(0, 200, 0),
  angles = Angle(-0.43, 269.44, 0),
  fov    = 11.82
}
