# Architect NPC Behavior Pack - Nether Portal Hub Build Function
# Safe nether portal structure with frame - 15x15x10 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 17
scoreboard players set @e[tag=architect_npc] architect_time_left 600

# Nether Portal Hub Foundation
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 obsidian

# Portal chamber
# Foundation
fill ~-6 ~0 ~-6 ~6 ~0 ~6 obsidian
# Safety walls
fill ~-6 ~1 ~-6 ~-6 ~6 ~6 stone_bricks
fill ~6 ~1 ~-6 ~6 ~6 ~6 stone_bricks
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 stone_bricks
fill ~-6 ~1 ~6 ~6 ~6 ~6 stone_bricks

# Portal frame
# Obsidian frame for portal
fill ~-3 ~2 ~-4 ~-3 ~5 ~4 obsidian
fill ~3 ~2 ~-4 ~3 ~5 ~4 obsidian
fill ~-3 ~2 ~-4 ~3 ~2 ~-4 obsidian
fill ~-3 ~5 ~-4 ~3 ~5 ~-4 obsidian
fill ~-3 ~2 ~4 ~3 ~2 ~4 obsidian
fill ~-3 ~5 ~4 ~3 ~5 ~4 obsidian

# Portal interior
fill ~-2 ~3 ~-3 ~2 ~4 ~3 air

# Nether portal
setblock ~-2 ~3 ~-3 obsidian
setblock ~2 ~3 ~-3 obsidian
setblock ~-2 ~4 ~-3 obsidian
setblock ~2 ~4 ~-3 obsidian
fill ~-1 ~3 ~-3 ~1 ~4 ~-3 air

# Safety equipment room
# Equipment storage
fill ~-5 ~1 ~-5 ~-2 ~1 ~-2 stone_bricks
setblock ~-4 ~2 ~-4 chest
setblock ~-3 ~2 ~-4 chest
setblock ~-4 ~2 ~-3 chest
setblock ~-3 ~2 ~-3 chest

# Safety equipment
setblock ~-4 ~3 ~-4 fire_resistance_potion
setblock ~-3 ~3 ~-4 strength_potion
setblock ~-4 ~3 ~-3 speed_potion
setblock ~-3 ~3 ~-3 regeneration_potion

# Maintenance area
fill ~2 ~1 ~-5 ~5 ~1 ~-2 stone_bricks
setblock ~3 ~2 ~-4 crafting_table
setblock ~4 ~2 ~-4 furnace
setblock ~3 ~2 ~-3 cauldron
setblock ~4 ~2 ~-3 brewing_stand

# Portal control room
# Control panel area
fill ~-1 ~2 ~-1 ~1 ~2 ~1 quartz_block
setblock ~0 ~3 ~0 lever
setblock ~0 ~3 ~-1 redstone_lamp
setblock ~0 ~3 ~1 redstone_lamp

# Safety barriers
# Protective barriers around portal
fill ~-5 ~6 ~-5 ~5 ~6 ~5 stone_bricks
# Barrier gates
setblock ~0 ~7 ~-5 fence_gate
setblock ~0 ~7 ~5 fence_gate
setblock ~-5 ~7 ~0 fence_gate
setblock ~5 ~7 ~0 fence_gate

# Visitor waiting area
# Waiting benches
fill ~-4 ~1 ~5 ~4 ~1 ~5 stone_bricks
setblock ~-3 ~2 ~5 chair
setblock ~3 ~2 ~5 chair

# Information board
setblock ~0 ~3 ~5 wall_sign
setblock ~0 ~3 ~5 "Portal Hub - Safety Briefing Required"

# Portal monitoring station
# Observation deck
fill ~-3 ~7 ~-3 ~3 ~7 ~3 stone_bricks
setblock ~-2 ~8 ~-2 telescope
setblock ~2 ~8 ~-2 telescope
setblock ~-2 ~8 ~2 telescope
setblock ~2 ~8 ~2 telescope

# Monitoring equipment
setblock ~0 ~8 ~0 compass
setblock ~-1 ~8 ~0 map
setblock ~1 ~8 ~0 clock
setblock ~0 ~8 ~-1 beacon
setblock ~0 ~8 ~1 beacon

# Emergency equipment storage
# Emergency chest
setblock ~-6 ~2 ~0 chest
setblock ~6 ~2 ~0 chest
setblock ~0 ~2 ~6 chest
setblock ~0 ~2 ~-6 chest

# Emergency supplies
# Safety gear
setblock ~-6 ~3 ~0 iron_helmet
setblock ~6 ~3 ~0 iron_chestplate
setblock ~0 ~3 ~6 iron_leggings
setblock ~0 ~3 ~-6 iron_boots

# Tools for portal maintenance
setblock ~-6 ~4 ~0 iron_pickaxe
setblock ~6 ~4 ~0 iron_axe
setblock ~0 ~4 ~6 flint_and_steel
setblock ~0 ~4 ~-6 obsidian

# Portal infrastructure
# Support pillars
fill ~-4 ~1 ~-4 ~-4 ~6 ~-4 stone_bricks
fill ~4 ~1 ~-4 ~4 ~6 ~-4 stone_bricks
fill ~-4 ~1 ~4 ~-4 ~6 ~4 stone_bricks
fill ~4 ~1 ~4 ~4 ~6 ~4 stone_bricks

# Portal lighting
# Safety lighting
fill ~-6 ~3 ~-6 ~6 ~3 ~6 torch 2
# Portal glow
setblock ~-3 ~3 ~-4 glowstone
setblock ~3 ~3 ~-4 glowstone
setblock ~-3 ~4 ~-4 glowstone
setblock ~3 ~4 ~-4 glowstone

# Portal power system
# Redstone activation circuit
fill ~-5 ~8 ~-2 ~-3 ~8 ~2 redstone_block
# Control levers
setblock ~-4 ~9 ~0 lever
setblock ~-4 ~9 ~1 lever

# Safety systems
# Fire suppression sprinklers
setblock ~-5 ~5 ~-5 dispenser
setblock ~5 ~5 ~-5 dispenser
setblock ~-5 ~5 ~5 dispenser
setblock ~5 ~5 ~5 dispenser

# Emergency exit
# Secondary portal
fill ~6 ~2 ~-2 ~8 ~5 ~2 obsidian
fill ~7 ~3 ~-1 ~7 ~4 ~1 air
setblock ~7 ~3 ~-1 obsidian
setblock ~7 ~4 ~-1 obsidian
setblock ~7 ~3 ~1 obsidian
setblock ~7 ~4 ~1 obsidian
fill ~6 ~3 ~-1 ~6 ~4 ~-1 air
fill ~6 ~3 ~1 ~6 ~4 ~1 air

# Portal signage
setblock ~0 ~7 ~-7 wall_sign
setblock ~0 ~7 ~-7 "Nether Portal Hub - Maximum Safety Protocols"

# Roof structure
fill ~-7 ~9 ~-7 ~7 ~9 ~7 stone_stairs
fill ~-5 ~10 ~-5 ~5 ~10 ~5 stone_stairs
fill ~-3 ~11 ~-3 ~3 ~11 ~3 stone_stairs

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§4§l[Nether Portal Hub]§r §7Safe nether portal structure completed!"},
  {"text":"\n§e§oDimensions: 15x15x12 blocks"},
  {"text":"\n§7Features: Dual portal system, safety equipment, monitoring station"},
  {"text":"\n§7Materials: 847 blocks + obsidian"}
]}