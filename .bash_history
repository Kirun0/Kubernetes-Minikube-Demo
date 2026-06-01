clear
sudo apt update -y
sudo apt install -y docker.io
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $USER
newgrp docker
curl -LO "https://dl.k8s.io/release/$(curl -L -s \
https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
kubectl version --client
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
minikube version
minikube start --driver=docker
clear 
kubectl get nodes
nano pod.yaml
kubectl create -f pod.yaml
kubectl get nodes
kubectl get pods
minikube ssh
kubectl get pods -o wide
minikube ssh
ls
kubectl log
kubectl logs 
kubectl logs nginx-pod-yaml
kubectl describe pod nxinx
kubectl describe pod nginx
