# Architect NPC Behavior Pack - Build Queue System
# Manages the queue of builds for each player and NPC

# Process build queue for each NPC
execute as @e[tag=architect_npc] at @s run function architect:process_npc_queue

# Check if current build is complete
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:check_build_complete

# Start next build in queue if available
execute as @e[tag=architect_npc,tag=!building_active] at @s run function architect:start_next_build

# Update build progress display
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:update_build_progress

# Handle build cancellation during construction
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:handle_build_cancellation

# Add structure to player's queue
execute as @a[tag=add_to_queue] at @s run function architect:add_structure_to_queue

# Remove structure from player's queue  
execute as @a[tag=remove_from_queue] at @s run function architect:remove_structure_from_queue

# Reorder queue positions
execute as @a[tag=reorder_queue] at @s run function architect:reorder_queue_positions

# Display queue status to player
execute as @a[tag=show_queue_status] at @s run function architect:display_queue_status