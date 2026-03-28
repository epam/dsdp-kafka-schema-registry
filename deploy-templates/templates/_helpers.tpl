{{- define "kafka-schema-registry.name" }}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "kafka-schema-registry.chart" }}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "kafka-schema-registry.labels" }}
helm.sh/chart: {{ include "kafka-schema-registry.chart" . }}
{{ include "kafka-schema-registry.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "kafka-schema-registry.selectorLabels" }}
app.kubernetes.io/name: {{ include "kafka-schema-registry.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "kafka-schema-registry.serviceAccountName" }}
{{- if .Values.serviceAccount.create }}
{{- default (include "kafka-schema-registry.name" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}
