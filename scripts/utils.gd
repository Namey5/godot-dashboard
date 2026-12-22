extends Node

## Clears a [Signal] of all its connections.
func clear_signal(_signal: Signal) -> void:
	for connection in _signal.get_connections():
		_signal.disconnect(connection.callable)
	
