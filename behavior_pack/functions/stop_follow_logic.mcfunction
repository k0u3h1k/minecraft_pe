# Architect NPC Behavior Pack - Stop Follow Logic
# Handles NPCs stopping when players drop emeralds

# Check if player was holding emerald but no longer is
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run function architect:origin_point_logic

# Remove following tags from NPCs when player stops holding emerald
execute as @a[tag=!holding_emerald] at @s run tag @e[tag=architect_npc,tag=following] remove following

# Clear NPC ownership when stopping follow
execute as @e[tag=architect_npc,tag=!following] at @s run scoreboard players set @s architect_status 0

# Reset NPC animation variant
execute as @e[tag=architect_npc,tag=!following,tag=!building,tag=!working] at @s run variant @s 0

# Clear player's following state
execute as @a[tag=!holding_emerald] at @s run tag @s remove has_following_npc