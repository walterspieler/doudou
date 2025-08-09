class_name State extends Node

## Sotres a reference to the player that this State belongs to.
static var doudou: Doudou

## What happends when the player enters this State
func Enter() -> void:
	pass
	
## What happends when the player leaves this State
func Exit() -> void:
	pass

## What happends when the player is processing
func Process(_delta: float) -> State:
	return null

## What happends when the player is physics processing
func Physics(_delta: float) -> State:
	return null

## What happends when the player is handling input
func HandleInput(_event: InputEvent) -> State:
	return null
