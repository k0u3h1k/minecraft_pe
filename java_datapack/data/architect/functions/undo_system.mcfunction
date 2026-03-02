# Architect NPC Data Pack - Undo System
# Provides rollback functionality for builds and terrain changes

# Save current build location for undo
execute as @a[tag=save_undo_point] at @s run function architect:save_undo_coordinates

# Undo last terrain clear operation
execute as @a[tag=undo_terrain] at @s run function architect:restore_terrain_snapshot

# Undo last structure build
execute as @a[tag=undo_structure] at @s run function architect:restore_structure_area

# Rollback to specific point
execute as @a[tag=rollback_point] at @s run function architect:execute_rollback

# Manual restoration of build area
execute as @a[tag=manual_restore] at @s run function architect:manual_area_restoration

# Clear undo history
execute as @a[tag=clear_undo] at @s run function architect:clear_undo_history

# Notify player
execute as @a[tag=undo_requested] run tellraw @s [{"text":"[Architect NPC] ","color":"green","bold":true},{"text":"Undo functionality is managed through build history.","color":"white"}]
execute as @a[tag=undo_requested] run tag @s remove undo_requested
