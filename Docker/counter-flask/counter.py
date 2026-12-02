from flask import Flask
import os
import socket
import redis

app = Flask(__name__)  


redis_host = os.getenv('REDIS_HOST', 'redis')
redis_port = int(os.getenv('REDIS_PORT', 6379))  
redis_client = redis.StrictRedis(host=redis_host, port=redis_port, db=0)


try:
    redis_client.ping()
    print("Connected to Redis")
except redis.ConnectionError as e:
    print("Could not connect to Redis:", e)

@app.route('/') 
def welcome():
    return 'Welcome to my Containers Challenge'

@app.route('/count')
def count():
    try:
        visits = redis_client.incr('visits')  
    except redis.ConnectionError:
        return 'Cannot Reach Redis right now', 503
    return f'This page has been visited {visits} times (served by {socket.gethostname()})'

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5002)  # 0.0.0.0 = listen on all interfaces, needed inside a container


