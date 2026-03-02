# Architect NPC Data Pack - NPC Interaction Handler
# Handles player interactions with the Architect NPC

# Check if player right-clicked the NPC (using a carrot_on_a_stick interaction)
# In Java, we use trigger objectives for menu navigation

# Open main menu for interacting player
execute as @p at @s run function architect:dialog_main
