# Architect NPC Behavior Pack - Build Confirmation System
# Handles build confirmation dialogs and approval process

# Main confirmation dialog
execute as @a[tag=confirm_build] at @s run function architect:show_confirmation_dialog

# Build approval process
execute as @a[tag=approve_build] at @s run function architect:process_build_approval

# Build rejection process
execute as @a[tag=reject_build] at @s run function architect:process_build_rejection

# Final confirmation check
execute as @a[tag=final_confirmation] at @s run function architect:final_confirmation_check

# Handle build cancellation
execute as @a[tag=cancel_build] at @s run function architect:cancel_build_process

# Process payment verification
execute as @a[tag=verify_payment] at @s run function architect:verify_build_payment

# Final build start authorization
execute as @a[tag=authorize_build] at @s run function architect:authorize_build_start