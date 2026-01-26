# Architect NPC Behavior Pack - Main Initialization
# This function initializes all scoreboards, data storage, and core systems

# Core scoreboard objectives
scoreboard objectives add architect_queue dummy "Build Queue"
scoreboard objectives add architect_cost dummy "Build Cost" 
scoreboard objectives add architect_time dummy "Build Time"
scoreboard objectives add architect_builds dummy "Total Builds"
scoreboard objectives add architect_undo dummy "Undo Position"
scoreboard objectives add architect_status dummy "NPC Status"
scoreboard objectives add architect_material dummy "Material Check"
scoreboard objectives add architect_animation dummy "Animation Speed"
scoreboard objectives add architect_player dummy "Player ID"

# Data storage for multi-player support
scoreboard objectives add architect_owner dummy "NPC Owner"
scoreboard objectives add architect_queue_pos dummy "Queue Position"
scoreboard objectives add architect_build_type dummy "Build Type"
scoreboard objectives add architect_materials dummy "Materials Required"
scoreboard objectives add architect_time_left dummy "Time Remaining"

# Initialize global settings
scoreboard players set @a architect_animation 30
scoreboard players set @a architect_builds 0

# Set up world border bounds for safe building
gamerule worldborder false

# Welcome message
tellraw @a {"rawtext":[{"text":"§a§l[Architect NPC]§r §7Behavior Pack loaded successfully!"},{"text":"\n§eHold an emerald to make NPCs follow you."},{"text":"\n§bClick an NPC to open the build menu."},{"text":"\n§7Type /help architect for full command list."}]}

# Tag all existing NPCs
tag @e[type=architect:npc] add architect_npc

say Architect NPC Behavior Pack initialized successfully!