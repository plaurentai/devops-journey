# 🗺️ DevOps Learning Roadmap

Tick items off as you go (`- [x]`). Each phase ends with a **project** to prove the skill.

---

## Phase 1 — Linux & Networking
- [ ] File system, permissions, users & groups
- [ ] Processes, services (`systemd`), logs (`journalctl`)
- [ ] Package managers (`apt`, `yum`/`dnf`)
- [ ] SSH, keys, `scp`/`rsync`
- [ ] Networking: IP, DNS, ports, HTTP/HTTPS, TCP vs UDP
- [ ] Tools: `curl`, `dig`, `netstat`/`ss`, `ping`, `traceroute`
- [ ] 🛠️ **Project:** Set up a Linux VM web server (Nginx) and secure it

## Phase 2 — Git & Scripting
- [ ] Git: branching, merging, rebasing, resolving conflicts
- [ ] GitHub: pull requests, issues, code review
- [ ] Bash scripting: variables, loops, conditionals, functions
- [ ] Python basics for automation
- [ ] 🛠️ **Project:** Automation script (backups, log rotation, or health checks)

## Phase 3 — Containers
- [ ] Docker images, containers, volumes, networks
- [ ] Writing Dockerfiles (multi-stage builds)
- [ ] Docker Compose
- [ ] Container registries (Docker Hub, GHCR, ECR)
- [ ] 🛠️ **Project:** Containerize a multi-service app with Docker Compose

## Phase 4 — CI/CD
- [ ] CI/CD concepts: build, test, deploy, artifacts
- [ ] GitHub Actions workflows
- [ ] Jenkins pipelines (optional)
- [ ] 🛠️ **Project:** Pipeline that tests, builds and pushes a Docker image

## Phase 5 — Cloud (pick one first: AWS recommended)
- [ ] IAM, VPC, subnets, security groups
- [ ] Compute (EC2), storage (S3), databases (RDS)
- [ ] Load balancers, auto scaling
- [ ] Cost management & budgets ⚠️ (set billing alerts on day 1!)
- [ ] 🛠️ **Project:** Deploy a highly available web app on the cloud

## Phase 6 — Infrastructure as Code
- [ ] Terraform: providers, resources, state, modules, remote backend
- [ ] Ansible: inventory, playbooks, roles
- [ ] 🛠️ **Project:** Provision cloud infra with Terraform + configure with Ansible

## Phase 7 — Kubernetes
- [ ] Pods, Deployments, Services, Ingress
- [ ] ConfigMaps, Secrets, Volumes
- [ ] Helm charts
- [ ] Local clusters: `kind` / `minikube`; managed: EKS/AKS/GKE
- [ ] GitOps with Argo CD
- [ ] 🛠️ **Project:** Deploy an app to Kubernetes via a GitOps pipeline

## Phase 8 — Monitoring & Observability
- [ ] Metrics: Prometheus
- [ ] Dashboards: Grafana
- [ ] Logs: Loki or ELK stack
- [ ] Alerting
- [ ] 🛠️ **Project:** Monitoring stack for your Kubernetes app

## Phase 9 — DevSecOps
- [ ] Secrets management (Vault, cloud secret managers)
- [ ] Image scanning (Trivy), SAST in pipelines
- [ ] Least-privilege IAM
- [ ] 🛠️ **Project:** Add security scanning gates to your CI/CD pipeline

---

## 🏁 Capstone
- [ ] End-to-end project: code → CI/CD → Terraform-provisioned cloud → Kubernetes → monitoring, with a full write-up and architecture diagram
