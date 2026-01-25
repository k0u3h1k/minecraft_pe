# Architect NPC Behavior Pack - Origin Point Logic
# Sets the build origin point when player drops emerald near NPC

# Get the position where the player stopped following as origin point
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run function architect:save_origin_point

# Get the NPC's current position as fallback origin
execute as @e[tag=architect_npc] at @s run function architect:npc_position_origin

# Save coordinates for undo system
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run scoreboard players operation @s architect_undo = @s architect_player

# Broadcast that origin point has been set
execute as @a[tag=was_holding_emerald,tag=!holding_emerald] at @s run tellraw @a[distance=..10] {"rawtext":[{"text":"§b§l[Architect NPC]§r §7Origin point set at current location"}]}

# Enable build menu interaction for nearby players
execute as @a[distance=..5] at @s run function architect:enable_build_menu