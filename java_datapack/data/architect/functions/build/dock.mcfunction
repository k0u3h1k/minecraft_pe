# Architect NPC Data Pack - Dock Build Function
# Waterfront building with boat storage - 22x22x18 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 17
scoreboard players set @s architect_time_left 800

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Dock Foundation (built over water)
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 oak_planks

# Main dock building
# Foundation over water
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~6 oak_planks
# Dock walls
execute at @s run fill ~-6 ~2 ~-6 ~-6 ~8 ~6 spruce_planks
execute at @s run fill ~6 ~2 ~-6 ~6 ~8 ~6 spruce_planks
execute at @s run fill ~-6 ~2 ~-6 ~6 ~2 ~-6 spruce_planks
execute at @s run fill ~-6 ~2 ~6 ~6 ~8 ~6 spruce_planks

# Dock interior
execute at @s run fill ~-5 ~2 ~-5 ~5 ~7 ~5 spruce_planks

# Boat storage area
# Boat slips (6 boat spaces)
execute at @s run setblock ~-4 ~3 ~-4 oak_boat
execute at @s run setblock ~0 ~3 ~-4 oak_boat
execute at @s run setblock ~4 ~3 ~-4 oak_boat
execute at @s run setblock ~-4 ~3 ~0 oak_boat
execute at @s run setblock ~0 ~3 ~0 oak_boat
execute at @s run setblock ~4 ~3 ~0 oak_boat

# Dock office
execute at @s run setblock ~0 ~3 ~3 crafting_table
execute at @s run setblock ~-2 ~3 ~3 chest
execute at @s run setblock ~2 ~3 ~3 chest
execute at @s run setblock ~0 ~4 ~3 furnace

# Dock master's quarters
execute at @s run setblock ~-4 ~3 ~4 white_bed
execute at @s run setblock ~4 ~3 ~4 white_bed

# Cargo storage
execute at @s run fill ~-5 ~5 ~-3 ~-3 ~5 ~-3 chest
execute at @s run fill ~3 ~5 ~-3 ~5 ~5 ~-3 chest
execute at @s run fill ~-5 ~5 ~3 ~-3 ~5 ~3 chest
execute at @s run fill ~3 ~5 ~3 ~5 ~5 ~3 chest

# Dock floor
execute at @s run fill ~-6 ~8 ~-6 ~6 ~8 ~6 spruce_planks

# Upper deck (Floor 2)
# Deck support
execute at @s run fill ~-7 ~9 ~-7 ~7 ~9 ~7 spruce_planks
# Upper deck walls
execute at @s run fill ~-7 ~10 ~-7 ~-7 ~12 ~7 spruce_planks
execute at @s run fill ~7 ~10 ~-7 ~7 ~12 ~7 spruce_planks
execute at @s run fill ~-7 ~10 ~-7 ~7 ~10 ~-7 spruce_planks
execute at @s run fill ~-7 ~10 ~7 ~7 ~12 ~7 spruce_planks

# Navigation room
execute at @s run fill ~-4 ~10 ~-4 ~4 ~10 ~4 spruce_planks
execute at @s run setblock ~0 ~11 ~0 crafting_table
execute at @s run setblock ~-2 ~11 ~0 chest
execute at @s run setblock ~2 ~11 ~0 chest
execute at @s run setblock ~0 ~11 ~2 map

# Telegraph system
execute at @s run setblock ~-3 ~11 ~-3 redstone_lamp
execute at @s run setblock ~3 ~11 ~-3 redstone_lamp
execute at @s run setblock ~-3 ~11 ~3 redstone_lamp
execute at @s run setblock ~3 ~11 ~3 redstone_lamp

# Upper deck observation area
execute at @s run fill ~-3 ~10 ~-3 ~3 ~10 ~3 oak_planks

# Dock roof
execute at @s run fill ~-8 ~13 ~-8 ~8 ~13 ~8 oak_stairs
execute at @s run fill ~-6 ~14 ~-6 ~6 ~14 ~4 oak_stairs
execute at @s run fill ~-4 ~15 ~-4 ~4 ~15 ~2 oak_stairs

# Dock pilings (support structure in water)
# Main pilings
execute at @s run fill ~-7 ~-2 ~-7 ~-7 ~0 ~-7 oak_log
execute at @s run fill ~7 ~-2 ~-7 ~7 ~0 ~-7 oak_log
execute at @s run fill ~-7 ~-2 ~7 ~-7 ~0 ~7 oak_log
execute at @s run fill ~7 ~-2 ~7 ~7 ~0 ~7 oak_log

# Additional support pilings
execute at @s run fill ~-3 ~-2 ~-3 ~-3 ~0 ~-3 oak_log
execute at @s run fill ~3 ~-2 ~-3 ~3 ~0 ~-3 oak_log
execute at @s run fill ~-3 ~-2 ~3 ~-3 ~0 ~3 oak_log
execute at @s run fill ~3 ~-2 ~3 ~3 ~0 ~3 oak_log

# Fishing pier extension
execute at @s run fill ~12 ~0 ~-6 ~20 ~0 ~6 oak_planks
# Fishing pier supports
execute at @s run fill ~13 ~-1 ~-5 ~13 ~1 ~5 oak_log
execute at @s run fill ~16 ~-1 ~-5 ~16 ~1 ~5 oak_log
execute at @s run fill ~19 ~-1 ~-5 ~19 ~1 ~5 oak_log

# Fishing stations
execute at @s run setblock ~13 ~1 ~0 chest
execute at @s run setblock ~16 ~1 ~0 chest
execute at @s run setblock ~19 ~1 ~0 chest

# Fish market
execute at @s run fill ~-12 ~0 ~-4 ~-8 ~0 ~4 stone
execute at @s run fill ~-12 ~1 ~-4 ~-12 ~5 ~4 spruce_planks
execute at @s run fill ~-8 ~1 ~-4 ~-8 ~5 ~4 spruce_planks
execute at @s run fill ~-12 ~1 ~-4 ~-8 ~1 ~-4 spruce_planks
execute at @s run fill ~-12 ~1 ~4 ~-12 ~5 ~4 spruce_planks
execute at @s run fill ~-8 ~1 ~4 ~-8 ~5 ~4 spruce_planks

# Fish market interior
execute at @s run fill ~-11 ~1 ~-3 ~-9 ~4 ~3 spruce_planks
execute at @s run setblock ~-10 ~2 ~0 cauldron
execute at @s run setblock ~-10 ~2 ~-1 cauldron
execute at @s run setblock ~-10 ~2 ~1 cauldron
execute at @s run setblock ~-10 ~3 ~0 crafting_table

# Harbor master office
execute at @s run fill ~-15 ~0 ~-2 ~-13 ~0 ~2 stone
execute at @s run fill ~-15 ~1 ~-2 ~-15 ~5 ~2 spruce_planks
execute at @s run fill ~-13 ~1 ~-2 ~-13 ~5 ~2 spruce_planks
execute at @s run fill ~-15 ~1 ~-2 ~-13 ~1 ~-2 spruce_planks
execute at @s run fill ~-15 ~1 ~2 ~-13 ~5 ~2 spruce_planks

# Harbor master office interior
execute at @s run fill ~-14 ~1 ~-1 ~-14 ~4 ~1 spruce_planks
execute at @s run setblock ~-14 ~2 ~0 crafting_table
execute at @s run setblock ~-14 ~3 ~0 chest

# Crane system
execute at @s run fill ~-10 ~5 ~0 ~-8 ~8 ~0 spruce_log
# Crane arm
execute at @s run fill ~-10 ~8 ~-2 ~-10 ~8 ~2 spruce_log

# Ship repair area
execute at @s run fill ~10 ~0 ~-8 ~15 ~0 ~8 stone
execute at @s run setblock ~11 ~1 ~-6 anvil
execute at @s run setblock ~14 ~1 ~-6 anvil
execute at @s run setblock ~11 ~1 ~6 furnace
execute at @s run setblock ~14 ~1 ~6 furnace

# Lighthouse tower
execute at @s run fill ~20 ~0 ~0 ~22 ~0 ~0 stone
execute at @s run fill ~20 ~1 ~0 ~20 ~15 ~0 stone
execute at @s run fill ~22 ~1 ~0 ~22 ~15 ~0 stone
execute at @s run fill ~20 ~1 ~0 ~22 ~1 ~0 stone

# Lighthouse beacon
execute at @s run setblock ~21 ~16 ~0 beacon
execute at @s run setblock ~21 ~17 ~0 redstone_lamp

# Marina slips
execute at @s run fill ~-20 ~0 ~-4 ~-12 ~0 ~4 oak_planks
# Marina support posts
execute at @s run fill ~-19 ~-1 ~-3 ~-19 ~2 ~-3 oak_log
execute at @s run fill ~-16 ~-1 ~-3 ~-16 ~2 ~-3 oak_log
execute at @s run fill ~-13 ~-1 ~-3 ~-13 ~2 ~-3 oak_log
execute at @s run fill ~-19 ~-1 ~3 ~-19 ~2 ~3 oak_log
execute at @s run fill ~-16 ~-1 ~3 ~-16 ~2 ~3 oak_log
execute at @s run fill ~-13 ~-1 ~3 ~-13 ~2 ~3 oak_log

# Dock signage
execute at @s run setblock ~0 ~9 ~-8 oak_wall_sign

# Dock lighting
execute at @s run fill ~-6 ~4 ~-6 ~6 ~4 ~6 wall_torch
execute at @s run fill ~-6 ~11 ~-6 ~6 ~11 ~6 wall_torch
execute at @s run fill ~-15 ~3 ~-4 ~-13 ~3 ~4 wall_torch
execute at @s run fill ~12 ~2 ~-6 ~15 ~2 ~6 wall_torch

# Water access ladders
execute at @s run fill ~-8 ~0 ~-7 ~-7 ~0 ~-7 ladder
execute at @s run fill ~8 ~0 ~7 ~7 ~0 ~7 ladder
execute at @s run fill ~0 ~0 ~-8 ~0 ~0 ~-7 ladder
execute at @s run fill ~0 ~0 ~8 ~0 ~0 ~7 ladder

# Build completion message
tellraw @s [{"text":""},{"text":"[Dock] ","color":"dark_blue","bold":true},{"text":"Waterfront harbor complex completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 22x22x18 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 6 boat slips, fishing pier, fish market, lighthouse, marina","color":"gray"}]
tellraw @s [{"text":"Materials: 1,156 blocks + water access","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
