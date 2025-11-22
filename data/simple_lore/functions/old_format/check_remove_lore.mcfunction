schedule function simple_lore:old_format/check_remove_lore 1s

### Cheking if player may remove lore
execute as @a at @s run execute as @e[sort=nearest,type=item,limit=1,distance=..5] at @s if block ~ ~-0.7 ~ minecraft:grindstone if data entity @s Item.tag.display.Lore run function simple_lore:old_format/remove_lore