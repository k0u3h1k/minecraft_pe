# Architect NPC Data Pack - Emerald Detection & Following System
# Detects when players hold emeralds and makes NPCs follow them

# Get player's mainhand item and check for emeralds (Java 1.21+ syntax)
execute as @a if items entity @s weapon.mainhand minecraft:emerald run tag @s add holding_emerald
execute as @a unless items entity @s weapon.mainhand minecraft:emerald run tag @s remove holding_emerald

# For players holding emeralds, find nearest NPC and make it follow
execute as @a[tag=holding_emerald] at @s run function architect:follow_logic

# Remove emerald detection from players not holding emeralds
execute as @a[tag=!holding_emerald] at @s run function architect:stop_follow_logic

# Handle NPC positioning when following
execute as @e[tag=architect_npc,tag=following] at @s run function architect:follow_positioning

# Set origin point when player stops following (drop emerald)
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run function architect:set_origin_point

# Track emerald holding state for origin point detection
tag @a[tag=holding_emerald] add was_holding_emerald
tag @a[tag=!holding_emerald] remove was_holding_emerald
