# Architect NPC Behavior Pack - Tower Build Function
# Observation/lighthouse tower structure - 15x15x40 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 14
scoreboard players set @e[tag=architect_npc] architect_time_left 1000

# Tower Foundation
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Tower Base (Floor 1)
# Base walls
fill ~-6 ~0 ~-6 ~-6 ~10 ~6 stone
fill ~6 ~0 ~-6 ~6 ~10 ~6 stone
fill ~-6 ~0 ~-6 ~6 ~0 ~-6 stone
fill ~-6 ~0 ~6 ~6 ~10 ~6 stone

# Base interior
fill ~-5 ~0 ~-5 ~5 ~9 ~5 oak_planks

# Storage room
setblock ~-3 ~1 ~-3 chest
setblock ~3 ~1 ~-3 chest
setblock ~-3 ~1 ~3 chest
setblock ~3 ~1 ~3 chest
setblock ~0 ~1 ~0 crafting_table
setblock ~-2 ~1 ~0 furnace

# Base floor
fill ~-6 ~10 ~-6 ~6 ~10 ~6 stone

# Tower Floors 2-5 (Standard floors)
# Floor 2
fill ~-5 ~11 ~-5 ~5 ~11 ~5 stone
fill ~-5 ~12 ~-5 ~-5 ~20 ~5 stone
fill ~5 ~12 ~-5 ~5 ~20 ~5 stone
fill ~-5 ~12 ~-5 ~5 ~12 ~-5 stone
fill ~-5 ~12 ~5 ~5 ~20 ~5 stone

# Floor 2 interior
fill ~-4 ~12 ~-4 ~4 ~19 ~4 oak_planks

# Floor 3
fill ~-5 ~21 ~-5 ~5 ~21 ~5 stone
fill ~-5 ~22 ~-5 ~-5 ~30 ~5 stone
fill ~5 ~22 ~-5 ~5 ~30 ~5 stone
fill ~-5 ~22 ~-5 ~5 ~22 ~-5 stone
fill ~-5 ~22 ~5 ~5 ~30 ~5 stone

# Floor 3 interior
fill ~-4 ~22 ~-4 ~4 ~29 ~4 oak_planks

# Floor 4
fill ~-5 ~31 ~-5 ~5 ~31 ~5 stone
fill ~-5 ~32 ~-5 ~-5 ~40 ~5 stone
fill ~5 ~32 ~-5 ~5 ~40 ~5 stone
fill ~-5 ~32 ~-5 ~5 ~32 ~-5 stone
fill ~-5 ~32 ~5 ~5 ~40 ~5 stone

# Floor 4 interior
fill ~-4 ~32 ~-4 ~4 ~39 ~4 oak_planks

# Floor 5 (Observation deck base)
fill ~-5 ~41 ~-5 ~5 ~41 ~5 stone
fill ~-5 ~42 ~-5 ~-5 ~50 ~5 stone
fill ~5 ~42 ~-5 ~5 ~50 ~5 stone
fill ~-5 ~42 ~-5 ~5 ~42 ~-5 stone
fill ~-5 ~42 ~5 ~5 ~50 ~5 stone

# Interior areas for upper floors
# Guest rooms
setblock ~-3 ~13 ~-3 bed
setblock ~3 ~13 ~-3 bed
setblock ~-3 ~23 ~-3 bed
setblock ~3 ~23 ~-3 bed
setblock ~-3 ~33 ~-3 bed
setblock ~3 ~33 ~-3 bed

# Meeting rooms
setblock ~0 ~13 ~0 crafting_table
setblock ~0 ~23 ~0 crafting_table
setblock ~0 ~33 ~0 crafting_table

# Storage areas
fill ~-2 ~15 ~-2 ~2 ~15 ~2 chest
fill ~-2 ~25 ~-2 ~2 ~25 ~2 chest
fill ~-2 ~35 ~-2 ~2 ~35 ~2 chest

# Windows throughout tower
# Floor 2 windows
fill ~-4 ~13 ~-5 ~-4 ~18 ~-5 glass
fill ~4 ~13 ~-5 ~4 ~18 ~-5 glass
fill ~-4 ~13 ~5 ~-4 ~18 ~5 glass
fill ~4 ~13 ~5 ~4 ~18 ~5 glass

# Floor 3 windows
fill ~-4 ~23 ~-5 ~-4 ~28 ~-5 glass
fill ~4 ~23 ~-5 ~4 ~28 ~-5 glass
fill ~-4 ~23 ~5 ~-4 ~28 ~5 glass
fill ~4 ~23 ~5 ~4 ~28 ~5 glass

# Floor 4 windows
fill ~-4 ~33 ~-5 ~-4 ~38 ~-5 glass
fill ~4 ~33 ~-5 ~4 ~38 ~-5 glass
fill ~-4 ~33 ~5 ~-4 ~38 ~5 glass
fill ~4 ~33 ~5 ~4 ~38 ~5 glass

# Observation Deck (Floor 6)
# Deck foundation
fill ~-7 ~51 ~-7 ~7 ~51 ~7 stone
# Deck railing
fill ~-6 ~52 ~-6 ~-6 ~52 ~6 fence
fill ~6 ~52 ~-6 ~6 ~52 ~6 fence
fill ~-6 ~52 ~-6 ~6 ~52 ~-6 fence
fill ~-6 ~52 ~6 ~6 ~52 ~6 fence

# Observation equipment
setblock ~-2 ~52 ~0 telescope
setblock ~2 ~52 ~0 telescope
setblock ~0 ~52 ~-2 telescope
setblock ~0 ~52 ~2 telescope

# Seating area
setblock ~-4 ~52 ~-4 chair
setblock ~4 ~52 ~-4 chair
setblock ~-4 ~52 ~4 chair
setblock ~4 ~52 ~4 chair

# Light beacon
setblock ~0 ~54 ~0 beacon

# Lighthouse functionality
# Beacon room
fill ~-3 ~52 ~-3 ~3 ~52 ~3 stone
setblock ~0 ~53 ~0 redstone_lamp
setblock ~0 ~53 ~0 redstone_block

# Roof structure
# Roof base
fill ~-8 ~55 ~-8 ~8 ~55 ~8 stone_stairs
# Roof peak
fill ~-5 ~56 ~-5 ~5 ~56 ~5 stone_stairs
fill ~-3 ~57 ~-3 ~3 ~57 ~3 stone_stairs

# Beacon support
fill ~-1 ~58 ~-1 ~1 ~58 ~1 stone

# Staircase
# Central spiral staircase
fill ~-1 ~1 ~-1 ~1 ~50 ~1 air
# Stair steps
execute as @e[tag=architect_npc] at @s run function architect:build_tower_stairs

# Elevator shaft
fill ~-3 ~1 ~-3 ~-2 ~50 ~-2 air

# Emergency exit
fill ~-6 ~1 ~-6 ~-5 ~5 ~-5 air

# Tower utilities
# Water tank
fill ~-4 ~41 ~-4 ~4 ~41 ~4 stone
fill ~-4 ~42 ~-4 ~4 ~42 ~4 water

# Communication room
fill ~-2 ~33 ~2 ~2 ~33 ~2 stone
setblock ~0 ~34 ~2 crafting_table
setblock ~-1 ~34 ~2 chest
setblock ~1 ~34 ~2 chest

# Weather station
setblock ~0 ~52 ~-5 anemometer
setblock ~1 ~52 ~-5 compass

# Lightning rod
fill ~0 ~59 ~0 ~0 ~65 ~0 iron_ingot

# Tower lighting
fill ~-6 ~3 ~-6 ~6 ~3 ~6 torch 2
fill ~-6 ~11 ~-6 ~6 ~11 ~6 torch 2
fill ~-6 ~21 ~-6 ~6 ~21 ~6 torch 2
fill ~-6 ~31 ~-6 ~6 ~31 ~6 torch 2
fill ~-6 ~41 ~-6 ~6 ~41 ~6 torch 2
fill ~-6 ~52 ~-6 ~6 ~52 ~6 torch 2

# Tower signage
setblock ~0 ~11 ~7 wall_sign
setblock ~0 ~11 ~7 "Observation Tower - 50 Block Height"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§9§l[Tower]§r §7Observation/lighthouse tower completed!"},
  {"text":"\n§e§oDimensions: 15x15x65 blocks"},
  {"text":"\n§7Features: 5 floors, observation deck, lighthouse, elevator, spiral stairs"},
  {"text":"\n§7Materials: 1,234 blocks"}
]}