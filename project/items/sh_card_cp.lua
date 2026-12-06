--- The Civil Protection access card: it opens the combine doors and, in the card mode of a force
-- field, lets its carrier through. Its card tells everyone the unit number that it has been
-- given (see the `cca` faction).

ITEM.name = 'item.card_cp.print_name'
ITEM.description = 'item.card_cp.description'
ITEM.rarity = 'extraordinary'
ITEM.category = 'item.category.cards'
ITEM.model = 'models/gibs/metal_gib4.mdl'
ITEM.pocket_size = true
ITEM.visible_data = {
  unit_number = { text = 'item.card_cp.unit_number' }
}
