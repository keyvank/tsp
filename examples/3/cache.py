def fetches(addresses):
    cached = None
    count = 0
    for address in addresses:
        block = address // 4
        if block != cached:
            cached = block
            count += 1
    return count

print(fetches(range(16)))
print(fetches(4*y+x for x in range(4) for y in range(4)))
