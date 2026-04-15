# 🌐 Networking & Infrastructure Connectivity

This module documents the implementation of secure, scalable connectivity between public domains and cloud-native infrastructure. It bridges the gap between theoretical network protocols and practical cloud-ingress orchestration.

## 📂 Directory Structure

* **[technical-reference.md](./technical-reference.md):** High-level engineering notes on the OSI model, DNS propagation logic, and protocol analysis.
* **[labs/](./labs/):** Hands-on infrastructure deployments and connectivity validations.

---

## 🚀 Featured Implementation: Public Ingress Flow

### **[Nginx EC2 Deployment](./labs/nginx-ec2-deployment/)**
A production-standard deployment mapping `elmimo.co.uk` to AWS origin servers. This project demonstrates the full lifecycle of a request from the browser to the web server.

**Infrastructure Architecture:**
```mermaid
graph LR
    User((Public Traffic)) -- "Domain Resolution" --> CF[Cloudflare DNS]
    CF -- "Secure Origin Pull" --> AWS_SG{AWS Security Group}
    AWS_SG -- "Port 80/443" --> EC2[EC2 Instance]
    EC2 --> Nginx[Nginx Server]

**Reference Owner: Elmi Mohamud**
