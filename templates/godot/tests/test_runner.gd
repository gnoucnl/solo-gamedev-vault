extends SceneTree
## Headless smoke test runner.
## Run:
##   godot --headless --path . --script res://tests/test_runner.gd
## Exit code is 1 if any check fails.

var failures: int = 0


func _init() -> void:
	print("== SOLO VAULT TEST RUNNER ==")
	_run_tests()
	_finish()


func _run_tests() -> void:
	_check(ResourceLoader.exists("res://scenes/main.tscn"), "main scene exists")
	# Add project-specific checks below, for example:
	# _check(FileAccess.file_exists("res://data/player.tres"), "player resource exists")


func _check(condition: bool, message: String) -> void:
	if condition:
		print("PASS: ", message)
	else:
		failures += 1
		push_error("FAIL: " + message)


func _finish() -> void:
	if failures > 0:
		printerr("TEST_RUNNER: %d failure(s)" % failures)
		quit(1)
	else:
		print("TEST_RUNNER: OK")
		quit(0)
