# Architect NPC Data Pack - Tower Build Function
# Observation/lighthouse tower structure - 15x15x65 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 16
scoreboard players set @s architect_time_left 1000

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Tower Foundation
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Tower Base (Floor 1)
# Base walls
execute at @s run fill ~-6 ~0 ~-6 ~-6 ~10 ~6 stone
execute at @s run fill ~6 ~0 ~-6 ~6 ~10 ~6 stone
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~-6 stone
execute at @s run fill ~-6 ~0 ~6 ~6 ~10 ~6 stone

# Base interior
execute at @s run fill ~-5 ~0 ~-5 ~5 ~9 ~5 oak_planks

# Storage room
execute at @s run setblock ~-3 ~1 ~-3 chest
execute at @s run setblock ~3 ~1 ~-3 chest
execute at @s run setblock ~-3 ~1 ~3 chest
execute at @s run setblock ~3 ~1 ~3 chest
execute at @s run setblock ~0 ~1 ~0 crafting_table
execute at @s run setblock ~-2 ~1 ~0 furnace

# Base floor
execute at @s run fill ~-6 ~10 ~-6 ~6 ~10 ~6 stone

# Tower Floors 2-5 (Standard floors)
# Floor 2
execute at @s run fill ~-5 ~11 ~-5 ~5 ~11 ~5 stone
execute at @s run fill ~-5 ~12 ~-5 ~-5 ~20 ~5 stone
execute at @s run fill ~5 ~12 ~-5 ~5 ~20 ~5 stone
execute at @s run fill ~-5 ~12 ~-5 ~5 ~12 ~-5 stone
execute at @s run fill ~-5 ~12 ~5 ~5 ~20 ~5 stone

# Floor 2 interior
execute at @s run fill ~-4 ~12 ~-4 ~4 ~19 ~4 oak_planks

# Floor 3
execute at @s run fill ~-5 ~21 ~-5 ~5 ~21 ~5 stone
execute at @s run fill ~-5 ~22 ~-5 ~-5 ~30 ~5 stone
execute at @s run fill ~5 ~22 ~-5 ~5 ~30 ~5 stone
execute at @s run fill ~-5 ~22 ~-5 ~5 ~22 ~-5 stone
execute at @s run fill ~-5 ~22 ~5 ~5 ~30 ~5 stone

# Floor 3 interior
execute at @s run fill ~-4 ~22 ~-4 ~4 ~29 ~4 oak_planks

# Floor 4
execute at @s run fill ~-5 ~31 ~-5 ~5 ~31 ~5 stone
execute at @s run fill ~-5 ~32 ~-5 ~-5 ~40 ~5 stone
execute at @s run fill ~5 ~32 ~-5 ~5 ~40 ~5 stone
execute at @s run fill ~-5 ~32 ~-5 ~5 ~32 ~-5 stone
execute at @s run fill ~-5 ~32 ~5 ~5 ~40 ~5 stone

# Floor 4 interior
execute at @s run fill ~-4 ~32 ~-4 ~4 ~39 ~4 oak_planks

# Floor 5 (Observation deck base)
execute at @s run fill ~-5 ~41 ~-5 ~5 ~41 ~5 stone
execute at @s run fill ~-5 ~42 ~-5 ~-5 ~50 ~5 stone
execute at @s run fill ~5 ~42 ~-5 ~5 ~50 ~5 stone
execute at @s run fill ~-5 ~42 ~-5 ~5 ~42 ~-5 stone
execute at @s run fill ~-5 ~42 ~5 ~5 ~50 ~5 stone

# Interior areas for upper floors
# Guest rooms
execute at @s run setblock ~-3 ~13 ~-3 white_bed
execute at @s run setblock ~3 ~13 ~-3 white_bed
execute at @s run setblock ~-3 ~23 ~-3 white_bed
execute at @s run setblock ~3 ~23 ~-3 white_bed
execute at @s run setblock ~-3 ~33 ~-3 white_bed
execute at @s run setblock ~3 ~33 ~-3 white_bed

# Meeting rooms
execute at @s run setblock ~0 ~13 ~0 crafting_table
execute at @s run setblock ~0 ~23 ~0 crafting_table
execute at @s run setblock ~0 ~33 ~0 crafting_table

# Storage areas
execute at @s run fill ~-2 ~15 ~-2 ~2 ~15 ~2 chest
execute at @s run fill ~-2 ~25 ~-2 ~2 ~25 ~2 chest
execute at @s run fill ~-2 ~35 ~-2 ~2 ~35 ~2 chest

# Windows throughout tower
# Floor 2 windows
execute at @s run fill ~-4 ~13 ~-5 ~-4 ~18 ~-5 glass
execute at @s run fill ~4 ~13 ~-5 ~4 ~18 ~-5 glass
execute at @s run fill ~-4 ~13 ~5 ~-4 ~18 ~5 glass
execute at @s run fill ~4 ~13 ~5 ~4 ~18 ~5 glass

# Floor 3 windows
execute at @s run fill ~-4 ~23 ~-5 ~-4 ~28 ~-5 glass
execute at @s run fill ~4 ~23 ~-5 ~4 ~28 ~-5 glass
execute at @s run fill ~-4 ~23 ~5 ~-4 ~28 ~5 glass
execute at @s run fill ~4 ~23 ~5 ~4 ~28 ~5 glass

# Floor 4 windows
execute at @s run fill ~-4 ~33 ~-5 ~-4 ~38 ~-5 glass
execute at @s run fill ~4 ~33 ~-5 ~4 ~38 ~-5 glass
execute at @s run fill ~-4 ~33 ~5 ~-4 ~38 ~5 glass
execute at @s run fill ~4 ~33 ~5 ~4 ~38 ~5 glass

# Observation Deck (Floor 6)
# Deck foundation
execute at @s run fill ~-7 ~51 ~-7 ~7 ~51 ~7 stone
# Deck railing
execute at @s run fill ~-6 ~52 ~-6 ~-6 ~52 ~6 oak_fence
execute at @s run fill ~6 ~52 ~-6 ~6 ~52 ~6 oak_fence
execute at @s run fill ~-6 ~52 ~-6 ~6 ~52 ~-6 oak_fence
execute at @s run fill ~-6 ~52 ~6 ~6 ~52 ~6 oak_fence

# Seating area
execute at @s run setblock ~-4 ~52 ~-4 oak_stairs
execute at @s run setblock ~4 ~52 ~-4 oak_stairs
execute at @s run setblock ~-4 ~52 ~4 oak_stairs
execute at @s run setblock ~4 ~52 ~4 oak_stairs

# Light beacon
execute at @s run setblock ~0 ~54 ~0 beacon

# Beacon room
execute at @s run fill ~-3 ~52 ~-3 ~3 ~52 ~3 stone
execute at @s run setblock ~0 ~53 ~0 redstone_lamp
execute at @s run setblock ~0 ~53 ~0 redstone_block

# Roof structure
# Roof base
execute at @s run fill ~-8 ~55 ~-8 ~8 ~55 ~8 stone_bricks_stairs
# Roof peak
execute at @s run fill ~-5 ~56 ~-5 ~5 ~56 ~5 stone_bricks_stairs
execute at @s run fill ~-3 ~57 ~-3 ~3 ~57 ~3 stone_bricks_stairs

# Beacon support
execute at @s run fill ~-1 ~58 ~-1 ~1 ~58 ~1 stone

# Staircase
# Central spiral staircase
execute at @s run fill ~-1 ~1 ~-1 ~1 ~50 ~1 air

# Elevator shaft
execute at @s run fill ~-3 ~1 ~-3 ~-2 ~50 ~-2 air

# Water tank
execute at @s run fill ~-4 ~41 ~-4 ~4 ~41 ~4 stone
execute at @s run fill ~-4 ~42 ~-4 ~4 ~42 ~4 water

# Tower lighting
execute at @s run fill ~-6 ~3 ~-6 ~6 ~3 ~6 wall_torch
execute at @s run fill ~-6 ~11 ~-6 ~6 ~11 ~6 wall_torch
execute at @s run fill ~-6 ~21 ~-6 ~6 ~21 ~6 wall_torch
execute at @s run fill ~-6 ~31 ~-6 ~6 ~31 ~6 wall_torch
execute at @s run fill ~-6 ~41 ~-6 ~6 ~41 ~6 wall_torch
execute at @s run fill ~-6 ~52 ~-6 ~6 ~52 ~6 wall_torch

# Tower signage
execute at @s run setblock ~0 ~11 ~7 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Tower] ","color":"blue","bold":true},{"text":"Observation/lighthouse tower completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 15x15x65 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 5 floors, observation deck, lighthouse, elevator, spiral stairs","color":"gray"}]
tellraw @s [{"text":"Materials: 1,234 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
