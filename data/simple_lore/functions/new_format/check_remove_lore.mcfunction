advancement revoke @s from simple_lore:root

### Cheking if player may remove lore
execute as @a at @s run execute as @e[sort=nearest,type=item,limit=1,distance=..5] at @s if block ~ ~-0.7 ~ minecraft:grindstone run return run execute if data entity @s Item.components.minecraft:lore run function simple_lore:new_format/remove_lore