[Personal Journal](../personal_journal) | [Personal Reflection](../personal_journal/personalReflection.md) 


# personal reflection

---
**NOTE**

* At the conclusion of the module, describe how you have progressed.
* What have you learnt that is new.
* What have you struggled with.
* What personal research have you done.
* What will you need to do next to consolidate your knowledge.

---

## How I have progressed

When I started this module I knew the theory of networking. I knew what DNS, DHCP, VPNs and firewalls were, and I had used Linux and virtual machines at university. But I had never built a complete automated system myself, and I had never thought about what it means to build the same thing 52 times a year without making mistakes.

Now I can build a lab from a Vagrantfile, write Ansible inventories and playbooks, install an operating system over the network with PXE, run applications in Docker and Kubernetes, set up a firewall with a VPN, and configure Cisco routers from one Ansible controller. More importantly, I understand how these parts fit together into one chain, from a change in Git to a working office.

The biggest change is in how I think. At the start, if something worked I was happy. Now I check whether it is repeatable, whether it is secure, and whether I could rebuild it from the files alone. A lot of my early work "worked" but would not pass that test.

## What I have learnt that is new

* **Infrastructure as Code.** Everything should live in files in Git, not in my memory. In Session 1 I destroyed my whole lab and rebuilt it from the Vagrantfile, and that was the moment it made sense to me.
* **Ansible.** Inventories, playbooks, ad-hoc commands and idempotency. The first time a second run showed `changed=0` in Session 7, I understood why this matters.
* **Core network services.** DNS and DHCP with dnsmasq and BIND9, generated from an Ansible inventory.
* **PXE.** A server can install itself over the network: DHCP, TFTP, HTTP, cloud-init and then Ansible.
* **Containers.** Dockerfiles, Docker Compose, and later Kubernetes, which replaced a pod I deleted without me doing anything.
* **Monitoring.** OpenNMS with a Minion that can reach a network the main server cannot.
* **Firewalls and VPNs.** OPNsense rules, my own certificate authority, and OpenVPN remote access.
* **Network automation.** GNS3 with three Cisco routers, all configured by playbooks after a small manual bootstrap.
* **Central identity.** OpenLDAP with SSSD, and then FreeIPA, where one user, group and sudo rule on the server controlled access on a separate client.

## What I struggled with

Most of my problems were not in the tools themselves. They were in the things around them.

* **Windows line endings.** CRLF broke the TFTP config in Session 4 and the Semaphore hook scripts in Session 7. It took me a long time to find the first time. The second time I recognised it straight away.
* **Networking between VMs.** Two default routes, a duplicate NAT rule, a wrong IP address and a client that still used the wrong DNS server. I learnt to debug from the bottom up: first the link, then the IP, then the name, then the service.
* **SSH.** Host keys, wrong users, password versus key login. In Session 10 the routers only offered the old `ssh-rsa` host key, and Ansible kept failing until I found the right setting.
* **Lab design.** In Session 9 my Windows laptop could already reach the firewall's LAN, so the VPN proved nothing. I had to redesign the network with a separate internal network before the test meant anything.
* **Docker networking.** A subnet clash in Session 6, and in Session 10 a GNS3 container image that would not start because of how it declared its volumes.
* **Knowing when something really works.** A green playbook that still used a password, a Minion that started but was unhealthy, a DNS server nobody was using. This was the hardest lesson.

I got through these by reading the error messages properly, checking the documentation, testing one thing at a time, asking in class, and writing everything down in my session notes so I would not make the same mistake twice.

## Personal research

* The official documentation for Ansible, Docker, Kubernetes, OPNsense, OpenNMS, Semaphore UI, FreeIPA and SSSD.
* RFCs where they mattered: RFC 2131 on why a rogue DHCP server is dangerous, RFC 8996 on why TLS 1.0 and 1.1 must not be used, and RFC 4513 on protecting LDAP logins with StartTLS.
* Academic papers on container performance, vulnerabilities in public Docker images, and security smells in IaC scripts. Hard-coded passwords were exactly what I found in my own Compose files.
* NIST's zero trust architecture, which shaped how I wrote about SSH keys and least privilege.
* The comparisons I needed for the report: Ansible against Puppet, OpenVPN against WireGuard, Gitea against GitLab, OpenNMS against Prometheus, and FreeIPA against OpenLDAP.

## What I need to do next

* **Fix the gaps I found in my own labs.** Move passwords into Ansible Vault, use a separate SSH key per host group, and log in to the routers with keys instead of passwords.
* **Finish the tests I did not complete.** End-to-end testing of the branch clients in GNS3, and SSH keys, HBAC rules and a replica in FreeIPA.
* **Practise on real hardware.** Everything I did was in a virtual lab. I want to try PXE and a firewall on physical machines.
* **Go deeper into Kubernetes**, especially Ingress, autoscaling and GitOps with a tool such as Argo CD.
* **Learn Terraform** and compare it with what I did with Vagrant and Ansible.
* **Build one project end to end on my own**, from a Git commit to a monitored service, without following a class example.

## Conclusion

This module changed how I see infrastructure. I used to think of servers and network devices as things you set up by hand. Now I see them as something you describe in files, review, and let the tools build. The labs were often frustrating, but the problems I had to fix taught me more than the parts that worked first time. I think these skills will help me in my placement year and in my goal of working in cyber security and infrastructure, where automation and security go together.
