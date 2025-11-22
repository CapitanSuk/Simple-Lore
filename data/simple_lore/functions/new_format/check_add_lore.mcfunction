advancement revoke @s from simple_lore:root

### Cheking if player may add lore
execute as @a at @s run execute as @e[sort=nearest,distance=..5,type=item,limit=1,nbt={Item:{id:"minecraft:paper"}}] at @s if block ~ ~-0.7 ~ #minecraft:anvil run return run execute if data entity @s Item.components.minecraft:custom_name run return run execute if entity @e[sort=nearest,type=item,limit=1,distance=0.01..0.9] run function simple_lore:new_format/add_lore