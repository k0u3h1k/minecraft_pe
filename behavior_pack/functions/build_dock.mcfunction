# Architect NPC Behavior Pack - Dock Build Function
# Waterfront building with boat storage - 20x20x15 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 15
scoreboard players set @e[tag=architect_npc] architect_time_left 800

# Dock Foundation (built over water)
fill ~-8 ~0 ~-8 ~8 ~0 ~8 oak_planks

# Main dock building
# Foundation over water
fill ~-6 ~1 ~-6 ~6 ~1 ~6 oak_planks
# Dock walls
fill ~-6 ~2 ~-6 ~-6 ~8 ~6 spruce_planks
fill ~6 ~2 ~-6 ~6 ~8 ~6 spruce_planks
fill ~-6 ~2 ~-6 ~6 ~2 ~-6 spruce_planks
fill ~-6 ~2 ~6 ~6 ~8 ~6 spruce_planks

# Dock interior
fill ~-5 ~2 ~-5 ~5 ~7 ~5 spruce_planks

# Boat storage area
# Boat slips (6 boat spaces)
setblock ~-4 ~3 ~-4 boat
setblock ~0 ~3 ~-4 boat
setblock ~4 ~3 ~-4 boat
setblock ~-4 ~3 ~0 boat
setblock ~0 ~3 ~0 boat
setblock ~4 ~3 ~0 boat

# Dock office
setblock ~0 ~3 ~3 crafting_table
setblock ~-2 ~3 ~3 chest
setblock ~2 ~3 ~3 chest
setblock ~0 ~4 ~3 furnace

# Dock master's quarters
setblock ~-4 ~3 ~4 bed
setblock ~4 ~3 ~4 bed

# Cargo storage
fill ~-5 ~5 ~-3 ~-3 ~5 ~-3 chest
fill ~3 ~5 ~-3 ~5 ~5 ~-3 chest
fill ~-5 ~5 ~3 ~-3 ~5 ~3 chest
fill ~3 ~5 ~3 ~5 ~5 ~3 chest

# Dock floor
fill ~-6 ~8 ~-6 ~6 ~8 ~6 spruce_planks

# Upper deck (Floor 2)
# Deck support
fill ~-7 ~9 ~-7 ~7 ~9 ~7 spruce_planks
# Upper deck walls
fill ~-7 ~10 ~-7 ~-7 ~12 ~7 spruce_planks
fill ~7 ~10 ~-7 ~7 ~12 ~7 spruce_planks
fill ~-7 ~10 ~-7 ~7 ~10 ~-7 spruce_planks
fill ~-7 ~10 ~7 ~7 ~12 ~7 spruce_planks

# Navigation room
fill ~-4 ~10 ~-4 ~4 ~10 ~4 spruce_planks
setblock ~0 ~11 ~0 crafting_table
setblock ~-2 ~11 ~0 chest
setblock ~2 ~11 ~0 chest
setblock ~0 ~11 ~2 map

# Telegraph system
setblock ~-3 ~11 ~-3 redstone_lamp
setblock ~3 ~11 ~-3 redstone_lamp
setblock ~-3 ~11 ~3 redstone_lamp
setblock ~3 ~11 ~3 redstone_lamp

# Upper deck observation area
fill ~-3 ~10 ~-3 ~3 ~10 ~3 oak_planks

# Dock roof
fill ~-8 ~13 ~-8 ~8 ~13 ~8 oak_stairs
fill ~-6 ~14 ~-6 ~6 ~14 ~4 oak_stairs
fill ~-4 ~15 ~-4 ~4 ~15 ~2 oak_stairs

# Dock pilings (support structure in water)
# Main pilings
fill ~-7 ~-2 ~-7 ~-7 ~0 ~-7 oak_log
fill ~7 ~-2 ~-7 ~7 ~0 ~-7 oak_log
fill ~-7 ~-2 ~7 ~-7 ~0 ~7 oak_log
fill ~7 ~-2 ~7 ~7 ~0 ~7 oak_log

# Additional support pilings
fill ~-3 ~-2 ~-3 ~-3 ~0 ~-3 oak_log
fill ~3 ~-2 ~-3 ~3 ~0 ~-3 oak_log
fill ~-3 ~-2 ~3 ~-3 ~0 ~3 oak_log
fill ~3 ~-2 ~3 ~3 ~0 ~3 oak_log

# Fishing pier extension
fill ~12 ~0 ~-6 ~20 ~0 ~6 oak_planks
# Fishing pier supports
fill ~13 ~-1 ~-5 ~13 ~1 ~5 oak_log
fill ~16 ~-1 ~-5 ~16 ~1 ~5 oak_log
fill ~19 ~-1 ~-5 ~19 ~1 ~5 oak_log

# Fishing stations
setblock ~13 ~1 ~0 chest
setblock ~16 ~1 ~0 chest
setblock ~19 ~1 ~0 chest

# Fish market
fill ~-12 ~0 ~-4 ~-8 ~0 ~4 stone
fill ~-12 ~1 ~-4 ~-12 ~5 ~4 spruce_planks
fill ~-8 ~1 ~-4 ~-8 ~5 ~4 spruce_planks
fill ~-12 ~1 ~-4 ~-8 ~1 ~-4 spruce_planks
fill ~-12 ~1 ~4 ~-12 ~5 ~4 spruce_planks
fill ~-8 ~1 ~4 ~-8 ~5 ~4 spruce_planks

# Fish market interior
fill ~-11 ~1 ~-3 ~-9 ~4 ~3 spruce_planks
setblock ~-10 ~2 ~0 cauldron
setblock ~-10 ~2 ~-1 cauldron
setblock ~-10 ~2 ~1 cauldron
setblock ~-10 ~3 ~0 crafting_table

# Harbor master office
fill ~-15 ~0 ~-2 ~-13 ~0 ~2 stone
fill ~-15 ~1 ~-2 ~-15 ~5 ~2 spruce_planks
fill ~-13 ~1 ~-2 ~-13 ~5 ~2 spruce_planks
fill ~-15 ~1 ~-2 ~-13 ~1 ~-2 spruce_planks
fill ~-15 ~1 ~2 ~-15 ~5 ~2 spruce_planks
fill ~-13 ~1 ~2 ~-13 ~5 ~2 spruce_planks

# Harbor master office interior
fill ~-14 ~1 ~-1 ~-14 ~4 ~1 spruce_planks
setblock ~-14 ~2 ~0 crafting_table
setblock ~-14 ~3 ~0 chest

# Dock equipment
# Crane system
fill ~-10 ~5 ~0 ~-8 ~8 ~0 spruce_log
# Crane arm
fill ~-10 ~8 ~-2 ~-10 ~8 ~2 spruce_log
# Crane hook
setblock ~-10 ~6 ~0 iron_ingot

# Ship repair area
fill ~10 ~0 ~-8 ~15 ~0 ~8 stone
setblock ~11 ~1 ~-6 anvil
setblock ~14 ~1 ~-6 anvil
setblock ~11 ~1 ~6 furnace
setblock ~14 ~1 ~6 furnace

# Harbor infrastructure
# Lighthouse tower
fill ~20 ~0 ~0 ~22 ~0 ~0 stone
fill ~20 ~1 ~0 ~20 ~15 ~0 stone
fill ~22 ~1 ~0 ~22 ~15 ~0 stone
fill ~20 ~1 ~0 ~22 ~1 ~0 stone

# Lighthouse beacon
setblock ~21 ~16 ~0 beacon
setblock ~21 ~17 ~0 redstone_lamp

# Harbor buoys
setblock ~-15 ~0 ~-15 boat
setblock ~15 ~0 ~-15 boat
setblock ~-15 ~0 ~15 boat
setblock ~15 ~0 ~15 boat

# Water features
# Marina slips (additional boat storage)
fill ~-20 ~0 ~-4 ~-12 ~0 ~4 oak_planks
# Marina support posts
fill ~-19 ~-1 ~-3 ~-19 ~2 ~-3 oak_log
fill ~-16 ~-1 ~-3 ~-16 ~2 ~-3 oak_log
fill ~-13 ~-1 ~-3 ~-13 ~2 ~-3 oak_log
fill ~-19 ~-1 ~3 ~-19 ~2 ~3 oak_log
fill ~-16 ~-1 ~3 ~-16 ~2 ~3 oak_log
fill ~-13 ~-1 ~3 ~-13 ~2 ~3 oak_log

# Harbor signage
setblock ~0 ~9 ~-8 wall_sign
setblock ~0 ~9 ~-8 "Commercial Harbor & Marina"

# Dock lighting
fill ~-6 ~4 ~-6 ~6 ~4 ~6 torch 2
fill ~-6 ~11 ~-6 ~6 ~11 ~6 torch 2
fill ~-15 ~3 ~-4 ~-13 ~3 ~4 torch 2
fill ~12 ~2 ~-6 ~15 ~2 ~6 torch 2

# Water access ladders
fill ~-8 ~0 ~-7 ~-7 ~0 ~-7 ladder
fill ~8 ~0 ~7 ~7 ~0 ~7 ladder
fill ~0 ~0 ~-8 ~0 ~0 ~-7 ladder
fill ~0 ~0 ~8 ~0 ~0 ~7 ladder

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§1§l[Dock]§r §7Waterfront harbor complex completed!"},
  {"text":"\n§e§oDimensions: 22x22x18 blocks"},
  {"text":"\n§7Features: 6 boat slips, fishing pier, fish market, lighthouse, marina"},
  {"text":"\n§7Materials: 1,156 blocks + water access"}
]}