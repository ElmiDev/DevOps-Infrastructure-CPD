# 📚 Bash Scripting: Technical Reference

## 1. Script Architecture
A Bash script is a sequence of commands saved in a plain text file to automate tasks.

### **The Shebang (`#!`)**
The Shebang must be the absolute first line of the script. It tells the kernel which interpreter to use.
* `#!/bin/bash` -> Standard Bash.
* `#!/usr/bin/python3` -> Python 3.
* **Execution:** Must assign rights via `chmod +x script.sh` and run using `./script.sh`.

---

## 2. Variables and Parameters
Bash is **loosely typed**, meaning it doesn't require explicit data types.
* **Assignment:** `name="Elmi"` (No spaces around `=`).
* **Interpolation:** `echo "Hello $name"` inserts the variable value into the string.
* **Positionals:**
    * `$1`, `$2`...: Inputs passed to the script (e.g., `./script.sh arg1`).
    * `"$@"`: Accesses all parameters at once.

---

## 3. Decision Making (If/Else)
Decision logic uses specific comparison operators:

| Operator | Meaning | Operator | Meaning |
| :--- | :--- | :--- | :--- |
| `-eq` | Equals (Numeric) | `==` | Equals (String) |
| `-gt` | Greater Than | `!=` | Not Equal |
| `-lt` | Less Than | `-e` | File Exists |
| `-d` | Is Directory | `-r` | Is Readable |

---

## 4. Loops: For vs. While


* **For Loop (Definite):** Used when the number of items is known (e.g., a list of servers or files).
    * `for item in "${items[@]}"; do ... done`
* **While Loop (Indefinite):** Used for "polling" or waiting for a state change (e.g., waiting for a website to go live).
    * `while [ $status -ne 200 ]; do ... done`

---

## 5. Professional Safety Flags (Strict Mode)
To move from "scripts" to "production-grade automation," use these flags:

* **`set -e` (errexit):** Stops the script immediately if a command fails.
* **`set -u` (nounset):** Stops the script if it hits an undefined variable (prevents `rm -rf $EMPTY_VAR/`).
* **`set -o pipefail`:** If any command in a pipe (e.g., `cat | grep`) fails, the whole script reports failure.
* **`set -x` (xtrace):** Prints every command before executing (perfect for debugging).

---

## 6. Reusable Functions
Functions are "mini-scripts" defined once and called many times.
```bash
function_name() {
    # Logic goes here
    echo "Processing $1..."
}

# Call the function
function_name "Data"

**Reference Owner: Elmi Mohamud**
