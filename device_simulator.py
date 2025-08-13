import paho.mqtt.client as mqtt
import json, time, random

client = mqtt.Client()
client.connect("localhost", 1883, 60)

while True:
    data = {
        "device_id": "sensor-001",
        "temperature": round(random.uniform(20, 35), 1),
        "humidity": round(random.uniform(40, 80), 1)
    }
    client.publish("iot/sensors", json.dumps(data))
    time.sleep(5)
