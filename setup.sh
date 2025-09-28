#! /bin/bash
kubectl create namespace sonarqube

kubectl taint nodes controlplane node-role.kubernetes.io/control-plane:NoSchedule-
kubectl apply -f postgresql-credentials.yaml
kubectl apply -f postgresql-deployment.yaml
kubectl apply -f postgresql-service.yaml

kubectl get pods -n sonarqube
echo "Waiting for PostgreSQL to be ready..."
echo "Connect to postgresql pod and create sonarqube database"
sleep 60

helm repo add sonarqube https://SonarSource.github.io/helm-chart-sonarqube
helm repo update
helm upgrade --install sonarqube sonarqube/sonarqube -n sonarqube -f values.yaml
helm list -n sonarqube