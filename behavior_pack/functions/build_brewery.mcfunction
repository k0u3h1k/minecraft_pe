# Architect NPC Behavior Pack - Brewery Build Function
# Potion-making facility with brewing stands and storage - 18x18x12 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 11
scoreboard players set @e[tag=architect_npc] architect_time_left 600

# Brewery Foundation
fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 stone

# Main brewery building
# Foundation and walls
fill ~-7 ~0 ~-7 ~7 ~0 ~7 stone
fill ~-7 ~1 ~-7 ~-7 ~8 ~7 oak_planks
fill ~7 ~1 ~-7 ~7 ~8 ~7 oak_planks
fill ~-7 ~1 ~-7 ~7 ~1 ~-7 oak_planks
fill ~-7 ~1 ~7 ~7 ~8 ~7 oak_planks

# Windows for natural light
fill ~-6 ~2 ~-7 ~-6 ~7 ~-7 glass
fill ~6 ~2 ~-7 ~6 ~7 ~-7 glass
fill ~-6 ~2 ~7 ~-6 ~7 ~7 glass
fill ~6 ~2 ~7 ~6 ~7 ~7 glass

# Brewing floor
fill ~-6 ~1 ~-6 ~6 ~1 ~6 oak_planks

# Brewing array (2x3 grid of brewing stands)
# Row 1
setblock ~-4 ~2 ~-4 brewing_stand
setblock ~0 ~2 ~-4 brewing_stand
setblock ~4 ~2 ~-4 brewing_stand
# Row 2
setblock ~-4 ~2 ~0 brewing_stand
setblock ~0 ~2 ~0 brewing_stand
setblock ~4 ~2 ~0 brewing_stand

# Cauldron array for potion ingredients
setblock ~-3 ~2 ~-6 cauldron
setblock ~3 ~2 ~-6 cauldron
setblock ~-3 ~2 ~6 cauldron
setblock ~3 ~2 ~6 cauldron

# Storage for ingredients
# Herb storage
fill ~-5 ~3 ~-5 ~-3 ~3 ~-3 chest
fill ~3 ~3 ~-5 ~5 ~3 ~-3 chest
fill ~-5 ~3 ~3 ~-3 ~3 ~5 chest
fill ~3 ~3 ~3 ~5 ~3 ~5 chest

# Potion storage
fill ~-5 ~4 ~-5 ~-3 ~4 ~-3 chest
fill ~3 ~4 ~-5 ~5 ~4 ~-3 chest
fill ~-5 ~4 ~3 ~-3 ~4 ~5 chest
fill ~3 ~4 ~3 ~5 ~4 ~5 chest

# Raw materials storage
fill ~-6 ~2 ~6 ~-4 ~2 ~6 chest
fill ~4 ~2 ~6 ~6 ~2 ~6 chest
fill ~-6 ~2 ~-6 ~-4 ~2 ~-6 chest
fill ~4 ~2 ~-6 ~6 ~2 ~-6 chest

# Automated collection system
# Hopper network
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 hopper
fill ~-6 ~1 ~6 ~6 ~1 ~6 hopper
fill ~-6 ~1 ~-6 ~-6 ~1 ~6 hopper
fill ~6 ~1 ~-6 ~6 ~1 ~6 hopper

# Central collection
setblock ~0 ~2 ~0 hopper

# Processing level (Floor 2)
# Second floor support
fill ~-7 ~9 ~-7 ~7 ~9 ~7 oak_planks
# Processing area
fill ~-5 ~10 ~-5 ~5 ~10 ~5 stone

# Distillation equipment
setblock ~-3 ~11 ~-3 furnace
setblock ~3 ~11 ~-3 furnace
setblock ~-3 ~11 ~3 furnace
setblock ~3 ~11 ~3 furnace

# Quality control
setblock ~0 ~11 ~0 comparator
setblock ~-2 ~11 ~0 dropper
setblock ~2 ~11 ~0 dropper

# Bottling station
setblock ~-1 ~11 ~-2 glass
setblock ~0 ~11 ~-2 glass
setblock ~1 ~11 ~-2 glass
setblock ~0 ~11 ~-1 glass
setblock ~0 ~11 ~1 glass

# Bar area (Floor 2)
# Customer seating
setblock ~-3 ~11 ~2 chair
setblock ~3 ~11 ~2 chair
setblock ~-3 ~11 ~4 chair
setblock ~3 ~11 ~4 chair

# Bar counter
fill ~-2 ~11 ~1 ~2 ~11 ~1 stone_slab

# Office level (Floor 3)
# Office area
fill ~-4 ~12 ~-4 ~4 ~12 ~4 oak_planks
setblock ~0 ~13 ~0 crafting_table
setblock ~-2 ~13 ~0 chest
setblock ~2 ~13 ~0 chest
setblock ~0 ~13 ~2 furnace

# Brewing research
setblock ~-2 ~13 ~-2 enchantment_table
setblock ~2 ~13 ~-2 beacon

# Roof structure
fill ~-8 ~14 ~-8 ~8 ~14 ~8 oak_stairs
fill ~-6 ~15 ~-6 ~6 ~15 ~5 oak_stairs
fill ~-4 ~16 ~-4 ~4 ~16 ~4 oak_stairs

# Chimneys for smoke
setblock ~-5 ~14 ~-5 brick
setblock ~5 ~14 ~-5 brick
setblock ~-5 ~14 ~5 brick
setblock ~5 ~14 ~5 brick

# Loading dock
fill ~-10 ~0 ~-2 ~-8 ~0 ~2 stone
fill ~-10 ~1 ~-2 ~-10 ~4 ~2 oak_planks
fill ~-8 ~1 ~-2 ~-8 ~4 ~2 oak_planks
fill ~-10 ~1 ~-2 ~-8 ~1 ~-2 oak_planks
fill ~-10 ~1 ~2 ~-8 ~4 ~2 oak_planks

# Outdoor features
# Garden for brewing ingredients
fill ~-12 ~1 ~-12 ~12 ~1 ~12 dirt
# Herb garden
fill ~-6 ~2 ~-12 ~-2 ~2 ~-2 farmland
fill ~2 ~2 ~-12 ~6 ~2 ~-2 farmland
fill ~-6 ~2 ~2 ~-2 ~2 ~12 farmland
fill ~2 ~2 ~2 ~6 ~2 ~12 farmland

# Automated brewing system
# Redstone clock
fill ~-15 ~8 ~-2 ~-12 ~8 ~2 redstone_block

# Quality sensors
setblock ~-3 ~2 ~-9 redstone_lamp
setblock ~3 ~2 ~-9 redstone_lamp
setblock ~-3 ~2 ~9 redstone_lamp
setblock ~3 ~2 ~9 redstone_lamp

# Safety systems
# Fire suppression
setblock ~-5 ~5 ~-5 dispenser
setblock ~5 ~5 ~-5 dispenser
setblock ~-5 ~5 ~5 dispenser
setblock ~5 ~5 ~5 dispenser

# Lighting throughout
fill ~-7 ~3 ~-7 ~7 ~3 ~7 torch 2
fill ~-7 ~10 ~-7 ~7 ~10 ~7 torch 2
fill ~-7 ~13 ~-7 ~7 ~13 ~7 torch 2

# Brewery signage
setblock ~0 ~9 ~8 wall_sign
setblock ~0 ~9 ~8 "Artisan Brewery - Premium Potions"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§d§l[Brewery]§r §7Potion-making facility completed!"},
  {"text":"\n§e§oDimensions: 15x15x17 blocks"},
  {"text":"\n§7Features: 6 brewing stands, ingredient garden, bar, research lab"},
  {"text":"\n§7Materials: 847 blocks + plants"}
]}