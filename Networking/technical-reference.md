# 📚 Networking Technical Reference: Subnetting & Routing

This reference focuses on the mathematical and logical foundations of networking, including CIDR, Subnetting, NAT, and Routing protocols.

---

## 🔢 1. Binary Foundations
Computers communicate in **Binary (Base-2)**. In IPv4, every address is composed of four **8-bit octets** (32 bits total).

### **Octet Bit Values**
Each bit in an octet represents a decimal value based on its position (2^n):
| 128 | 64 | 32 | 16 | 8 | 4 | 2 | 1 |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |

**Binary Conversion Examples:**
* **192:** 11000000 (128 + 64)
* **168:** 10101000 (128 + 32 + 8)
* **255:** 11111111 (All bits "On")

---

## 🏗️ 2. Subnetting & CIDR (Classless Inter-Domain Routing)

Subnetting divides a large network into smaller, isolated "subnets" to improve security and reduce broadcast traffic.

### **CIDR Notation Logic (Example: 10.0.0.128/26)**
1. **Host Bits:** 32 (total) - 26 (prefix) = **6 bits** remaining for devices.
2. **Magic Number (Block Size):** 2^6 = **64 total addresses**.
3. **Network ID:** **10.0.0.128** (The "Street Name").
4. **Broadcast Address:** 128 + (64 - 1) = **10.0.0.191**.
5. **Usable Range:** **10.0.0.129 to 10.0.0.190** (62 usable hosts).

### **Quick Subnet Calculation Table**
| Subnet | Network ID | First Usable | Last Usable | Broadcast |
| :--- | :--- | :--- | :--- | :--- |
| **10.0.0.128/25** | 10.0.0.128 | 10.0.0.129 | 10.0.0.254 | 10.0.0.255 |
| **192.168.1.64/29**| 192.168.1.64| 192.168.1.65| 192.168.1.70 | 192.168.1.71 |
| **172.16.5.128/27**| 172.16.5.128| 172.16.5.129| 172.16.5.158 | 172.16.5.159 |

---

## 🌐 3. NAT (Network Address Translation)

NAT allows private networks to communicate with the public internet by translating internal IPs to a public-facing IP.

### **Types of NAT**
* **Static NAT:** One-to-one mapping. Used for web servers needing a permanent public IP.
* **Dynamic NAT:** Maps private IPs to a pool of available public IPs.
* **PAT (Port Address Translation):** Also called "NAT Overload." Maps multiple internal devices to **one** public IP using unique **Port Numbers**. 

---

## 🚦 4. Advanced Routing Protocols

Routing is the "GPS" that determines the path of data packets across the internet.

### **Dynamic Routing Heavyweights**
* **OSPF (Open Shortest Path First):**
    * **Type:** Interior Gateway Protocol (IGP).
    * **Logic:** Finds the "shortest path" within an organization using Link-State info.
    * **Benefit:** **Fast Convergence** (updates routes instantly if a link fails).
* **BGP (Border Gateway Protocol):**
    * **Type:** Exterior Gateway Protocol (EGP).
    * **Logic:** The "Protocol of the Internet." Routes traffic between different **Autonomous Systems (AS)**.
    * **Benefit:** Extreme control via **Routing Policies**.

---

## 🔧 5. Troubleshooting Checklist

| Issue | Symptom | Tools to Use |
| :--- | :--- | :--- |
| **Connectivity Loss** | Cannot reach server/web | `ping`, `ip addr`, Check cables |
| **Slow Network** | High latency/lag | `traceroute` (Identify slow "hops") |
| **DNS Failure** | IP works, domain doesn't | `nslookup`, `dig`, `/etc/resolv.conf` |
| **IP Conflict** | Intermittent connection | Check DHCP logs, `arp -a` |

### **Key Troubleshooting Commands**
```bash
# Test basic reachability
ping 8.8.8.8

# Map the path to a destination
traceroute google.com

# Check the local "phonebook"
cat /etc/hosts

**Reference Owener: Elmi Mohamud**
