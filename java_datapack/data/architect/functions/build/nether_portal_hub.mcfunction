# Architect NPC Data Pack - Nether Portal Hub Build Function
# Safe nether portal structure with frame - 15x15x12 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 19
scoreboard players set @s architect_time_left 600

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Nether Portal Hub Foundation
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 obsidian

# Portal chamber
# Foundation
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~6 obsidian
# Safety walls
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~6 ~6 stone_bricks
execute at @s run fill ~6 ~1 ~-6 ~6 ~6 ~6 stone_bricks
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 stone_bricks
execute at @s run fill ~-6 ~1 ~6 ~6 ~6 ~6 stone_bricks

# Portal frame
# Obsidian frame for portal
execute at @s run fill ~-3 ~2 ~-4 ~-3 ~5 ~4 obsidian
execute at @s run fill ~3 ~2 ~-4 ~3 ~5 ~4 obsidian
execute at @s run fill ~-3 ~2 ~-4 ~3 ~2 ~-4 obsidian
execute at @s run fill ~-3 ~5 ~-4 ~3 ~5 ~-4 obsidian
execute at @s run fill ~-3 ~2 ~4 ~3 ~2 ~4 obsidian
execute at @s run fill ~-3 ~5 ~4 ~3 ~5 ~4 obsidian

# Portal interior
execute at @s run fill ~-2 ~3 ~-3 ~2 ~4 ~3 air

# Safety equipment room
# Equipment storage
execute at @s run fill ~-5 ~1 ~-5 ~-2 ~1 ~-2 stone_bricks
execute at @s run setblock ~-4 ~2 ~-4 chest
execute at @s run setblock ~-3 ~2 ~-4 chest
execute at @s run setblock ~-4 ~2 ~-3 chest
execute at @s run setblock ~-3 ~2 ~-3 chest

# Maintenance area
execute at @s run fill ~2 ~1 ~-5 ~5 ~1 ~-2 stone_bricks
execute at @s run setblock ~3 ~2 ~-4 crafting_table
execute at @s run setblock ~4 ~2 ~-4 furnace
execute at @s run setblock ~3 ~2 ~-3 cauldron
execute at @s run setblock ~4 ~2 ~-3 brewing_stand

# Portal control room
# Control panel area
execute at @s run fill ~-1 ~2 ~-1 ~1 ~2 ~1 quartz_block
execute at @s run setblock ~0 ~3 ~0 lever
execute at @s run setblock ~0 ~3 ~-1 redstone_lamp
execute at @s run setblock ~0 ~3 ~1 redstone_lamp

# Safety barriers
# Protective barriers around portal
execute at @s run fill ~-5 ~6 ~-5 ~5 ~6 ~5 stone_bricks
# Barrier gates
execute at @s run setblock ~0 ~7 ~-5 oak_fence_gate
execute at @s run setblock ~0 ~7 ~5 oak_fence_gate
execute at @s run setblock ~-5 ~7 ~0 oak_fence_gate
execute at @s run setblock ~5 ~7 ~0 oak_fence_gate

# Visitor waiting area
# Waiting benches
execute at @s run fill ~-4 ~1 ~5 ~4 ~1 ~5 stone_bricks
execute at @s run setblock ~-3 ~2 ~5 oak_stairs
execute at @s run setblock ~3 ~2 ~5 oak_stairs

# Information board
execute at @s run setblock ~0 ~3 ~5 oak_wall_sign

# Portal monitoring station
# Observation deck
execute at @s run fill ~-3 ~7 ~-3 ~3 ~7 ~3 stone_bricks
execute at @s run setblock ~-2 ~8 ~-2 beacon
execute at @s run setblock ~2 ~8 ~-2 beacon
execute at @s run setblock ~-2 ~8 ~2 beacon
execute at @s run setblock ~2 ~8 ~2 beacon

# Monitoring equipment
execute at @s run setblock ~0 ~8 ~0 compass
execute at @s run setblock ~-1 ~8 ~0 map
execute at @s run setblock ~1 ~8 ~0 clock
execute at @s run setblock ~0 ~8 ~-1 beacon
execute at @s run setblock ~0 ~8 ~1 beacon

# Emergency equipment storage
# Emergency chest
execute at @s run setblock ~-6 ~2 ~0 chest
execute at @s run setblock ~6 ~2 ~0 chest
execute at @s run setblock ~0 ~2 ~6 chest
execute at @s run setblock ~0 ~2 ~-6 chest

# Tools for portal maintenance
execute at @s run setblock ~-6 ~4 ~0 iron_pickaxe
execute at @s run setblock ~6 ~4 ~0 iron_axe
execute at @s run setblock ~0 ~4 ~6 flint_and_steel
execute at @s run setblock ~0 ~4 ~-6 obsidian

# Portal infrastructure
# Support pillars
execute at @s run fill ~-4 ~1 ~-4 ~-4 ~6 ~-4 stone_bricks
execute at @s run fill ~4 ~1 ~-4 ~4 ~6 ~-4 stone_bricks
execute at @s run fill ~-4 ~1 ~4 ~-4 ~6 ~4 stone_bricks
execute at @s run fill ~4 ~1 ~4 ~4 ~6 ~4 stone_bricks

# Portal lighting
# Safety lighting
execute at @s run fill ~-6 ~3 ~-6 ~6 ~3 ~6 wall_torch
# Portal glow
execute at @s run setblock ~-3 ~3 ~-4 glowstone
execute at @s run setblock ~3 ~3 ~-4 glowstone
execute at @s run setblock ~-3 ~4 ~-4 glowstone
execute at @s run setblock ~3 ~4 ~-4 glowstone

# Portal power system
# Redstone activation circuit
execute at @s run fill ~-5 ~8 ~-2 ~-3 ~8 ~2 redstone_block
# Control levers
execute at @s run setblock ~-4 ~9 ~0 lever
execute at @s run setblock ~-4 ~9 ~1 lever

# Safety systems
# Fire suppression sprinklers
execute at @s run setblock ~-5 ~5 ~-5 dispenser
execute at @s run setblock ~5 ~5 ~-5 dispenser
execute at @s run setblock ~-5 ~5 ~5 dispenser
execute at @s run setblock ~5 ~5 ~5 dispenser

# Emergency exit
# Secondary portal
execute at @s run fill ~6 ~2 ~-2 ~8 ~5 ~2 obsidian
execute at @s run fill ~7 ~3 ~-1 ~7 ~4 ~1 air
execute at @s run setblock ~7 ~3 ~-1 obsidian
execute at @s run setblock ~7 ~4 ~-1 obsidian
execute at @s run setblock ~7 ~3 ~1 obsidian
execute at @s run setblock ~7 ~4 ~1 obsidian
execute at @s run fill ~6 ~3 ~-1 ~6 ~4 ~-1 air
execute at @s run fill ~6 ~3 ~1 ~6 ~4 ~1 air

# Roof structure
execute at @s run fill ~-7 ~9 ~-7 ~7 ~9 ~7 stone_bricks_stairs
execute at @s run fill ~-5 ~10 ~-5 ~5 ~10 ~5 stone_bricks_stairs
execute at @s run fill ~-3 ~11 ~-3 ~3 ~11 ~3 stone_bricks_stairs

# Portal signage
execute at @s run setblock ~0 ~7 ~-7 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Nether Portal Hub] ","color":"dark_red","bold":true},{"text":"Safe nether portal structure completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 15x15x12 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: Dual portal system, safety equipment, monitoring station","color":"gray"}]
tellraw @s [{"text":"Materials: 847 blocks + obsidian","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
