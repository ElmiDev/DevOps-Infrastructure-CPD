# ⚡ Nginx Infrastructure: Domain Mapping & EC2 Deployment

**A hands-on validation of cost-effective cloud networking and DNS orchestration.**

## 📝 Project Overview
This lab demonstrates the end-to-end process of bridging a custom domain (`elmimo.co.uk`) with cloud compute resources. The objective was to deploy a functional web server while maintaining a **Zero-Cost Infrastructure** footprint by leveraging the AWS Free Tier.


## 🛠️ Implementation Steps
### **Step 1: Strategic Domain Procurement**
Acquired the domain `elmimo.co.uk` via **Cloudflare**. This provided a high-availability DNS management interface with a minimal capital expenditure of **$5.99**.


### **Step 2: Cost-Optimized Instance Provisioning**
Launched an **Amazon EC2** instance with a focus on budget-conscious deployment:
* **AMI:** Ubuntu 24.04 LTS (HVM)
* **Instance Type:** `t3.micro` (Utilizing the **AWS Free Tier** for $0/month infrastructure).
* **Security Group Configuration:**
    * **Port 22 (SSH):** Restricted to my personal IP for secure administration.
    * **Port 80 (HTTP):** Open to `0.0.0.0/0` for public web traffic.
    * **Port 443 (HTTPS):** Prepared for SSL/TLS encryption.


### **Step 3: Web Server Deployment via SSH**
Connected to the instance via SSH and executed the following commands to configure the Nginx environment:
```bash
# Update local package index
sudo apt update -y

# Install and enable Nginx service
sudo apt install -y nginx
sudo systemctl start nginx
sudo systemctl enable nginx


###**Step 4: DNS Orchestration (Cloudflare)
Identified the Public IPv4 address in the EC2 Instance Summary and configured the following records within the Cloudflare dashboard to ensure full domain coverage:

A-Record: Mapped the apex domain (elmimo.co.uk) directly to the AWS IPv4 address.

CNAME Record: Created a canonical name for the www subdomain, pointing it back to the apex domain (elmimo.co.uk).

(./dns-config.png)

###**Step 5: Propagation & Network Validation
Verified that the DNS changes had propagated globally by querying the domain from the local terminal:
nslookup elmimo.co.uk
The result successfully returned the AWS Public IP, confirming the handshake between Cloudflare and AWS was active.


###**Step 6: Web Server Personalization
After verifying the default Nginx installation, I customized the landing page to reflect the project's ownership and deployment status:
cd /var/www/html
sudo sh -c 'echo "<h1>Elmi’s Cloud Infrastructure - Live!</h1><p>This high-performance NGINX server was provisioned on an AWS EC2 instance as part of my pipeline.</p>" > index.html'


Technical Deep Dive: Why A-Record + CNAME?
During this deployment, I implemented a dual-record strategy:

The A-Record: Acts as the "source of truth," linking the domain to the physical IPv4 address of the server.

The CNAME: Ensures that users reaching www.elmimo.co.uk are routed to the root domain.

Benefit: If the EC2 IP address ever changes, I only need to update the A-Record. The CNAME automatically follows the root domain, reducing administrative overhead.


📸 Final Results & Verification
The image below confirms that the infrastructure is live, the security groups are correctly allowing traffic, and Nginx is serving the customized landing page over the public internet.

[Live Site Success](./success.png)

