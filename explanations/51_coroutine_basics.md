# Explanation for Exercise 51: Coroutine Basics

Coroutines are cooperative threads. create() makes one, resume() starts/resumes it, yield() suspends it. A running coroutine is 'running', a yielded one is 'suspended', and a finished one is 'dead'. Dead coroutines cannot be resumed.
