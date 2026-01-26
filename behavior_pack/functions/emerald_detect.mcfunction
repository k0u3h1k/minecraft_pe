# Architect NPC Behavior Pack - Emerald Detection & Following System
# Detects when players hold emeralds and makes NPCs follow them

# Get player's mainhand item and check for emeralds
execute as @a[hasitem=slot.weapon.mainhand 1:emerald] at @s run tag @s add holding_emerald
execute as @a[tag=!holding_emerald] at @s run tag @s remove holding_emerald

# For players holding emeralds, find nearest NPC and make it follow
execute as @a[tag=holding_emerald] at @s run function architect:follow_logic

# Remove emerald detection from players not holding emeralds
execute as @a[tag=!holding_emerald] at @s run function architect:stop_follow_logic

# Handle NPC positioning when following
execute as @e[tag=architect_npc,tag=following] at @s run function architect:follow_positioning

# Set origin point when player stops following (drop emerald)
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run function architect:set_origin_point

# Update NPC variants for animation states
execute as @e[tag=architect_npc,tag=following] at @s run variant @s 1
execute as @e[tag=architect_npc,tag=!following,tag=!building,tag=!working] at @s run variant @s 0

# Track emerald holding state for origin point detection
tag @a[tag=holding_emerald] add was_holding_emerald
tag @a[tag=!holding_emerald] remove was_holding_emerald