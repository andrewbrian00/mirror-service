{{- define "mirror-service.name" -}}
mirror-service
{{- end -}}

{{- define "mirror-service.fullname" -}}
{{ include "mirror-service.name" . }}
{{- end -}}