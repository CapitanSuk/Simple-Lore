### Checking for Enchantments tag
execute store success score @s simple_lore.ic run data get entity @s Item.tag.Enchantments
### If it hasn't Enchantments, then remove tag.RepairCost
execute if score @s simple_lore.ic matches 0 run data remove entity @s Item.tag.RepairCost
data remove entity @s Item.tag.display