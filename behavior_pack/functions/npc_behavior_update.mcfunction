# Architect NPC Behavior Pack - NPC Behavior Update
# Updates NPC states, animations, and interactions

# Update NPC following behavior
execute as @e[tag=architect_npc,tag=following] at @s run function architect:update_following_behavior

# Update NPC building state
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:update_building_state

# Reset NPC to idle when not working
execute as @e[tag=architect_npc,tag=!following,tag=!building_active] at @s run function architect:set_idle_state

# Handle NPC proximity to player
execute as @e[tag=architect_npc] at @s if entity @a[distance=..5] at @s run function architect:handle_player_proximity

# Update NPC animation variants
execute as @e[tag=architect_npc] at @s run function architect:update_npc_animation

# Check for interaction requests
execute as @e[tag=architect_npc] at @s if entity @a[tag=interaction_request] at @s run function architect:handle_interaction_request