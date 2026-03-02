# Architect NPC Data Pack - Multiplayer Support
# Handles NPC ownership and player separation

# Track NPC ownership
execute as @e[tag=architect_npc] unless score @s architect_owner matches 0.. run scoreboard players operation @s architect_owner = @p architect_player

# Ensure NPCs don't follow players they don't belong to
execute as @e[tag=architect_npc] at @s unless entity @a[scores={architect_player=0..},distance=..50] run data merge entity @s {NoAI:1b}

# Clean up orphaned NPCs (owner offline)
execute as @e[tag=architect_npc] at @s unless entity @a[distance=..200] run data merge entity @s {PersistenceRequired:1b}
