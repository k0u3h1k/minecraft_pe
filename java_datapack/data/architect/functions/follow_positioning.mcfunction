# Architect NPC Data Pack - Follow Positioning
# Handles the actual movement/positioning of NPCs when following

# Teleport NPC to position behind player (within 3-5 blocks)
# This creates a smoother following effect than direct teleport
execute at @a[tag=holding_emerald,limit=1,sort=nearest] run tp @s ^ ^ ^-3

# Add visual indicator for following state
data merge entity @s {CustomNameVisible:1b}
