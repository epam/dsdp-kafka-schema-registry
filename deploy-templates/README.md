# kafka-schema-registry

![Version: 1.9.10](https://img.shields.io/badge/Version-1.9.10-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 1.9.10](https://img.shields.io/badge/AppVersion-1.9.10-informational?style=flat-square)
kafka-schema-registry
**Homepage:** <https://github.com/epam/dsdp-kafka-schema-registry>
## Maintainers

| Name | Email | Url |
| ---- | ------ | --- |
| DEV Team |  |  |
## Source Code

* <https://github.com/epam/dsdp-kafka-schema-registry>

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| container.envVars | object | `{}` |  |
| container.livenessProbe | object | `{}` |  |
| container.port | int | `8081` |  |
| container.readinessProbe | object | `{}` |  |
| container.resources.limits | object | `{}` |  |
| container.resources.requests | object | `{}` |  |
| container.securityContext | object | `{}` |  |
| defaultimage | string | `"confluentinc/cp-schema-registry"` |  |
| dnsPolicy | string | `"ClusterFirst"` |  |
| dnsWildcard | string | `"example.com"` |  |
| global.deploymentStrategy | string | `"Recreate"` |  |
| heapOptions | string | `"-Xms512M -Xmx512M"` |  |
| image.pullPolicy | string | `"Always"` |  |
| image.pullSecrets[0] | string | `"regcred"` |  |
| image.repository | string | `"kafka-schema-registry"` |  |
| image.tag | string | `"latest"` |  |
| imageTag | string | `"6.1.15"` |  |
| ingress.enabled | bool | `false` |  |
| ingress.ingressClassName | string | `""` |  |
| kafka.bootstrapServers | string | `"kafka-cluster-kafka-bootstrap:9092"` |  |
| kafka.tls.secretName | string | `"kafka-tls-jks"` |  |
| logLevel | string | `"info"` |  |
| nodeSelector | object | `{}` |  |
| podSecurityContext | object | `{}` |  |
| replicas | int | `1` |  |
| schedulerName | string | `"default-scheduler"` |  |
| service.port | int | `8081` |  |
| serviceAccount.create | bool | `true` |  |
| terminationGracePeriodSeconds | int | `30` |  |
