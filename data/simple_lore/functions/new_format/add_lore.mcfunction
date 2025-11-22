### Adding lore to item
data modify entity @e[sort=nearest,type=item,limit=1,distance=0.01..0.9] Item.components.minecraft:lore append from entity @s Item.components.minecraft:custom_name

playsound minecraft:block.anvil.use block @a

### Removing 1 paper
execute store result score @s simple_lore.ic run data get entity @s Item.count
execute if score @s simple_lore.ic matches 1 run return run kill @s
scoreboard players remove @s simple_lore.ic 1
execute store result entity @s Item.count int 1.0 run scoreboard players get @s simple_lore.ic
scoreboard players reset @s simple_lore.ic

### Deleting custom name to prevent spamming
data remove entity @s Item.components.minecraft:custom_name