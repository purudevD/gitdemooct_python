print("My first python code")

import datetime
independence = datetime.date(2025, 8, 15)

import re
email_pattern = re.compile(r'[a-z0-9_]@[a-z]\.com')


import math
radius = 10

vol = math.pi * radius  ** 2
print(f'Volume of sphere where radius = {radius} is {vol}')


radius = 30
vol = math.pi  * radius  ** 2
print(f'Volume of sphere where radius = {radius} is {vol}')

from bs4 import BeautifulSoup

