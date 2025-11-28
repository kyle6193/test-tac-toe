extends Control

var board = []
var turn = "X"

func _ready():
	board = []
	# Iterate through each button in the GridContainer
	for button in $GridContainer.get_children():
		button.text = ""
		button.disabled = false
		# Create a bound Callable for _on_Button_pressed with the button as a parameter
		var callback = Callable(self, "_on_Button_pressed").bind(button)
		# Connect the "pressed" signal using the bound callable
		button.pressed.connect(callback)
		board.append(button)
	$Label.text = "Turn: " + turn

func _on_Button_pressed(button):
	# If cell is already taken, do nothing
	if button.text != "":
		return
	
	# Mark the cell with the current player's symbol
	button.text = turn
	
	# Check for a win
	if check_winner(turn):
		$Label.text = turn + " wins!"
		disable_buttons()
		return
		
	# Check for a draw
	if is_board_full():
		$Label.text = "It's a draw!"
		return
		
	# Swap turn
	turn = "O" if turn == "X" else "X"
	$Label.text = "Turn: " + turn

func check_winner(player):
	var b = []
	for button in board:
		b.append(button.text)
	# Define all winning line combinations (rows, columns, and diagonals)
	var lines = [
		[0, 1, 2], [3, 4, 5], [6, 7, 8], # rows
		[0, 3, 6], [1, 4, 7], [2, 5, 8], # columns
		[0, 4, 8], [2, 4, 6]             # diagonals
	]
	for line in lines:
		if b[line[0]] == player and b[line[1]] == player and b[line[2]] == player:
			return true
	return false

func is_board_full():
	for button in board:
		if button.text == "":
			return false
	return true

func disable_buttons():
	for button in board:
		button.disabled = true
