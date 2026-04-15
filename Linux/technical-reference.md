# 🐧 Linux Systems Technical Reference

This document serves as a foundational guide for Linux system administration, shell environments, and file system hierarchy for DevOps engineering.

---

## 🏗️ 1. The Shell & Execution Logic
The **Shell** is a command interpreter that acts as a middleman between the user and the operating system kernel.

### **Common Shells**
* **Bash (Bourne Again Shell):** The industry standard default.
* **Zsh:** Highly customizable with advanced auto-completion (Preferred in modern DevOps).
* **Fish:** Interactive shell with syntax highlighting and smart suggestions.

### **The Execution Process (The PATH)**
When you run a command like `ls`:
1. **Search:** The shell looks through directories listed in the **PATH** environment variable.
2. **Binary:** It locates the **Binary** (the compiled executable program).
3. **Execute:** The OS runs the binary and returns the output to your terminal.

> **Command Syntax:** `command [options] [arguments]`
> *Example:* `ls -a /etc` (`ls` is the command, `-a` is the option, `/etc` is the argument).

---

## 📂 2. Linux File System Hierarchy
Linux organizes everything into a tree structure starting from the **Root Directory (/)**.



| Directory | Purpose |
| :--- | :--- |
| **/** | **Root:** The top-level starting point of the entire system. |
| **/bin** | **Binaries:** Essential system commands (ls, cp, cd, ssh). |
| **/boot** | **Boot:** Files needed to start the system (Linux Kernel). |
| **/dev** | **Devices:** Files representing hardware (Disks, USBs). |
| **/etc** | **Configuration:** System-wide settings and startup scripts. |
| **/home** | **Users:** Personal directories for standard users (e.g., /home/ubuntu). |
| **/var** | **Variable:** Files that change frequently (Logs, Databases). |
| **/root** | **Superuser:** The home directory for the Root user. |

---

## 🛠️ 3. Core File & Directory Management

### **Navigation & Inspection**
* `pwd`: Print Working Directory (Shows where you are).
* `cd ..`: Move up one directory level.
* `ls -la`: List all files, including hidden ones (starting with a dot).
* `cat`: View the entire contents of a file.
* `head -n 5` / `tail -n 5`: View the first or last 5 lines of a file.

### **Manipulation**
* `mkdir -p`: Create nested directories (e.g., `mkdir -p project/src/bin`).
* `touch`: Create an empty file or update a timestamp.
* `cp -r`: Copy files or directories (Recursive flag `-r` required for folders).
* `mv`: Move or rename files and directories.
* `rm -r`: Remove files or directories (Delete permanently).

---

## 📝 4. Vim Editor Essentials
Vim is a terminal-based text editor essential for managing configuration files.

| Mode | Key | Action |
| :--- | :--- | :--- |
| **Command** | `Esc` | Default mode for navigation and commands. |
| **Insert** | `i` | Mode for typing and editing text. |
| **Visual** | `v` | Mode for selecting blocks of text. |
| **Save & Quit**| `:wq` | Save changes and exit. |
| **Force Quit** | `:q!` | Exit without saving changes. |

**Pro-Navigation:**
* `0` / `$` : Jump to the start or end of a line.
* `/word` : Search forward for a specific word.
* `dd` : Delete (cut) a whole line.
* `yy` / `p` : Copy (yank) and Paste a line.
* `u` : Undo last change.

---

## 🔐 5. Users, Groups, and Permissions

### **Administrative Power (Sudo)**
* **Sudo:** "Super User Do" gives temporary root privileges.
* **Granting Access:** `sudo usermod -aG sudo username` adds a user to the admin group.
* **Security:** Use `exit` to leave a sudo session; check logs in `/var/log/auth.log`.

### **Permissions (rwx)**
Permissions are viewed via `ls -l` and split into **User (u)**, **Group (g)**, and **Others (o)**.
* **Read (r):** 4
* **Write (w):** 2
* **Execute (x):** 1

**Setting Permissions:**
* `chmod u=rw,g=r,o=r filename`: Sets specific permissions (Read/Write for owner, Read for others).

---

## ⚙️ 6. Standard Streams & Environment

### **Standard Streams**
1. **stdin (0):** Input from the keyboard.
2. **stdout (1):** Normal output displayed on the screen.
3. **stderr (2):** Error messages displayed on the screen.

> **Redirection:**
> * `>` : Overwrite a file with output.
> * `>>` : Append output to the end of a file.
> * `|` : **Pipe** - Sends the output of one command to the input of another.

### **Environment Variables**
Settings that influence system behavior (e.g., `$PATH`, `$USER`, `$SHELL`).
* **Temporary:** `export VARIABLE="value"` (Lasts for the current session).
* **Permanent:** Add `export VARIABLE="value"` to `~/.zshrc` or `~/.bashrc` and run `source ~/.zshrc`.
* **View all:** Use `printenv` or `env`.

---
**Reference Owener:** Elmi Mohamud
