# Exercise: Cluster Maintenance Resiliency with Pod Disruption Budgets (PDB) & Anti-Affinity

## Objective
Design and implement high-availability scheduling constraints and disruption protections for your Kubernetes workloads. You will configure **Pod Anti-Affinity** to eliminate single points of failure across worker nodes and declare a **PodDisruptionBudget (PDB)** to prevent voluntary cluster actions (e.g., node drains, cluster upgrades, autoscaler scale-downs) from causing service outages.

## Background & Scenario
Even if your `Deployment` has 3 replicas, health probes, and a tuned `RollingUpdate` strategy, your application can still experience a 100% outage due to two major real-world operational factors:

1. **Scheduling Anti-Pattern (Co-location):**
   By default, the Kubernetes scheduler (`kube-scheduler`) balances node resource utilization, not failure domains. If resource utilization is low on Node A, all 3 replicas might be placed on Node A. If Node A suffers hardware failure or reboot, your entire service drops.
2. **Voluntary Disruptions & Node Drains:**
   When a platform engineer or automated process updates a Kubernetes cluster (AMI rolling, kernel upgrades, node maintenance), it executes `kubectl drain`. Without a guardrail, the eviction API terminates all pods on the node at once, ignoring your service's real-time traffic needs.

A **PodDisruptionBudget (PDB)** acts as a safety contract between the application owner and cluster operators, ensuring the Eviction API strictly throttles pod evictions until new pods are verified ready.

## Architecture Diagram
```
              Cluster Operator / Autoscaler
                           │
                           ▼
                  kubectl drain node-1
                           │
                           ▼
                 ┌──────────────────┐
                 │  Eviction API    │
                 └─────────┬────────┘
                           │
                           ▼ Evaluates
                 ┌──────────────────────────────────────┐
                 │ PodDisruptionBudget (minAvailable: 2)│
                 └──────────────────┬───────────────────┘
                                    │
         ┌──────────────────────────┴──────────────────────────┐
         ▼ Allowed                                             ▼ Denied (Retries)
┌─────────────────────────────────┐                 ┌─────────────────────────────────┐
│ Node 1                          │                 │ Node 2                          │
│  - Pod Replica 1 (Evicted)      │                 │  - Pod Replica 2 (Running)      │
└─────────────────────────────────┘                 │  - Pod Replica 3 (Running)      │
                                                    └─────────────────────────────────┘
                                                     (Maintains quorum & availability)
```

## Requirements

### 1. High Availability Scheduling (Pod Anti-Affinity)
- Modify your application deployment specification to configure `affinity.podAntiAffinity`.
- Use `preferredDuringSchedulingIgnoredDuringExecution` or `requiredDuringSchedulingIgnoredDuringExecution` to instruct the scheduler not to place multiple replicas of the application on the same host:
  - Target topology key: `kubernetes.io/hostname`.
  - Target label selector: Match the app label of your deployment (`app: nginx`).
- Analyze the operational trade-off: Understand when to use soft anti-affinity (`preferred`) versus hard anti-affinity (`required`) in small clusters.

### 2. PodDisruptionBudget (PDB) Specification
- Create a standalone Kubernetes manifest for a `PodDisruptionBudget` in `apiVersion: policy/v1`.
- Target your deployment replicas using `spec.selector.matchLabels`.
- Choose and configure **one** of the two budget boundaries:
  - `minAvailable`: The minimum number or percentage of pods that must remain active and ready during voluntary eviction.
  - `maxUnavailable`: The maximum number or percentage of pods that can be unavailable during eviction.
- Ensure the budget aligns with your replica count (`replicas: 3`) so the cluster can evict at least one pod during rolling maintenance without deadlock.

### 3. Simulation & Real-World Troubleshooting
- Deploy your updated deployment and PDB to a multi-node cluster (or local test cluster such as `minikube` / `kind` with multiple nodes).
- Inspect pod placement across nodes:
  ```bash
  kubectl get pods -o wide
  ```
- Inspect PDB status and allowable disruptions:
  ```bash
  kubectl get pdb
  kubectl describe pdb <pdb-name>
  ```
- Simulate a voluntary disruption by draining a node hosting one of your application pods:
  ```bash
  kubectl drain <node-name> --ignore-daemonsets --delete-emptydir-data
  ```
- Observe how the eviction API interacts with the PDB and verify that eviction blocks or proceeds safely according to your budget.
- Uncordon the node after testing:
  ```bash
  kubectl uncordon <node-name>
  ```

### 4. Acceptance Criteria
- [ ] Validated PDB manifest with correct `apiVersion: policy/v1` and label selector.
- [ ] Pods are distributed across distinct nodes via anti-affinity rules.
- [ ] `kubectl get pdb` shows `ALLOWED DISRUPTIONS` corresponding accurately to your replica count and budget formula.
- [ ] During a simulated drain, service availability is maintained with zero downtime.

## Official Documentation References
- [Specifying a Disruption Budget for your Application](https://kubernetes.io/docs/tasks/run-application/configure-pdb/)
- [Disruptions in Kubernetes](https://kubernetes.io/docs/concepts/workloads/pods/disruptions/)
- [Assigning Pods to Nodes: Pod Anti-Affinity](https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#affinity-and-anti-affinity)
- [Safely Drain a Node](https://kubernetes.io/docs/tasks/administer-cluster/safely-drain-node/)

