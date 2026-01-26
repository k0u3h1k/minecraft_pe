# Architect NPC Behavior Pack - Follow Logic Controller
# Handles the logic for NPCs following players who hold emeralds

# Find nearest NPC to player holding emerald
execute as @a[tag=holding_emerald] at @s run execute as @e[tag=architect_npc,limit=1,sort=nearest] at @s run function architect:assign_follower

# Mark player as having a following NPC
tag @a[tag=holding_emerald] add has_following_npc

# Check distance between player and following NPC
execute as @a[tag=has_following_npc] at @s run execute as @e[tag=architect_npc,tag=following,limit=1,sort=nearest] at @s run function architect:check_follow_distance

# Ensure only one NPC follows each player
execute as @a[tag=has_following_npc] at @s run tag @e[tag=architect_npc,tag=!nearest_npc] remove following

# Clear following tags from NPCs not assigned to current player
execute as @e[tag=architect_npc,tag=following] at @s unless entity @a[tag=has_following_npc,distance=..10] run tag @s remove following

# Reset following state if no players are holding emeralds
execute unless entity @a[tag=holding_emerald] run tag @e[tag=architect_npc] remove following