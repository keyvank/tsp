import wave

with open("music.raw", "rb") as file:
    data = file.read()

with wave.open("music.wav", "wb") as file:
    file.setnchannels(1)
    file.setsampwidth(2)
    file.setframerate(44100)
    file.writeframes(data)

with wave.open("music.wav", "rb") as file:
    print(file.getnchannels(), file.getsampwidth())
    print(file.getframerate(), file.getnframes())
    assert file.readframes(file.getnframes()) == data
