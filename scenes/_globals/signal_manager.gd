extends Node

@warning_ignore("unused_signal") signal SpawnCompanion
@warning_ignore("unused_signal") signal SpawnPredator
@warning_ignore("unused_signal") signal StartGame
@warning_ignore("unused_signal") signal GameOver
@warning_ignore("unused_signal") signal LevelUp
@warning_ignore("unused_signal") signal FreeFlag
@warning_ignore("unused_signal") signal CamShake
@warning_ignore("unused_signal") signal SpawnFragments(amount: int, x: float)
@warning_ignore("unused_signal") signal SpawnProjectile(origin: Vector2, target: Vector2, resource: ProjectileResource)
@warning_ignore("unused_signal") signal AddFragments(amount: int)
@warning_ignore("unused_signal") signal SelectUpgrade(resource: UpgradeResource)
