--- The pulse rifle: a primary ranged weapon item that gives the weapon_ar2 weapon when equipped,
-- fires the shots of the energy cell loaded into it and launches one dark energy cell loaded on its
-- own.

ITEM:base_off 'weapon'
ITEM.name = 'item.ar2.print_name'
ITEM.print_name = 'item.ar2.print_name'
ITEM.description = 'item.ar2.description'
ITEM.rarity = 'very_rare'
ITEM.weight = 4.5
ITEM.weapon_class = 'weapon_ar2'
ITEM.magazine = { 'magazine_energy_cell' }
ITEM.secondary_ammo = 'ammo_dark_energy_cell'
ITEM.reload_sound = 'Weapon_AR2.Reload'
ITEM.equip_slot = 'weapon.category.primary'
ITEM.weapon_type = WEAPON_RANGED
ITEM.effective_distance = (45):m()
ITEM.turns = 3
ITEM.model = 'models/weapons/w_irifle.mdl'
ITEM.width = 6
ITEM.height = 2
ITEM.icon_data = {
  origin = Vector(-200, -6, 2),
  angles = Angle(0, 0, 0),
  fov    = 11.94
}
