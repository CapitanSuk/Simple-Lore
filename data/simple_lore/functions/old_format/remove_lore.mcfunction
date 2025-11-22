### Checking for Name tag
execute store success score @s simple_lore.ic run data get entity @s Item.tag.display.Name
### If it has Name, then remove only Lore
execute if score @s simple_lore.ic matches 1 run data remove entity @s Item.tag.display.Lore
### If it hasn't Name, then remove tag.display and tag.RepairCost
execute if score @s simple_lore.ic matches 0 run function simple_lore:old_format/remove_tags

playsound minecraft:block.grindstone.use block @a

scoreboard players reset @s simple_lore.ic