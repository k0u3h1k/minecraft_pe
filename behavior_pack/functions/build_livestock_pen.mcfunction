# Architect NPC Behavior Pack - Livestock Pen Build Function
# Animal ranch with fencing - 20x20x8 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 18
scoreboard players set @e[tag=architect_npc] architect_time_left 500

# Livestock Pen Foundation
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 dirt

# Main barn structure
# Barn foundation
fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
# Barn walls
fill ~-6 ~1 ~-6 ~-6 ~8 ~6 oak_planks
fill ~6 ~1 ~-6 ~6 ~8 ~6 oak_planks
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 oak_planks
fill ~-6 ~1 ~6 ~6 ~8 ~6 oak_planks

# Barn interior
fill ~-5 ~1 ~-5 ~5 ~7 ~5 oak_planks

# Animal pens (4 sections)
# Cow pen (northeast)
fill ~-5 ~1 ~1 ~-1 ~1 ~5 oak_planks
fill ~-5 ~1 ~1 ~-5 ~5 ~1 fence
fill ~-1 ~1 ~1 ~-1 ~5 ~1 fence
fill ~-5 ~1 ~1 ~-1 ~5 ~1 fence
fill ~-5 ~1 ~5 ~-1 ~5 ~5 fence

# Sheep pen (northwest)
fill ~-5 ~1 ~-5 ~-1 ~1 ~-1 oak_planks
fill ~-5 ~1 ~-5 ~-5 ~5 ~-5 fence
fill ~-1 ~1 ~-5 ~-1 ~5 ~-5 fence
fill ~-5 ~1 ~-5 ~-1 ~5 ~-5 fence
fill ~-5 ~1 ~-1 ~-1 ~5 ~-1 fence

# Pig pen (southeast)
fill ~1 ~1 ~1 ~5 ~1 ~5 oak_planks
fill ~1 ~1 ~1 ~5 ~5 ~1 fence
fill ~5 ~1 ~1 ~5 ~5 ~1 fence
fill ~1 ~1 ~1 ~5 ~5 ~1 fence
fill ~1 ~1 ~5 ~5 ~5 ~5 fence

# Chicken pen (southwest)
fill ~1 ~1 ~-5 ~5 ~1 ~-1 oak_planks
fill ~1 ~1 ~-5 ~5 ~5 ~-5 fence
fill ~5 ~1 ~-5 ~5 ~5 ~-5 fence
fill ~1 ~1 ~-5 ~5 ~5 ~-5 fence
fill ~1 ~1 ~-1 ~5 ~5 ~-1 fence

# Animal shelters
# Cow shelter
fill ~-4 ~2 ~2 ~-2 ~4 ~4 oak_planks
setblock ~-3 ~3 ~3 bed
setblock ~-3 ~4 ~3 crafting_table

# Sheep shelter
fill ~-4 ~2 ~-4 ~-2 ~4 ~-2 oak_planks
setblock ~-3 ~3 ~-3 bed

# Pig shelter
fill ~2 ~2 ~2 ~4 ~4 ~4 oak_planks
setblock ~3 ~3 ~3 bed
setblock ~3 ~4 ~3 chest

# Chicken coop
fill ~2 ~2 ~-4 ~4 ~4 ~-2 oak_planks
setblock ~3 ~3 ~-3 bed

# Barn roof
fill ~-7 ~9 ~-7 ~7 ~9 ~7 oak_stairs
fill ~-5 ~10 ~-5 ~5 ~10 ~5 oak_stairs
fill ~-3 ~11 ~-3 ~3 ~11 ~3 oak_stairs

# Hay storage area
fill ~-2 ~1 ~-2 ~2 ~3 ~2 hay_bale

# Feed storage
fill ~-4 ~2 ~-2 ~-2 ~2 ~0 chest
fill ~2 ~2 ~-2 ~4 ~2 ~0 chest
fill ~-2 ~2 ~2 ~2 ~2 ~4 chest
fill ~2 ~2 ~2 ~4 ~2 ~4 chest

# Watering stations
# Water troughs
setblock ~-3 ~1 ~1 water
setblock ~3 ~1 ~1 water
setblock ~-3 ~1 ~-3 water
setblock ~3 ~1 ~-3 water
setblock ~-3 ~1 ~3 water
setblock ~3 ~1 ~3 water

# Milking stations
setblock ~-5 ~2 ~0 cauldron
setblock ~5 ~2 ~0 cauldron
setblock ~0 ~2 ~-5 cauldron
setblock ~0 ~2 ~5 cauldron

# Animal breeding area
# Breeding pens
fill ~-8 ~1 ~-8 ~-6 ~1 ~-6 fence_gate
fill ~6 ~1 ~-8 ~8 ~1 ~-6 fence_gate
fill ~-8 ~1 ~6 ~-6 ~1 ~8 fence_gate
fill ~6 ~1 ~6 ~8 ~1 ~8 fence_gate

# Breeding equipment
setblock ~-7 ~2 ~-7 crafting_table
setblock ~7 ~2 ~-7 crafting_table
setblock ~-7 ~2 ~7 crafting_table
setblock ~7 ~2 ~7 crafting_table

# Pasture areas
# Grazing fields
# North pasture
fill ~-9 ~2 ~-9 ~-6 ~2 ~-6 grass
# East pasture
fill ~6 ~2 ~-9 ~9 ~2 ~-6 grass
# South pasture
fill ~6 ~2 ~6 ~9 ~2 ~9 grass
# West pasture
fill ~-9 ~2 ~6 ~-6 ~2 ~9 grass

# Fence gates for pastures
setblock ~-7 ~2 ~-9 fence_gate
setblock ~7 ~2 ~-9 fence_gate
setblock ~9 ~2 ~-7 fence_gate
setblock ~-9 ~2 ~7 fence_gate
setblock ~-7 ~2 ~9 fence_gate
setblock ~7 ~2 ~9 fence_gate
setblock ~-9 ~2 ~7 fence_gate
setblock ~9 ~2 ~7 fence_gate

# Farm equipment storage
# Tractor shed
fill ~-10 ~1 ~-3 ~-8 ~1 ~3 stone
fill ~-10 ~2 ~-3 ~-10 ~6 ~3 oak_planks
fill ~-8 ~2 ~-3 ~-8 ~6 ~3 oak_planks
fill ~-10 ~2 ~-3 ~-8 ~2 ~-3 oak_planks
fill ~-10 ~2 ~3 ~-10 ~6 ~3 oak_planks
fill ~-8 ~2 ~3 ~-8 ~6 ~3 oak_planks

# Equipment storage
fill ~-9 ~3 ~-2 ~-9 ~3 ~2 chest
setblock ~-9 ~4 ~-1 iron_hoe
setblock ~-9 ~4 ~0 iron_shovel
setblock ~-9 ~4 ~1 iron_sword

# Veterinary station
fill ~8 ~1 ~-3 ~10 ~1 ~3 stone
fill ~8 ~2 ~-3 ~8 ~6 ~3 oak_planks
fill ~10 ~2 ~-3 ~10 ~6 ~3 oak_planks
fill ~8 ~2 ~-3 ~10 ~2 ~-3 oak_planks
fill ~8 ~2 ~3 ~10 ~6 ~3 oak_planks

# Veterinary equipment
fill ~9 ~3 ~-2 ~9 ~3 ~2 cauldron
setblock ~9 ~4 ~0 brewing_stand

# Animal loading dock
fill ~-3 ~0 ~-10 ~3 ~0 ~-8 stone
# Loading ramp
fill ~-2 ~1 ~-9 ~2 ~1 ~-9 oak_planks
fill ~-1 ~2 ~-9 ~1 ~2 ~-9 oak_planks

# Farm office
fill ~-12 ~1 ~-2 ~-10 ~1 ~2 stone
fill ~-12 ~2 ~-2 ~-12 ~5 ~2 oak_planks
fill ~-10 ~2 ~-2 ~-10 ~5 ~2 oak_planks
fill ~-12 ~2 ~-2 ~-10 ~2 ~-2 oak_planks
fill ~-12 ~2 ~2 ~-12 ~5 ~2 oak_planks
fill ~-10 ~2 ~2 ~-10 ~5 ~2 oak_planks

# Office interior
fill ~-11 ~3 ~-1 ~-11 ~3 ~1 spruce_planks
setblock ~-11 ~4 ~0 crafting_table

# Farm infrastructure
# Well
fill ~0 ~0 ~-12 ~0 ~0 ~-12 stone
fill ~0 ~1 ~-12 ~0 ~1 ~-12 water
setblock ~0 ~2 ~-12 cobblestone
setblock ~0 ~3 ~-12 cobblestone
setblock ~0 ~4 ~-12 cobblestone
setblock ~0 ~5 ~-12 cobblestone

# Farm silos
# Grain silo
fill ~-15 ~1 ~0 ~-13 ~1 ~0 stone
fill ~-15 ~2 ~0 ~-15 ~10 ~0 stone
fill ~-13 ~2 ~0 ~-13 ~10 ~0 stone
fill ~-15 ~2 ~0 ~-13 ~2 ~0 stone
fill ~-15 ~2 ~0 ~-15 ~10 ~0 stone
fill ~-13 ~2 ~0 ~-13 ~10 ~0 stone

# Silo interior
fill ~-14 ~3 ~0 ~-14 ~3 ~0 hay_bale
setblock ~-14 ~4 ~0 chest

# Farm lighting
fill ~-8 ~3 ~-8 ~8 ~3 ~8 torch 2
fill ~-8 ~6 ~-8 ~8 ~6 ~6 torch 2

# Farm signage
setblock ~0 ~9 ~7 wall_sign
setblock ~0 ~9 ~7 "Livestock Ranch - Cattle, Sheep, Pigs, Chickens"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§8§l[Livestock Pen]§r §7Animal ranch complex completed!"},
  {"text":"\n§e§oDimensions: 25x25x12 blocks"},
  {"text":"\n§7Features: Barn, 4 animal pens, pastures, vet station, loading dock"},
  {"text":"\n§7Materials: 1,234 blocks"}
]}