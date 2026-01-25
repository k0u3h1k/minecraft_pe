# Architect NPC Behavior Pack - Multi-Player Support
# Handles multiple players and NPC ownership

# Assign NPC to specific player
execute as @e[tag=architect_npc] at @s run function architect:assign_npc_owner

# Separate NPCs by player ownership
execute as @a at @s run function architect:filter_player_npcs

# Handle player-specific queues
execute as @a at @s run function architect:manage_player_queue

# Multi-player build coordination
execute as @a at @s run function architect:coordinate_multiplayer_builds

# Player NPC separation logic
execute as @e[tag=architect_npc] at @s run function architect:separate_player_npcs

# Team build functionality
execute as @a[tag=team_build] at @s run function architect:handle_team_builds

# Player disconnection handling
execute as @a[tag=disconnected] at @s run function architect:handle_player_disconnect