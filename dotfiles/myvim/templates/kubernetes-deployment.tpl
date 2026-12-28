apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{*camel_case_file*}}
spec:
  replicas: 1
  selector:
    matchLabels:
      app: web
  template:
    metadata:
      labels:
        app: web
    spec:
      containers:
      - name: web
        image: nginx:alpine
        # {{*cursor*}}
{{*end*}}