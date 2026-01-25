# Architect NPC Behavior Pack - Main Tick Function
# Runs every tick to handle all NPC behaviors and player interactions

# Process each player individually for emerald detection and NPC management
execute as @a run function architect:emerald_detect

# Update NPC behaviors and animations
execute as @e[tag=architect_npc] run function architect:npc_behavior_update

# Process build queues for all active NPCs
execute as @e[tag=architect_npc] run function architect:queue_system

# Update build progress and animations
execute as @e[tag=architect_npc] run function architect:build_progress

# Handle multi-player NPC ownership and separation
execute as @e[tag=architect_npc] run function architect:multiplayer_support

# Performance monitoring and optimization
execute as @a run function architect:performance_monitor

# Process any pending undo requests
execute as @a run function architect:undo_processor

# Update dialogue UI states for active players
execute as @a run function architect:dialogue_state_update

# Clean up any stale data
execute as @e[tag=architect_npc] run function architect:cleanup_systems

# End of tick - this function runs every tick (20 times per second)