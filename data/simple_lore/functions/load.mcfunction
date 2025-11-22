### Creating a scoreboard for counting items in item entities
scoreboard objectives add simple_lore.ic dummy

### Creating a score for the message "DP is loaded"
execute store success score MessageCheck simple_lore.ic run scoreboard players get isMessageOn simple_lore.ic
execute if score MessageCheck simple_lore.ic matches 0 run scoreboard players set isMessageOn simple_lore.ic 1
scoreboard players reset MessageCheck simple_lore.ic

### Cleaning loop schedules
function simple_lore:schedule_clear

### Checking for older MC versions
execute if score MinecraftVersion VersionInfo matches 2..17 run function simple_lore:old_format/start

### Sending message that DP is loaded
execute if score isMessageOn simple_lore.ic matches 1 run schedule function simple_lore:message/message 1s