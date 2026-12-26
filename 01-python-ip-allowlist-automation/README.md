# Project 1: Automated IP Allow-List Management in Python

## Scenario
As a security analyst managing access controls for a restricted subnetwork, I needed an automated, error-free way to cross-reference an approved IP address file (`allow_list.txt`) against a list of revoked IP addresses (`remove_list`) and update the configuration file.

## Tools & Concepts Used
- **Language:** Python 3
- **Core Concepts:** File I/O (`with open()`), String Parsing (`.read()`, `.split()`, `.join()`), Iterative & Conditional Filtering (`for`, `if`), Function Encapsulation.

## How It Works
1. **Safe File Handling:** Opens `allow_list.txt` in read mode (`"r"`) using a `with` statement to ensure automatic resource cleanup.
2. **Data Parsing:** Converts the raw file text into a structured Python list using `.split()`.
3. **Automated Filtering:** Iterates through the IP addresses and removes any entry matching `remove_list` via `.remove()`.
4. **File Rewrite:** Joins the cleaned list back into a string and overwrites `allow_list.txt` in write mode (`"w"`).
