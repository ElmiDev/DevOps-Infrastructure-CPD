# 🛡️ OverTheWire: Bandit Challenge Walkthrough (Levels 0-13)

This document tracks my progress through the Bandit wargame, demonstrating hands-on proficiency with the Linux command line, security concepts, and data manipulation.

---

## 📑 Challenge Progress Table

| Level | Objective | Core Commands | Key Takeaways & DevOps Skills |
| :--- | :--- | :--- | :--- |

| **0 -> 1** | Retrieve password from `readme` file. | `cat readme` | Foundational file navigation and content inspection. |

| **1 -> 2** | Access file named `-` (special character). | `cat ./-` | Handling unusual filenames; avoiding command-line option confusion. |

| **2 -> 3** | Access file with spaces in the name. | `cat "spaces in this filename"` | Using quotes and relative paths to handle complex filesystem naming. |

| **3 -> 4** | Find password in a hidden file. | `ls -la`, `cd inhere` | Identifying hidden system files (starting with `.`) and directory traversal. |

| **4 -> 5** | Find human-readable file in a directory. | `file ./*` | Using the `file` command to determine data types in restricted directories. |

| **5 -> 6** | Find specific file size (1033 bytes). | `find . -type f -size 1033c` | Mastering the `find` command with size-specific flags. |

| **6 -> 7** | Search system-wide for specific user/group. | `find / -user bandit7 -group bandit6` | Global searching and using `2>/dev/null` to filter out permission errors. |

| **7 -> 8** | Find password next to word "millionth". | `grep "millionth" data.txt` | Pattern matching and targeted data extraction from large datasets. |

| **8 -> 9** | Find the only line that occurs once. | `sort data.txt \| uniq -u` | Piping commands for data organization and finding anomalies in logs. |

| **9 -> 10** | Extract human-readable strings from binary. | `strings data.txt` | Isolating readable data from binary files; useful for system troubleshooting. |

| **10 -> 11** | Decode Base64 encoded data. | `base64 -d` | Handling encoded data formats commonly used in transmissions. |

| **11 -> 12** | Decode ROT13 (Caesar Cipher). | `tr 'A-Za-z' 'N-ZA-Mn-za-m'` | Practical handling of simple text obfuscation and character translation. |

| **12 -> 13** | Reconstruct binary from hex/nested archives. | `xxd -r`, `gzip`, `bzip2`, `tar` | Advanced archive management; reconstructing files from hex dumps and nested compression. |

---

## 🛠️ Security Tools & Concepts Applied
* **Encoding/Encryption:** Base64 decoding and ROT13 translation.
* **File Forensics:** Identifying file types using `file` and extracting strings from binaries.
* **Stream Redirection:** Filtering error noise using `2>/dev/null` and using pipes (`|`) to chain logic.
* **Archive Decompression:** Working through multi-layered `tar`, `gz`, and `bz2` files.

---
**Reference Owner: Elmi Mohamud**
