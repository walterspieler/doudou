class_name State_Idle extends State

@onready var walk: State_Walk = $"../Walk"
@onready var attack: State_Attack = $"../Attack"


## What happends when the player enters this State
func Enter() -> void:
	doudou.UpdateAnimation("idle")
	pass
	
## What happends when the player leaves this State
func Exit() -> void:
	pass

## What happends when the player is processing
func Process(_delta: float) -> State:
	if(doudou.direction != Vector2.ZERO):
		return walk
	doudou.velocity = Vector2.ZERO
	return null

## What happends when the player is physics processing
func Physics(_delta: float) -> State:
	return null

## What happends when the player is handling input
func HandleInput(event: InputEvent) -> State:
	if event.is_action_pressed('attack'):
		return attack
	return null
