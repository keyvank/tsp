import socket
import struct

def receive(src, n):
    data = b""
    while len(data) < n:
        part = src.recv(n - len(data))
        if not part:
            raise EOFError()
        data += part
    return data

def relay(src, dst, n):
    dst.sendall(receive(src, n))


browser, client = socket.socketpair()
remote, website = socket.socketpair()
with browser, client, remote, website:
    # Version 5, one method, no authentication
    browser.sendall(bytes([5, 1, 0]))
    version, nmethods = receive(client, 2)
    methods = receive(client, nmethods)
    if version != 5 or 0 not in methods:
        raise ValueError("Unexpected greeting")
    client.sendall(bytes([5, 0]))
    print(list(receive(browser, 2)))

    # CONNECT, IPv4 address, port
    addr = socket.inet_aton("127.0.0.1")
    browser.sendall(bytes([5, 1, 0, 1]) + addr)
    browser.sendall(struct.pack("!H", 8000))

    if receive(client, 4) != bytes([5, 1, 0, 1]):
        raise ValueError("Unexpected request")
    ip = socket.inet_ntoa(receive(client, 4))
    port, = struct.unpack("!H", receive(client, 2))
    print(ip, port)
    if (ip, port) != ("127.0.0.1", 8000):
        raise ValueError("No such website!")

    # We already have a connection to our imaginary website
    client.sendall(bytes([5, 0, 0, 1]) + addr + struct.pack("!H", 9000))
    reply = receive(browser, 10)
    print("Success?", reply[1] == 0)

    browser.sendall(b"Hello!")
    relay(client, remote, 6)
    print(receive(website, 6))
    website.sendall(b"Hi!")
    relay(remote, client, 3)
    print(receive(browser, 3))
