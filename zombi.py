import os
import time

padre = os.getpid()
hijo = os.fork()

if hijo == 0:
    os._exit(0) # el hijo termina enseguida

print(f"Padre: {padre} Hijo (zombi): {hijo}")
time.sleep(60) # el padre no llama a wait(): el hijo queda zombi
