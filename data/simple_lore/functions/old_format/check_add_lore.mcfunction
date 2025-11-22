schedule function simple_lore:old_format/check_add_lore 1s

### Cheking if player may add lore
execute as @a at @s run execute as @e[sort=nearest,distance=..5,type=item,limit=1,nbt={Item:{id:"minecraft:paper"}}] at @s if block ~ ~-0.7 ~ #minecraft:anvil if data entity @s Item.tag.display.Name if entity @e[sort=nearest,type=item,limit=1,distance=0.01..0.9] run function simple_lore:old_format/add_lore