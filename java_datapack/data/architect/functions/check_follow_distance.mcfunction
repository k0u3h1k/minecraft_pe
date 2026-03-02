# Architect NPC Data Pack - Check Follow Distance
# Ensures NPC stays within reasonable distance of player

# If NPC is too far from player (more than 20 blocks), stop following
execute unless entity @a[tag=holding_emerald,distance=..20] run tag @s remove following

# If NPC is very far, teleport closer
execute unless entity @a[tag=holding_emerald,distance=..30] at @a[tag=holding_emerald,limit=1,sort=nearest] run tp @s ^ ^ ^3
