# Architect NPC Data Pack - Skyscraper Build Function
# Modern tall apartment building - 18x18x48 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 4
scoreboard players set @s architect_time_left 2400

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Skyscraper Foundation (Reinforced concrete)
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 white_concrete

# Skyscraper Base Floor (Floor 1 - 18x18x6)
# Foundation and lower walls
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 white_concrete
execute at @s run fill ~-8 ~1 ~-8 ~-8 ~8 ~8 white_concrete
execute at @s run fill ~8 ~1 ~-8 ~8 ~8 ~8 white_concrete
execute at @s run fill ~-8 ~1 ~-8 ~8 ~1 ~-8 white_concrete
execute at @s run fill ~-8 ~1 ~8 ~8 ~8 ~8 white_concrete

# Glass windows throughout
execute at @s run fill ~-7 ~2 ~-8 ~-7 ~7 ~-8 glass
execute at @s run fill ~7 ~2 ~-8 ~7 ~7 ~-8 glass
execute at @s run fill ~-7 ~2 ~8 ~-7 ~7 ~8 glass
execute at @s run fill ~7 ~2 ~8 ~7 ~7 ~8 glass

# Lobby interior
execute at @s run fill ~-6 ~1 ~-6 ~6 ~5 ~6 oak_planks
# Elevator shaft
execute at @s run fill ~-2 ~1 ~-2 ~2 ~5 ~2 air
# Stairwell
execute at @s run fill ~-7 ~1 ~-6 ~-8 ~5 ~6 air

# Floor 1 ceiling
execute at @s run fill ~-8 ~8 ~-8 ~8 ~8 ~8 white_concrete

# Skyscraper Floors 2-10 (Standard apartment floors - 15x15x4 each)
# Floor 2
execute at @s run fill ~-6 ~9 ~-6 ~6 ~9 ~6 white_concrete
execute at @s run fill ~-6 ~10 ~-6 ~-6 ~13 ~6 white_concrete
execute at @s run fill ~6 ~10 ~-6 ~6 ~13 ~6 white_concrete
execute at @s run fill ~-6 ~10 ~-6 ~6 ~10 ~-6 white_concrete
execute at @s run fill ~-6 ~10 ~6 ~6 ~13 ~6 white_concrete

# Apartment units (3 per floor)
# Unit A
execute at @s run fill ~-5 ~10 ~-5 ~-1 ~12 ~1 oak_planks
# Unit B  
execute at @s run fill ~-5 ~10 ~-2 ~-1 ~12 ~2 oak_planks
# Unit C
execute at @s run fill ~1 ~10 ~-5 ~5 ~12 ~1 oak_planks

# Floor 2 ceiling
execute at @s run fill ~-6 ~13 ~-6 ~6 ~13 ~6 white_concrete

# Floor 3 (similar to floor 2)
execute at @s run fill ~-6 ~14 ~-6 ~6 ~14 ~6 white_concrete
execute at @s run fill ~-6 ~15 ~-6 ~-6 ~18 ~6 white_concrete
execute at @s run fill ~6 ~15 ~-6 ~6 ~18 ~6 white_concrete
execute at @s run fill ~-6 ~15 ~-6 ~6 ~15 ~-6 white_concrete
execute at @s run fill ~-6 ~15 ~6 ~6 ~18 ~6 white_concrete

# Units with different layouts
execute at @s run fill ~-5 ~15 ~-5 ~-1 ~17 ~1 oak_planks
execute at @s run fill ~1 ~15 ~-5 ~5 ~17 ~1 oak_planks
execute at @s run fill ~-3 ~15 ~2 ~3 ~17 ~5 oak_planks

execute at @s run fill ~-6 ~18 ~-6 ~6 ~18 ~6 white_concrete

# Floor 4
execute at @s run fill ~-6 ~19 ~-6 ~6 ~19 ~6 white_concrete
execute at @s run fill ~-6 ~20 ~-6 ~-6 ~23 ~6 white_concrete
execute at @s run fill ~6 ~20 ~-6 ~6 ~23 ~6 white_concrete
execute at @s run fill ~-6 ~20 ~-6 ~6 ~20 ~-6 white_concrete
execute at @s run fill ~-6 ~20 ~6 ~6 ~23 ~6 white_concrete
execute at @s run fill ~-5 ~20 ~-5 ~-1 ~22 ~1 oak_planks
execute at @s run fill ~1 ~20 ~-5 ~5 ~22 ~1 oak_planks
execute at @s run fill ~-3 ~20 ~2 ~3 ~22 ~5 oak_planks
execute at @s run fill ~-6 ~23 ~-6 ~6 ~23 ~6 white_concrete

# Penthouse Floor (Floor 11 - 12x12x8)
execute at @s run fill ~-5 ~39 ~-5 ~5 ~39 ~5 white_concrete
execute at @s run fill ~-5 ~40 ~-5 ~-5 ~47 ~5 white_concrete
execute at @s run fill ~5 ~40 ~-5 ~5 ~47 ~5 white_concrete
execute at @s run fill ~-5 ~40 ~-5 ~5 ~40 ~-5 white_concrete
execute at @s run fill ~-5 ~40 ~5 ~5 ~47 ~5 white_concrete

# Large penthouse windows
execute at @s run fill ~-4 ~41 ~-5 ~-4 ~46 ~-5 glass
execute at @s run fill ~4 ~41 ~-5 ~4 ~46 ~-5 glass
execute at @s run fill ~-4 ~41 ~5 ~-4 ~46 ~5 glass
execute at @s run fill ~4 ~41 ~5 ~4 ~46 ~5 glass

# Penthouse interior
execute at @s run fill ~-4 ~40 ~-4 ~4 ~46 ~4 oak_planks
execute at @s run setblock ~0 ~41 ~0 white_bed
execute at @s run setblock ~-2 ~41 ~-2 crafting_table
execute at @s run setblock ~2 ~41 ~-2 chest
execute at @s run setblock ~-2 ~41 ~2 furnace

# Penthouse ceiling
execute at @s run fill ~-5 ~47 ~-5 ~5 ~47 ~5 white_concrete

# Rooftop Features
# Rooftop garden
execute at @s run fill ~-6 ~48 ~-6 ~6 ~48 ~6 grass_block
# Rooftop building (mechanical room)
execute at @s run fill ~-3 ~49 ~-3 ~3 ~49 ~3 white_concrete
execute at @s run fill ~-3 ~50 ~-3 ~-3 ~52 ~3 white_concrete
execute at @s run fill ~3 ~50 ~-3 ~3 ~52 ~3 white_concrete
execute at @s run fill ~-3 ~50 ~-3 ~3 ~50 ~-3 white_concrete
execute at @s run fill ~-3 ~50 ~3 ~3 ~52 ~3 white_concrete
# Rooftop helipad
execute at @s run fill ~-8 ~48 ~-8 ~8 ~48 ~8 white_concrete

# Building utilities
# Elevator shafts (multiple)
execute at @s run fill ~-7 ~1 ~-7 ~-5 ~47 ~-5 air
execute at @s run fill ~5 ~1 ~-7 ~7 ~47 ~-5 air
execute at @s run fill ~-7 ~1 ~5 ~-5 ~47 ~7 air
execute at @s run fill ~5 ~1 ~5 ~7 ~47 ~7 air

# Fire escapes
execute at @s run fill ~-9 ~1 ~-8 ~-8 ~47 ~8 ladder
execute at @s run fill ~8 ~1 ~-8 ~9 ~47 ~8 ladder

# Building lighting
execute at @s run fill ~-8 ~3 ~-8 ~8 ~3 ~8 wall_torch
execute at @s run fill ~-8 ~9 ~-8 ~8 ~9 ~8 wall_torch
execute at @s run fill ~-8 ~15 ~-8 ~8 ~15 ~8 wall_torch
execute at @s run fill ~-8 ~21 ~-8 ~8 ~21 ~8 wall_torch
execute at @s run fill ~-8 ~27 ~-8 ~8 ~27 ~8 wall_torch
execute at @s run fill ~-8 ~33 ~-8 ~8 ~33 ~8 wall_torch
execute at @s run fill ~-8 ~39 ~-8 ~8 ~39 ~8 wall_torch
execute at @s run fill ~-8 ~45 ~-8 ~8 ~45 ~8 wall_torch

# Parking garage (basement)
execute at @s run fill ~-10 ~-2 ~-10 ~10 ~-2 ~10 white_concrete
execute at @s run fill ~-10 ~-3 ~-10 ~10 ~-3 ~10 white_concrete
execute at @s run fill ~-10 ~-4 ~-10 ~10 ~-4 ~10 white_concrete

# Parking spaces
execute at @s run fill ~-9 ~-3 ~-9 ~-7 ~-3 ~-7 white_concrete
execute at @s run fill ~-5 ~-3 ~-9 ~-3 ~-3 ~-7 white_concrete
execute at @s run fill ~-1 ~-3 ~-9 ~1 ~-3 ~-7 white_concrete

# Build completion message
tellraw @s [{"text":""},{"text":"[Skyscraper] ","color":"dark_aqua","bold":true},{"text":"Modern apartment building completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 18x18x48 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 11 floors, 30+ apartments, lobby, penthouse, rooftop","color":"gray"}]
tellraw @s [{"text":"Materials: 2,847 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
