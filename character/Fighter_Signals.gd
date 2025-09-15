extends Node

# Global variable to track if the player is attacking
var player_is_attacking: bool = false

# Call this function when the player starts an attack
func player_start_attack():
	player_is_attacking = true

# Call this function when the player finishes the attack
func player_end_attack():
	player_is_attacking = false
