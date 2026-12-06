--- The stun baton: a melee weapon item that gives the weapon_stunstick weapon when equipped.

ITEM:base_off 'weapon'
ITEM.name = 'item.stunstick.print_name'
ITEM.print_name = 'item.stunstick.print_name'
ITEM.description = 'item.stunstick.description'
ITEM.rarity = 'uncommon'
ITEM.weight = 1.25
ITEM.weapon_class = 'weapon_stunstick'
ITEM.equip_slot = 'weapon.category.melee'
ITEM.weapon_type = WEAPON_MELEE
ITEM.effective_distance = (2):m()
ITEM.turns = 2
ITEM.model = 'models/weapons/w_stunbaton.mdl'
ITEM.width = 1
ITEM.height = 2
ITEM.icon_data = {
  origin = Vector(-18.6, 0.81, 199.13),
  angles = Angle(95.2, 177.76, 0),
  fov    = 3.72
}
