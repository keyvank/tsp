def pay(disk, stop):
    disk[2] -= 3
    if stop == "debit":
        return
    disk[0] += 3
    if stop == "credit":
        return
    disk[3].add(41)

for stop in ["debit", "credit"]:
    disk = [5, 5, 5, set()]
    pay(disk, stop)
    print(disk[:3], sum(disk[:3]), 41 in disk[3])

def restart(log):
    balances = [5, 5, 5]
    receipts = {}
    if log and log[-1][-1] != "commit":
        log.pop()  # discard an unfinished tail
    for number, src, dst, amount, marker in log:
        if number not in receipts:
            balances[src] -= amount
            balances[dst] += amount
            receipts[number] = (src, dst, amount)
    return tuple(balances), receipts

def send(log, order, stop=None):
    number, src, dst, amount = order
    balances, receipts = restart(log)
    if number in receipts:
        return receipts[number] == (src, dst, amount)
    if not 0 < amount <= balances[src]:
        return False
    log.append(order)
    if stop == "before commit":
        return
    log[-1] += ("commit",)
    if stop == "before reply":
        return
    return True

lunch = (41, 2, 0, 3)
for stop in ["before commit", "before reply", "after reply"]:
    log = []
    answer = send(log, lunch, stop)
    before = restart(log)[0]
    retry = send(log, lunch)
    print(stop, answer, before, retry, restart(log)[0])
