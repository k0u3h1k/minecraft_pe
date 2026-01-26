# Architect NPC Behavior Pack - Follow Assignment Logic
# Assigns a specific NPC to follow a player holding an emerald

# Get player's name for ownership tracking
execute as @a[tag=holding_emerald] at @s run scoreboard players operation @s architect_owner = @s architect_player

# Set NPC ownership to following player
execute as @e[tag=architect_npc] at @s run scoreboard players operation @s architect_owner = @p architect_player

# Add following tag to the assigned NPC
tag @e[tag=architect_npc] add following

# Set NPC variant for animation state
execute as @e[tag=architect_npc,tag=following] at @s run variant @s 1

# Set NPC status to following
scoreboard players set @e[tag=architect_npc,tag=following] architect_status 1

# Broadcast status message
execute as @e[tag=architect_npc,tag=following] at @s run tellraw @a[distance=..10] {"rawtext":[{"text":"§a§l[Architect NPC]§r §7Following player with emerald"}]}