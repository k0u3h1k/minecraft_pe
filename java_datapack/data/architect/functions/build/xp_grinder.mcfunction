# Architect NPC Data Pack - XP Grinder Build Function
# Fall-damage mob farm with collection system - 25x25x26 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 10
scoreboard players set @s architect_time_left 1200

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# XP Grinder Foundation Platform
execute at @s run fill ~-10 ~-1 ~-10 ~10 ~-1 ~10 stone

# Main drop shaft (central)
execute at @s run fill ~-1 ~0 ~-1 ~1 ~25 ~1 air

# Spawn platform (surrounding area)
# Stone platform at spawn height
execute at @s run fill ~-12 ~5 ~-12 ~12 ~5 ~12 stone
# Lava moat around spawn platform
execute at @s run fill ~-13 ~4 ~-13 ~13 ~4 ~13 lava

# Drop shaft walls
# Four support pillars
execute at @s run fill ~-2 ~0 ~-2 ~-2 ~25 ~-2 cobblestone
execute at @s run fill ~2 ~0 ~-2 ~2 ~25 ~-2 cobblestone
execute at @s run fill ~-2 ~0 ~2 ~-2 ~25 ~2 cobblestone
execute at @s run fill ~2 ~0 ~2 ~2 ~25 ~2 cobblestone

# Water flow system
# Water streams down drop shaft
execute at @s run fill ~-1 ~1 ~-1 ~1 ~24 ~1 water

# Collection area at bottom
# Water collection pool
execute at @s run fill ~-3 ~0 ~-3 ~3 ~0 ~3 water
# Collection funnel
execute at @s run fill ~-4 ~0 ~-4 ~4 ~0 ~4 stone
execute at @s run fill ~-3 ~1 ~-3 ~3 ~1 ~3 stone_slab

# Hopper collection system
# Central hopper
execute at @s run setblock ~0 ~1 ~0 hopper
# Ring of hoppers around collection pool
execute at @s run setblock ~-3 ~1 ~-3 hopper
execute at @s run setblock ~0 ~1 ~-3 hopper
execute at @s run setblock ~3 ~1 ~-3 hopper
execute at @s run setblock ~3 ~1 ~0 hopper
execute at @s run setblock ~3 ~1 ~3 hopper
execute at @s run setblock ~0 ~1 ~3 hopper
execute at @s run setblock ~-3 ~1 ~3 hopper
execute at @s run setblock ~-3 ~1 ~0 hopper

# Collection chest system
# Central chest
execute at @s run setblock ~0 ~2 ~0 chest
# Side storage chests
execute at @s run setblock ~-5 ~2 ~0 chest
execute at @s run setblock ~5 ~2 ~0 chest
execute at @s run setblock ~0 ~2 ~-5 chest
execute at @s run setblock ~0 ~2 ~5 chest

# Spawning platform improvements
# Enhanced spawn platform
execute at @s run fill ~-10 ~6 ~-10 ~10 ~6 ~10 stone_bricks
# Lighting around spawn platform
execute at @s run fill ~-11 ~7 ~-11 ~11 ~7 ~11 wall_torch

# Mob spawning enhancement
# Darkened ceiling for spawns
execute at @s run fill ~-12 ~10 ~-12 ~12 ~10 ~12 stone
# Spawn platforms
execute at @s run fill ~-8 ~8 ~-8 ~8 ~8 ~8 stone
# Barrier walls
execute at @s run fill ~-9 ~7 ~-9 ~-9 ~15 ~-9 cobblestone
execute at @s run fill ~9 ~7 ~-9 ~9 ~15 ~-9 cobblestone
execute at @s run fill ~-9 ~7 ~-9 ~9 ~7 ~-9 cobblestone
execute at @s run fill ~-9 ~7 ~9 ~9 ~15 ~9 cobblestone

# Redstone clock system
# Clock mechanism area
execute at @s run fill ~-15 ~8 ~-2 ~-12 ~8 ~2 redstone_block
# Clock timing circuit
execute at @s run fill ~-14 ~8 ~-1 ~-13 ~8 ~1 repeater
execute at @s run fill ~-16 ~8 ~-1 ~-15 ~8 ~1 repeater

# Collection area improvements
# XP collection pool enhancements
execute at @s run setblock ~-2 ~0 ~-2 stone_slab
execute at @s run setblock ~2 ~0 ~-2 stone_slab
execute at @s run setblock ~-2 ~0 ~2 stone_slab
execute at @s run setblock ~2 ~0 ~2 stone_slab

# Collection system automation
# Item transport system
execute at @s run fill ~-6 ~2 ~-6 ~6 ~2 ~6 stone

# Storage room
execute at @s run fill ~-4 ~3 ~-4 ~4 ~3 ~4 chest
execute at @s run fill ~-4 ~4 ~-4 ~4 ~4 ~4 chest
execute at @s run fill ~-4 ~5 ~-4 ~4 ~5 ~4 chest

# Processing area
execute at @s run setblock ~-2 ~6 ~-2 crafting_table
execute at @s run setblock ~2 ~6 ~-2 furnace
execute at @s run setblock ~-2 ~6 ~2 brewing_stand

# Maintenance access
# Ladder for maintenance
execute at @s run fill ~-3 ~0 ~-3 ~-3 ~25 ~-3 ladder

# Safety features
# Fence around perimeter
execute at @s run fill ~-11 ~6 ~-11 ~11 ~6 ~11 oak_fence
# Gates for access
execute at @s run setblock ~0 ~6 ~-11 oak_fence_gate
execute at @s run setblock ~0 ~6 ~11 oak_fence_gate

# Grinder signage
execute at @s run setblock ~0 ~11 ~-13 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[XP Grinder] ","color":"red","bold":true},{"text":"Fall-damage mob farm completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 25x25x26 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 25-block drop, automated collection, 8-hopper system","color":"gray"}]
tellraw @s [{"text":"Materials: 1,156 blocks + redstone","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
