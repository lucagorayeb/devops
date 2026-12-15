# Exercise: Tuning Zero-Downtime Deployments, Health Probes & Graceful Shutdown

## Objective
Refactor and validate your Kubernetes `Deployment` manifest to resolve schema anomalies, configure inline HTTP health probes (`readinessProbe` and `livenessProbe`), tune the `RollingUpdate` strategy, and implement container lifecycle hooks to achieve genuine zero-downtime deployments under load.

## Background & Architectural Logic
In Kubernetes, declaring `replicas: 3` and triggering an image update does not automatically protect your users from dropped requests. Two distinct failure modes commonly trigger outages during rollouts:

1. **Premature Traffic Ingestion (Cold Start):**
   Without a configured `readinessProbe`, `kubelet` considers a container ready the instant its entrypoint process starts. Kubernetes immediately updates `Endpoints` / `EndpointSlice` objects, routing live traffic before the web server is listening or internal caches are warmed.

2. **The Endpoint Deregistration Race Condition:**
   When an old pod is terminated, the `SIGTERM` signal is dispatched to the container *simultaneously* as the control plane broadcasts endpoint removal to every node's `kube-proxy` (iptables/IPVS rules). If the container terminates before `kube-proxy` flushes iptables, clients will receive `Connection refused` (HTTP 502/504) on in-flight or newly dispatched packets. A `preStop` hook resolves this race condition.

## Architecture Diagram
```
Rolling Update Triggered
       │
       ├──> [1] Spawn New Pod
       │         └── State: ContainerCreating -> Running
       │         └── Readiness Probe checks GET /
       │         └── ONLY when Ready: Add to Service EndpointSlice
       │
       └──> [2] Terminate Old Pod
                 ├── Control Plane: Remove from EndpointSlice & sync iptables
                 └── Pod: Execute preStop hook (sleep delay) -> SIGTERM -> SIGKILL
```

## Requirements

### 1. Schema & Hierarchy Correction
- Inspect [nginx-deployment.yaml](file:///home/luca/documents/devops/exercises/zero_downtime_deployments/nginx-deployment.yaml) and correct structural errors:
  - Fix the selector label matching key casing (Kubernetes API schema expects camelCase).
  - Correct the indentation of `spec.template.spec`: ensure `metadata` and `spec` are sibling fields directly under `template`.
  - Validate your manifest syntax prior to applying using `kubectl apply --dry-run=client -f <file>`.

### 2. Inline HTTP Health Probes
- In your `Deployment` manifest, configure both probes directly on the NGINX container:
  - **Readiness Probe:**
    - Type: HTTP GET on port `80` at path `/`.
    - Parameters: Set `initialDelaySeconds`, `periodSeconds`, and `timeoutSeconds`.
  - **Liveness Probe:**
    - Type: HTTP GET on port `80` at path `/`.
    - Parameters: Ensure `initialDelaySeconds` is comfortably greater than the readiness probe, with a `failureThreshold` preventing rapid, unnecessary container restarts.

### 3. Explicit Rolling Update Strategy
- Under `spec.strategy`, explicitly declare `type: RollingUpdate`.
- Tune `rollingUpdate.maxSurge` and `rollingUpdate.maxUnavailable`:
  - Determine a configuration that ensures total service capacity never dips below 100% of the desired replica count during a rollout.
  - Set `minReadySeconds` to require newly ready pods to remain healthy for a brief interval before the controller proceeds to update the next replica.

### 4. Graceful Shutdown (`lifecycle.preStop`)
- Add a `preStop` lifecycle hook command that introduces a short delay (e.g., `sleep 5` to `sleep 10`) before NGINX receives `SIGTERM`.
- Ensure `terminationGracePeriodSeconds` is appropriately configured to allow both the `preStop` delay and the graceful NGINX shutdown to complete.

### 5. Verification & Acceptance Criteria
- [X] Run `kubectl apply --dry-run=client -f exercises/zero_downtime_deployments/nginx-deployment.yaml` and verify that the manifest passes schema validation with zero errors.
- [X] Apply the deployment and expose it via a Kubernetes Service (`kubectl expose deployment nginx-deployment --port=80 --type=ClusterIP` or `NodePort`).
- [ ] In one terminal, run a continuous request loop:
      `while true; do curl -s -o /dev/null -w "%{http_code}\n" http://<service-ip>:<port>; sleep 0.1; done`
- [ ] In a second terminal, trigger a rolling update (e.g., update image to `nginx:1.25-alpine`) and monitor the rollout:
      `kubectl rollout status deployment/nginx-deployment`
- [ ] Confirm that 100% of HTTP responses remain `200` throughout the entire update process.

## Official Documentation References
- [Kubernetes Deployments - Rolling Update](https://kubernetes.io/docs/concepts/workloads/controllers/deployment/#rolling-update-deployment)
- [Configure Liveness, Readiness and Startup Probes](https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/)
- [Container Lifecycle Hooks & PreStop](https://kubernetes.io/docs/concepts/containers/container-lifecycle-hooks/)
- [Pod Lifecycle and Termination Flow](https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle/#pod-termination)

