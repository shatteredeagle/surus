extends CaptureScenario
## Energy full, low and gone, then the screen between runs and the run after it.


func _init() -> void:
	name = "RunLoop"


func play() -> void:
	var phase := scene as HoarderPhase
	phase.hud.show()
	phase.ping()
	await wait(0.8)
	await shot("01_full")
	phase.clock.drink(21.0)
	phase.clock.energy = 16.0
	phase.ping()
	await wait(0.8)
	await shot("02_low")
	phase.clock.energy = 0.01
	await wait(0.3)
	await shot("03_guarded")
	await wait(1.0)
	await shot("04_screen")
	phase.buy_upgrade(0)
	await wait(0.2)
	await shot("05_bought")
	phase.start_run()
	await wait(0.5)
	phase.ping()
	await wait(0.8)
	await shot("06_next_run")
