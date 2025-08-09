class_name HitBox extends Area2D

signal Damaged(damage: int)

func TakeDamage(damage: int) -> void:
	print("take damage : ", damage)
	Damaged.emit(damage)
