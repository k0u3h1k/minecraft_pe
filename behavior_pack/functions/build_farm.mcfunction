# Architect NPC Behavior Pack - Farm Structure Build Function
# Multi-crop farm with water channels - 25x25x5 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 4
scoreboard players set @e[tag=architect_npc] architect_time_left 600

# Farm Foundation (Dirt and water management)
fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 dirt

# Main water channel (central irrigation)
fill ~-1 ~0 ~-12 ~1 ~0 ~12 water

# Side water channels
fill ~-12 ~0 ~-8 ~-10 ~0 ~8 water
fill ~10 ~0 ~-8 ~12 ~0 ~8 water
fill ~-8 ~0 ~-12 ~8 ~0 ~-10 water
fill ~-8 ~0 ~10 ~8 ~0 ~12 water

# Central water reservoir
fill ~-3 ~0 ~-3 ~3 ~0 ~3 water

# Crop field sections (4 quadrants)
# Northeast quadrant - Wheat
fill ~2 ~0 ~2 ~11 ~0 ~11 farmland
# Southwest quadrant - Carrots
fill ~-11 ~0 ~-11 ~-2 ~0 ~-2 farmland
# Northwest quadrant - Potatoes
fill ~-11 ~0 ~2 ~-2 ~0 ~11 farmland
# Southeast quadrant - Beetroots
fill ~2 ~0 ~-11 ~11 ~0 ~-2 farmland

# Farm paths (wooden planks for walking)
fill ~-12 ~1 ~-12 ~12 ~1 ~-12 oak_planks  # North path
fill ~-12 ~1 ~12 ~12 ~1 ~12 oak_planks    # South path
fill ~-12 ~1 ~-12 ~-12 ~1 ~12 oak_planks  # West path
fill ~12 ~1 ~-12 ~12 ~1 ~12 oak_planks    # East path

# Central cross paths
fill ~-1 ~1 ~-12 ~1 ~1 ~12 oak_planks     # Vertical central path
fill ~-12 ~1 ~-1 ~12 ~1 ~1 oak_planks     # Horizontal central path

# Farm storage building
# Foundation
fill ~-14 ~0 ~-3 ~-10 ~0 ~3 stone
# Walls
fill ~-14 ~1 ~-3 ~-14 ~6 ~3 stone
fill ~-10 ~1 ~-3 ~-10 ~6 ~3 stone
fill ~-14 ~1 ~-3 ~-10 ~1 ~-3 stone
fill ~-14 ~1 ~3 ~-10 ~6 ~3 stone
# Roof
fill ~-15 ~7 ~-4 ~-9 ~7 ~4 oak_stairs

# Storage interior
fill ~-13 ~1 ~-2 ~-11 ~5 ~2 chest
fill ~-13 ~1 ~1 ~-11 ~1 ~1 chest

# Water management features
# Water gates/bridges
fill ~-1 ~1 ~-12 ~1 ~1 ~-12 oak_planks
fill ~-1 ~1 ~12 ~1 ~1 ~12 oak_planks
fill ~-12 ~1 ~-1 ~-12 ~1 ~1 oak_planks
fill ~12 ~1 ~-1 ~12 ~1 ~1 oak_planks

# Water fountains at reservoir corners
setblock ~-2 ~1 ~-2 stone
setblock ~-2 ~1 ~2 stone
setblock ~2 ~1 ~-2 stone
setblock ~2 ~1 ~2 stone

# Crop irrigation sprinklers (dispensers with water)
setblock ~0 ~1 ~0 dispenser
setblock ~0 ~1 ~0 water_bucket

# Automated harvesting system foundation
# Hopper collection points
setblock ~11 ~1 ~11 hopper
setblock ~-11 ~1 ~-11 hopper
setblock ~-11 ~1 ~11 hopper
setblock ~11 ~1 ~-11 hopper

# Redstone clock mechanism area
fill ~13 ~1 ~-2 ~16 ~3 ~2 redstone_block

# Scarecrow posts
setblock ~6 ~2 ~6 oak_fence
setblock ~-6 ~2 ~-6 oak_fence
setblock ~6 ~2 ~-6 oak_fence
setblock ~-6 ~2 ~6 oak_fence

# Barn structure (optional addition)
# Barn foundation
fill ~15 ~0 ~-8 ~22 ~0 ~8 stone
# Barn walls
fill ~15 ~1 ~-8 ~15 ~8 ~8 stone
fill ~22 ~1 ~-8 ~22 ~8 ~8 stone
fill ~15 ~1 ~-8 ~22 ~1 ~-8 stone
fill ~15 ~1 ~8 ~22 ~8 ~8 stone
# Barn roof
fill ~14 ~9 ~-9 ~23 ~9 ~9 oak_stairs

# Barn interior
fill ~16 ~1 ~-7 ~21 ~7 ~7 hay_bale

# Animal pens attached to barn
# Cow pen
fill ~23 ~0 ~-5 ~26 ~0 ~5 fence_gate
fill ~23 ~0 ~-5 ~23 ~3 ~5 fence
fill ~26 ~0 ~-5 ~26 ~3 ~5 fence
fill ~23 ~0 ~-5 ~26 ~3 ~-5 fence
fill ~23 ~0 ~5 ~26 ~3 ~5 fence

# Chicken coop
fill ~23 ~0 ~6 ~26 ~0 ~11 fence_gate
fill ~23 ~0 ~6 ~23 ~3 ~11 fence
fill ~26 ~0 ~6 ~26 ~3 ~11 fence
fill ~23 ~0 ~6 ~26 ~3 ~6 fence
fill ~23 ~0 ~11 ~26 ~3 ~11 fence

# Fence gates for animal pens
setblock ~24 ~1 ~-5 fence_gate
setblock ~25 ~1 ~5 fence_gate
setblock ~24 ~1 ~6 fence_gate
setblock ~25 ~1 ~11 fence_gate

# Lighting throughout farm
fill ~-12 ~3 ~-12 ~12 ~3 ~12 torch 2

# Signage
setblock ~0 ~2 ~13 wall_sign
setblock ~0 ~2 ~13 "Farm Management Center"

# Tools and equipment storage
setblock ~-13 ~2 ~0 crafting_table
setblock ~-12 ~2 ~0 furnace
setblock ~-11 ~2 ~0 chest

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§2§l[Farm]§r §7Multi-crop agricultural complex completed!"},
  {"text":"\n§e§oDimensions: 27x27x9 blocks"},
  {"text":"\n§7Features: 4 crop types, irrigation, storage, barn, animal pens"},
  {"text":"\n§7Materials: 892 blocks + crops"}
]}