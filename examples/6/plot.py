from electronics import *

import matplotlib.pyplot as plt

times = [(j + 1) * DT for j in range(len(points))]
plt.plot(times, points)
plt.plot(times, other_points, "--")
plt.xlabel("Time (seconds)")
plt.ylabel("Collector voltage (V)")
plt.show()
