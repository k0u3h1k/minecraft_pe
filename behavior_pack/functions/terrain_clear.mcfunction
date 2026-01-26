# Architect NPC Behavior Pack - Terrain Clearing System
# Prepares build site by clearing terrain and setting foundation

# Save current terrain state for undo functionality
execute as @a[tag=starting_terrain_clear] at @s run function architect:save_terrain_snapshot

# Clear rectangular area for building (30x30 max for performance)
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 air

# Remove water and lava from build area
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 water 0 replace
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~10 ~15 lava 0 replace

# Set foundation layer (stone or depending on biome)
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~-1 ~-15 ~15 ~-1 ~15 stone

# Clear vegetation and organic matter
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air 0 replace grass
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air 0 replace tall_grass
execute as @a[tag=starting_terrain_clear] at @s run fill ~-15 ~0 ~-15 ~15 ~8 ~15 air 0 replace flowers

# Preserve natural water features if requested
execute as @a[tag=preserve_water] at @s run function architect:preserve_water_features

# Check for underground ores/valuables (warning system)
execute as @a[tag=starting_terrain_clear] at @s run function architect:check_for_valuables

# Set build area markers for visual reference
execute as @a[tag=starting_terrain_clear] at @s run setblock ~-15 ~0 ~-15 glowstone
execute as @a[tag=starting_terrain_clear] at @s run setblock ~15 ~0 ~15 glowstone  
execute as @a[tag=starting_terrain_clear] at @s run setblock ~-15 ~0 ~15 glowstone
execute as @a[tag=starting_terrain_clear] at @s run setblock ~15 ~0 ~-15 glowstone

# Clear building tags
tag @a remove starting_terrain_clear
tag @a remove preserve_water

# Announce terrain clearing complete
tellraw @a[tag=architect_player] {"rawtext":[{"text":"§a§l[Terrain]§r §7Build site prepared successfully"}]}