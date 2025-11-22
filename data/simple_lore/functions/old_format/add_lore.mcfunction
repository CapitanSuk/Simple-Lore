### Adding lore to item
data modify entity @e[sort=nearest,type=item,limit=1,distance=0.01..0.9] Item.tag.display.Lore append from entity @s Item.tag.display.Name

playsound minecraft:block.anvil.use block @a

### Removing 1 paper
execute store result score @s simple_lore.ic run data get entity @s Item.Count
execute if score @s simple_lore.ic matches 1 run kill @s
scoreboard players remove @s simple_lore.ic 1
execute store result entity @s Item.Count byte 1.0 run scoreboard players get @s simple_lore.ic

### Deleting custom name to prevent spamming
### Checking for Lore tag
execute store success score @s simple_lore.ic run data get entity @s Item.tag.display.Lore
### If it has Lore, then remove only Name
execute if score @s simple_lore.ic matches 1 run data remove entity @s Item.tag.display.Name
### If it hasn't Lore, then remove tag.display and tag.RepairCost
execute if score @s simple_lore.ic matches 0 run function simple_lore:old_format/remove_tags

scoreboard players reset @s simple_lore.ic