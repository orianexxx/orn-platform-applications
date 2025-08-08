{{/*
Expand the name of the chart.
*/}}
{{- define "orn-platform-applications-orchestration-k8s-dashboard.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "orn-platform-applications-orchestration-k8s-dashboard.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "orn-platform-applications-orchestration-k8s-dashboard.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "orn-platform-applications-orchestration-k8s-dashboard.labels" -}}
helm.sh/chart: {{ include "orn-platform-applications-orchestration-k8s-dashboard.chart" . }}
{{ include "orn-platform-applications-orchestration-k8s-dashboard.selectorLabels" . }}
app.kubernetes.io/version: {{ .Values.image.tag | replace "@" "_" | replace ":" "_" | trunc 63 | quote }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "orn-platform-applications-orchestration-k8s-dashboard.selectorLabels" -}}
app.kubernetes.io/name: {{ include "orn-platform-applications-orchestration-k8s-dashboard.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}
