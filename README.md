## Enable coverage

How can I enable code coverage for sonarqube scan in Jenkins pipeline for php project. In my Jenkinsfile I have configure repo mapping base on the following screenshots  in file11.png and added a stage as shown in file10.png. file2.png is the source repo configuratin. The build run successfully but I don't see any coverage repo in the sonarqube user interface. What extra step can I take to confirm the configuration?

```bash
git clone https://github.com/SonarSource/docker-sonarqube.git
cd docker-sonarqube/example-compose-files/sq-with-postgres/

sysctl -w vm.max_map_count=262144
docker-compose up -d

docker-compose ps
```

```bash
kubectl create namespace sonarqube

helm repo add sonarqube https://SonarSource.github.io/helm-chart-sonarqube
helm repo update
helm upgrade --install sonarqube sonarqube/sonarqube -n sonarqube -f values.yaml


kubectl get svc -n sonarqube sonarqube-sonarqube -o jsonpath='{.status.loadBalancer.ingress[0].ip}'

kubectl get svc -n sonarqube sonarqube-sonarqube -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'



kubectl create deployment postgresql --image=postgres --dry-run=client -o yaml > postgresql.yaml


kubectl -n sonarqube expose deployment postgresql --port 5432 --target-port 5432
kubectl -n sonarqube create secret generic postgres-credentials --from-literal=password=mysecretpassword

kubectl -n sonarqube exec -it postgresql-f6f54c59-kn45m -- bash
create database sonarqube;


kubectl get nodes -o json | jq '.items[].spec.taints'

kubectl taint nodes controlplane node-role.kubernetes.io/control-plane:NoSchedule-


```
