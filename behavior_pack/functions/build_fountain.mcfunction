# Architect NPC Behavior Pack - Fountain Build Function
# Decorative water feature plaza - 20x20x12 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 13
scoreboard players set @e[tag=architect_npc] architect_time_left 500

# Fountain Foundation Plaza
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone_bricks

# Central fountain base
# Main fountain basin
fill ~-3 ~0 ~-3 ~3 ~0 ~3 stone
fill ~-4 ~0 ~-4 ~4 ~0 ~4 stone_bricks

# Fountain water feature
# Central water column
fill ~-1 ~1 ~-1 ~1 ~8 ~1 water
# Fountain base pool
fill ~-2 ~1 ~-2 ~2 ~1 ~2 water

# Decorative fountain tiers
# Tier 1 (bottom)
fill ~-4 ~2 ~-4 ~4 ~2 ~4 stone_bricks
# Tier 2
fill ~-3 ~3 ~-3 ~3 ~3 ~3 stone_bricks
# Tier 3
fill ~-2 ~4 ~-2 ~2 ~4 ~2 stone_bricks
# Tier 4 (top)
fill ~-1 ~5 ~-1 ~1 ~5 ~1 stone_bricks

# Water flow system
# Water channels from fountain
fill ~0 ~1 ~-7 ~0 ~1 ~-3 water
fill ~0 ~1 ~3 ~0 ~1 ~7 water
fill ~-7 ~1 ~0 ~-3 ~1 ~0 water
fill ~3 ~1 ~0 ~7 ~1 ~0 water

# Plaza surrounding fountain
# Decorative stone patterns
fill ~-6 ~2 ~-6 ~6 ~2 ~6 stone_bricks
# Corner decorations
setblock ~-6 ~2 ~-6 diamond_block
setblock ~6 ~2 ~-6 diamond_block
setblock ~-6 ~2 ~6 diamond_block
setblock ~6 ~2 ~6 diamond_block

# Plaza seating areas
# North seating
fill ~-2 ~3 ~-8 ~2 ~3 ~-6 stone_bricks
# South seating
fill ~-2 ~3 ~6 ~2 ~3 ~8 stone_bricks
# East seating
fill ~6 ~3 ~-2 ~8 ~3 ~2 stone_bricks
# West seating
fill ~-8 ~3 ~-2 ~-6 ~3 ~2 stone_bricks

# Decorative columns around plaza
# Corner columns
fill ~-7 ~4 ~-7 ~-7 ~10 ~-7 stone
fill ~7 ~4 ~-7 ~7 ~10 ~-7 stone
fill ~-7 ~4 ~7 ~-7 ~10 ~7 stone
fill ~7 ~4 ~7 ~7 ~10 ~7 stone

# Column decorations
setblock ~-7 ~11 ~-7 stone_slab
setblock ~7 ~11 ~-7 stone_slab
setblock ~-7 ~11 ~7 stone_slab
setblock ~7 ~11 ~7 stone_slab

# Water feature enhancements
# Multiple water levels
fill ~-2 ~6 ~-2 ~2 ~6 ~2 water
fill ~-1 ~7 ~-1 ~1 ~7 ~1 water

# Fountain spray mechanism
setblock ~0 ~9 ~0 dispenser
setblock ~0 ~9 ~0 water_bucket

# Underground water system
# Reservoir
fill ~-5 ~-2 ~-5 ~5 ~-2 ~5 stone
fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 water

# Water pump system
# Pump room
fill ~-6 ~-3 ~-6 ~6 ~-3 ~6 stone
fill ~-6 ~-2 ~-6 ~6 ~-2 ~6 stone
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Water pumps
setblock ~-2 ~0 ~-2 piston
setblock ~2 ~0 ~-2 piston
setblock ~-2 ~0 ~2 piston
setblock ~2 ~0 ~2 piston

# Underground pipes
fill ~-5 ~-1 ~-5 ~-3 ~-1 ~-5 stone
fill ~3 ~-1 ~-5 ~5 ~-1 ~-5 stone
fill ~-5 ~-1 ~-5 ~-5 ~-1 ~-3 stone
fill ~-5 ~-1 ~3 ~-5 ~-1 ~5 stone

# Decorative garden areas
# Flower beds
fill ~-9 ~3 ~-3 ~-7 ~3 ~-1 dandelion
fill ~-9 ~3 ~1 ~-7 ~3 ~3 poppy
fill ~7 ~3 ~-3 ~9 ~3 ~-1 oxeye_daisy
fill ~7 ~3 ~1 ~9 ~3 ~3 cornflower
fill ~-3 ~3 ~-9 ~-1 ~3 ~-7 azure_bluet
fill ~1 ~3 ~-9 ~3 ~3 ~-7 cornflower
fill ~-3 ~3 ~7 ~-1 ~3 ~9 lily_of_the_valley
fill ~1 ~3 ~7 ~3 ~3 ~9 rose_bush

# Garden borders
fill ~-10 ~2 ~-4 ~-6 ~2 ~0 stone_bricks
fill ~6 ~2 ~-4 ~10 ~2 ~0 stone_bricks
fill ~-4 ~2 ~-10 ~0 ~2 ~-6 stone_bricks
fill ~-4 ~2 ~6 ~0 ~2 ~10 stone_bricks

# Gazebo structure
# Gazebo foundation
fill ~-3 ~3 ~-3 ~3 ~3 ~3 stone_bricks
# Gazebo posts
fill ~-2 ~4 ~-2 ~-2 ~9 ~-2 oak_log
fill ~2 ~4 ~-2 ~2 ~9 ~-2 oak_log
fill ~-2 ~4 ~2 ~-2 ~9 ~2 oak_log
fill ~2 ~4 ~2 ~2 ~9 ~2 oak_log

# Gazebo roof
fill ~-3 ~10 ~-3 ~3 ~10 ~3 oak_stairs
fill ~-2 ~11 ~-2 ~2 ~11 ~2 oak_stairs

# Gazebo interior
fill ~-1 ~4 ~-1 ~1 ~4 ~1 stone

# Music area
# Instrument placement
setblock ~0 ~4 ~0 note_block
setblock ~-1 ~4 ~1 jukebox
setblock ~1 ~4 ~1 jukebox

# Plaza entertainment
# Stage area
fill ~-2 ~2 ~9 ~2 ~2 ~11 stone_bricks
# Stage backdrop
fill ~-3 ~3 ~8 ~3 ~6 ~8 stone_bricks

# Lighting system
# Plaza torches
setblock ~-6 ~6 ~-6 torch
setblock ~6 ~6 ~-6 torch
setblock ~-6 ~6 ~6 torch
setblock ~6 ~6 ~6 torch
setblock ~0 ~6 ~-8 torch
setblock ~0 ~6 ~8 torch
setblock ~-8 ~6 ~0 torch
setblock ~8 ~6 ~0 torch

# Underwater lighting
setblock ~0 ~2 ~0 glowstone

# Water feature lighting
setblock ~-1 ~5 ~-1 glowstone
setblock ~1 ~5 ~-1 glowstone
setblock ~-1 ~5 ~1 glowstone
setblock ~1 ~5 ~1 glowstone

# Fountain signage
setblock ~0 ~2 ~-10 wall_sign
setblock ~0 ~2 ~-10 "Decorative Fountain Plaza"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§b§l[Fountain]§r §7Decorative water feature plaza completed!"},
  {"text":"\n§e§oDimensions: 17x17x11 blocks"},
  {"text":"\n§7Features: Multi-tier fountain, plaza seating, gazebo, gardens"},
  {"text":"\n§7Materials: 634 blocks + water features"}
]}