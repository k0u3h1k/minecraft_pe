# Architect NPC Behavior Pack - Animation Control System
# Controls build animation speed and visual effects

# Update NPC animation states
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:update_building_animation

# Adjust animation speed based on player settings
execute as @a run function architect:get_animation_speed

# Apply animation effects to current build
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:apply_animation_effects

# Handle build progress visualization
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:show_build_progress

# Animate structure placement (block-by-block)
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:animate_block_placement

# Particle effects for building process
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:building_particle_effects

# Sound effects for construction
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:construction_sound_effects