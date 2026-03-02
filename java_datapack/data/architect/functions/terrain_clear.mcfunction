# Architect NPC Data Pack - Terrain Clearing System
# Prepares build site by clearing terrain and setting foundation

# Save current terrain state for undo functionality
execute as @a[tag=starting_terrain_clear] at @s run function architect:save_terrain_snapshot

# Clear rectangular area for building (30x30 max for performance)
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 air

# Remove water and lava from build area
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 air replace water
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 air replace lava

# Set foundation layer (stone)
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~-1 ~15 stone

# Clear vegetation and organic matter
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air replace grass
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air replace tall_grass
execute at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air replace #minecraft:flowers

# Set build area markers for visual reference
execute as @a[tag=starting_terrain_clear] at @s run setblock ~-15 ~0 ~-15 glowstone
execute as @a[tag=starting_terrain_clear] at @s run setblock ~15 ~0 ~15 glowstone  
execute as @a[tag=starting_terrain_clear] at @s run setblock ~-15 ~0 ~15 glowstone
execute as @a[tag=starting_terrain_clear] at @s run setblock ~15 ~0 ~-15 glowstone

# Clear building tags
tag @a remove starting_terrain_clear
tag @a remove preserve_water

# Announce terrain clearing complete
tellraw @a [{"text":"[Terrain] ","color":"green","bold":true},{"text":"Build site prepared successfully","color":"gray"}]
