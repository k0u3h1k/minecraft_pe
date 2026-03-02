# Architect NPC Data Pack - Main Initialization
# This function initializes all scoreboards, data storage, and core systems
# Runs automatically when the data pack loads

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

# Trigger objectives for click events
scoreboard objectives add architect_menu trigger "Menu Selection"
scoreboard objectives add architect_build trigger "Build Selection"
scoreboard objectives add architect_admin trigger "Admin Commands"

# Initialize global settings
scoreboard players set @a architect_animation 30
scoreboard players set @a architect_builds 0

# Welcome message
tellraw @a [{"text":"\n"},{"text":"[Architect NPC] ","color":"green","bold":true},{"text":"Data Pack loaded successfully!","color":"gray"},{"text":"\nHold an emerald to make NPCs follow you.","color":"yellow"},{"text":"\nClick an NPC to open the build menu.","color":"aqua"},{"text":"\nType /function architect:admin_panel for commands.","color":"gray"}]

# Announce initialization
say Architect NPC Data Pack initialized successfully!
