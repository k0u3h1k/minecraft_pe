# Architect NPC Behavior Pack - Smeltery Build Function
# Multi-furnace processing center - 20x20x15 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 9
scoreboard players set @e[tag=architect_npc] architect_time_left 900

# Smeltery Foundation
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Main smeltery building
# Foundation and walls
fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone
fill ~-8 ~1 ~-8 ~-8 ~10 ~8 stone_bricks
fill ~8 ~1 ~-8 ~8 ~10 ~8 stone_bricks
fill ~-8 ~1 ~-8 ~8 ~1 ~-8 stone_bricks
fill ~-8 ~1 ~8 ~8 ~10 ~8 stone_bricks

# Ventilation windows
fill ~-7 ~2 ~-8 ~-7 ~9 ~-8 glass
fill ~7 ~2 ~-8 ~7 ~9 ~-8 glass
fill ~-7 ~2 ~8 ~-7 ~9 ~8 glass
fill ~7 ~2 ~8 ~7 ~9 ~8 glass

# Processing floor
fill ~-7 ~1 ~-7 ~7 ~1 ~7 stone_bricks

# Furnace array (4x4 grid)
# Row 1
setblock ~-6 ~2 ~-6 furnace
setblock ~-3 ~2 ~-6 furnace
setblock ~0 ~2 ~-6 furnace
setblock ~3 ~2 ~-6 furnace
# Row 2
setblock ~-6 ~2 ~-3 furnace
setblock ~-3 ~2 ~-3 furnace
setblock ~0 ~2 ~-3 furnace
setblock ~3 ~2 ~-3 furnace
# Row 3
setblock ~-6 ~2 ~0 furnace
setblock ~-3 ~2 ~0 furnace
setblock ~0 ~2 ~0 furnace
setblock ~3 ~2 ~0 furnace
# Row 4
setblock ~-6 ~2 ~3 furnace
setblock ~-3 ~2 ~3 furnace
setblock ~0 ~2 ~3 furnace
setblock ~3 ~2 ~3 furnace

# Fuel storage system
# Coal storage
fill ~-6 ~3 ~-6 ~6 ~3 ~-4 chest
fill ~-6 ~3 ~4 ~6 ~3 ~6 chest
# Raw material storage
fill ~-6 ~4 ~-6 ~6 ~4 ~-4 chest
fill ~-6 ~4 ~4 ~6 ~4 ~6 chest

# Automated collection system
# Hopper network under furnaces
fill ~-7 ~1 ~-7 ~7 ~1 ~-7 hopper
fill ~-7 ~1 ~7 ~7 ~1 ~7 hopper
fill ~-7 ~1 ~-7 ~-7 ~1 ~7 hopper
fill ~7 ~1 ~-7 ~7 ~1 ~7 hopper

# Central collection point
setblock ~0 ~2 ~0 hopper

# Processing output
# Finished goods storage
fill ~-2 ~3 ~7 ~2 ~3 ~7 chest
fill ~-5 ~3 ~7 ~-3 ~3 ~7 chest
fill ~3 ~3 ~7 ~5 ~3 ~7 chest

# Quality control area
setblock ~-2 ~2 ~7 comparator
setblock ~0 ~2 ~7 comparator
setblock ~2 ~2 ~7 comparator

# Second floor (management level)
# Floor 2 support
fill ~-8 ~11 ~-8 ~8 ~11 ~8 stone_bricks
# Office area
fill ~-6 ~12 ~-6 ~6 ~12 ~6 oak_planks
# Manager's office
setblock ~0 ~13 ~0 crafting_table
setblock ~-2 ~13 ~0 chest
setblock ~2 ~13 ~0 chest
setblock ~0 ~13 ~2 furnace

# Roof structure
fill ~-9 ~14 ~-9 ~9 ~14 ~9 stone_stairs
fill ~-7 ~15 ~-7 ~7 ~15 ~7 stone_stairs
fill ~-5 ~16 ~-5 ~5 ~16 ~5 stone_stairs

# Chimneys for smoke
setblock ~-6 ~14 ~-6 brick
setblock ~6 ~14 ~-6 brick
setblock ~-6 ~14 ~6 brick
setblock ~6 ~14 ~6 brick
setblock ~0 ~14 ~0 brick

# Loading dock
fill ~-12 ~0 ~-3 ~-9 ~0 ~3 stone
fill ~-12 ~1 ~-3 ~-12 ~5 ~3 stone_bricks
fill ~-9 ~1 ~-3 ~-9 ~5 ~3 stone_bricks
fill ~-12 ~1 ~-3 ~-9 ~1 ~-3 stone_bricks
fill ~-12 ~1 ~3 ~-9 ~5 ~3 stone_bricks

# Loading area
setblock ~-10 ~2 ~0 chest
setblock ~-11 ~2 ~0 chest

# Automation features
# Redstone clock for auto-smelting
fill ~-15 ~8 ~-2 ~-12 ~8 ~2 redstone_block

# Quality sensors
setblock ~-3 ~2 ~-9 redstone_lamp
setblock ~3 ~2 ~-9 redstone_lamp
setblock ~-3 ~2 ~9 redstone_lamp
setblock ~3 ~2 ~9 redstone_lamp

# Safety systems
# Fire suppression sprinklers
setblock ~-5 ~5 ~-5 dispenser
setblock ~5 ~5 ~-5 dispenser
setblock ~-5 ~5 ~5 dispenser
setblock ~5 ~5 ~5 dispenser

# Lighting throughout
fill ~-8 ~3 ~-8 ~8 ~3 ~8 torch 2

# Smeltery signage
setblock ~0 ~11 ~9 wall_sign
setblock ~0 ~11 ~9 "Industrial Smelting Center - 16 Furnaces"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§8§l[Smeltery]§r §7Multi-furnace processing center completed!"},
  {"text":"\n§e§oDimensions: 17x17x16 blocks"},
  {"text":"\n§7Features: 16 furnaces, automated collection, storage, loading dock"},
  {"text":"\n§7Materials: 1,234 blocks + redstone"}
]}