def convolve(sound, room):
    if not sound or not room:
        return []
    out = [0] * (len(sound) + len(room) - 1)
    for i, sample in enumerate(sound):
        for delay, reply in enumerate(room):
            out[i + delay] += sample * reply
    return out

print(convolve([2, 1, -1], [1, 0, 0.5]))
