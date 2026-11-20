# OPA policy example — block privileged containers in K8s manifests
package kubernetes.admission

deny[msg] {
    input.request.kind.kind == "Pod"
    some i
    input.request.object.spec.containers[i].securityContext.privileged
    msg := sprintf("container %q must not run privileged", [input.request.object.spec.containers[i].name])
}

deny[msg] {
    input.request.kind.kind == "Pod"
    some i
    not input.request.object.spec.containers[i].securityContext.runAsNonRoot
    msg := sprintf("container %q must run as non-root", [input.request.object.spec.containers[i].name])
}
