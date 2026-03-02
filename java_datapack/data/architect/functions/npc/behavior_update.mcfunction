# Architect NPC Data Pack - NPC Behavior Update
# Updates NPC states and animations

# Update name visibility based on state
execute if entity @s[tag=following] run data merge entity @s {CustomNameVisible:1b}
execute if entity @s[tag=!following,tag=!building,tag=!working] run data merge entity @s {CustomNameVisible:0b}

# Check if owner is online (despawn protection)
execute unless entity @a[distance=..100] run data merge entity @s {PersistenceRequired:1b}
