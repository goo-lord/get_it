extends Node
enum GameState {PLAYING, GAMEOVER}
enum EdgeState {EDGED, NOT_EDGED}
var time: float = 20.0
var edge_time: float	
var gamestate
var edging

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	gamestate = GameState.PLAYING
	edge_time = randfn(0.0, 10.0)
	edging = EdgeState.NOT_EDGED
	print(edge_time)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if gamestate == GameState.PLAYING:
		time -= delta
		print(time)
	if time <= 0:
		gamestate = GameState.GAMEOVER
	if time < edge_time:
		edging = EdgeState.NOT_EDGED
	if time > edge_time:
		edging = EdgeState.EDGED
	if Input.is_action_just_pressed("ui_accept"):
		gamestate = GameState.GAMEOVER
		if edging == EdgeState.NOT_EDGED:
			print("Failed to edge")
		if edging == EdgeState.EDGED:
			print("masterful edging!!!")
		print(edge_time)
		print(time)
		print(edging)
		
		
		
		
