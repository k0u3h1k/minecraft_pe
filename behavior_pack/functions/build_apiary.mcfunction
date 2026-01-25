# Architect NPC Behavior Pack - Apiary Build Function  
# Bee farm system with automated honey collection - 15x15x10 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 7
scoreboard players set @e[tag=architect_npc] architect_time_left 400

# Apiary Foundation
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Main apiary building
# Foundation and walls
fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
fill ~-6 ~1 ~-6 ~-6 ~6 ~6 spruce_planks
fill ~6 ~1 ~-6 ~6 ~6 ~6 spruce_planks
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 spruce_planks
fill ~-6 ~1 ~6 ~6 ~6 ~6 spruce_planks

# Windows for ventilation
fill ~-5 ~2 ~-6 ~-5 ~5 ~-6 glass
fill ~5 ~2 ~-6 ~5 ~5 ~-6 glass
fill ~-5 ~2 ~6 ~-5 ~5 ~6 glass
fill ~5 ~2 ~6 ~5 ~5 ~6 glass

# Processing room interior
fill ~-5 ~1 ~-5 ~5 ~5 ~5 oak_planks

# Honey extraction equipment
setblock ~-3 ~2 ~-3 crafting_table
setblock ~3 ~2 ~-3 furnace
setblock ~0 ~2 ~-3 chest
setblock ~-3 ~2 ~0 brewing_stand
setblock ~3 ~2 ~0 cauldron

# Storage for bee products
fill ~-4 ~3 ~3 ~-2 ~3 ~4 chest
fill ~2 ~3 ~3 ~4 ~3 ~4 chest

# Floor 1 ceiling
fill ~-6 ~6 ~-6 ~6 ~6 ~6 spruce_planks

# Honey processing floor (Floor 2)
# Upper floor for equipment
fill ~-5 ~7 ~-5 ~5 ~7 ~5 spruce_planks
fill ~-5 ~8 ~-5 ~-5 ~10 ~5 spruce_planks
fill ~5 ~8 ~-5 ~5 ~10 ~5 spruce_planks
fill ~-5 ~8 ~-5 ~5 ~8 ~-5 spruce_planks
fill ~-5 ~8 ~5 ~5 ~10 ~5 spruce_planks

# Equipment room
fill ~-4 ~8 ~-4 ~4 ~9 ~4 oak_planks

# Automation equipment
setblock ~-2 ~9 ~-2 dropper
setblock ~2 ~9 ~-2 dropper
setblock ~-2 ~9 ~2 dropper
setblock ~2 ~9 ~2 dropper

# Bee hive collection system
# Central collection hub
fill ~0 ~8 ~-1 ~0 ~8 ~1 hopper

# Beehive placement areas (8 beehives)
# North side
setblock ~-4 ~2 ~-6 bee_hive
setblock ~4 ~2 ~-6 bee_hive
# East side
setblock ~6 ~2 ~-4 bee_hive
setblock ~6 ~2 ~4 bee_hive
# South side
setblock ~4 ~2 ~6 bee_hive
setblock ~-4 ~2 ~6 bee_hive
# West side
setblock ~-6 ~2 ~4 bee_hive
setblock ~-6 ~2 ~-4 bee_hive

# Automated honey collection system
# Collection hoppers under beehives
setblock ~-4 ~1 ~-6 hopper
setblock ~4 ~1 ~-6 hopper
setblock ~6 ~1 ~-4 hopper
setblock ~6 ~1 ~4 hopper
setblock ~4 ~1 ~6 hopper
setblock ~-4 ~1 ~6 hopper
setblock ~-6 ~1 ~4 hopper
setblock ~-6 ~1 ~-4 hopper

# Central collection system
fill ~-2 ~0 ~-2 ~2 ~0 ~2 stone
setblock ~0 ~1 ~0 hopper

# Flower gardens for bee food
# North garden
fill ~-8 ~1 ~-8 ~8 ~1 ~-6 dandelion
fill ~-8 ~1 ~-5 ~8 ~1 ~-3 poppy
# South garden  
fill ~-8 ~1 ~3 ~8 ~1 ~5 oxeye_daisy
fill ~-8 ~1 ~6 ~8 ~1 ~8 cornflower

# East garden
fill ~6 ~1 ~-8 ~8 ~1 ~8 sunflower
fill ~3 ~1 ~-8 ~5 ~1 ~8 azure_bluet

# West garden
fill ~-8 ~1 ~-8 ~-6 ~1 ~8 lilac
fill ~-5 ~1 ~-8 ~-3 ~1 ~8 rose_bush

# Protective fence around apiary
# North fence
fill ~-7 ~1 ~-7 ~7 ~1 ~-7 fence
# South fence
fill ~-7 ~1 ~7 ~7 ~1 ~7 fence
# East fence
fill ~7 ~1 ~-7 ~7 ~1 ~7 fence
# West fence
fill ~-7 ~1 ~-7 ~-7 ~1 ~7 fence

# Fence gates
setblock ~0 ~1 ~-7 fence_gate
setblock ~0 ~1 ~7 fence_gate
setblock ~7 ~1 ~0 fence_gate
setblock ~-7 ~1 ~0 fence_gate

# Bee breeding area
# Queen bee sanctuary
fill ~-3 ~1 ~-3 ~3 ~1 ~3 glass
setblock ~0 ~2 ~0 beehive

# Queen bee spawn point
setblock ~0 ~3 ~0 egg

# Apiary roof
fill ~-7 ~11 ~-7 ~7 ~11 ~7 oak_stairs
fill ~-5 ~12 ~-5 ~5 ~12 ~5 oak_stairs
fill ~-3 ~13 ~-3 ~3 ~13 ~3 oak_stairs

# Chimney for ventilation
fill ~2 ~11 ~2 ~2 ~16 ~2 brick

# Lighting throughout
fill ~-6 ~3 ~-6 ~6 ~3 ~6 torch 2

# Apiary signage
setblock ~0 ~7 ~7 wall_sign
setblock ~0 ~7 ~7 "Premium Bee Farm - 8 Hives"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§6§l[Apiary]§r §7Advanced bee farm system completed!"},
  {"text":"\n§e§oDimensions: 15x15x14 blocks"},
  {"text":"\n§7Features: 8 beehives, automated collection, processing facility"},
  {"text":"\n§7Materials: 723 blocks + flowers"}
]}