# Architect NPC Data Pack - Stop Following Logic
# Handles stopping NPCs from following when player drops emerald

# Remove following tag from NPCs
execute as @a[tag=!holding_emerald] at @s run tag @e[tag=architect_npc,distance=..15] remove following

# Remove player tracking tags
tag @s remove has_following_npc
