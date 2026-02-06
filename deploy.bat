@echo off
setlocal enabledelayedexpansion

set NAME=kubernetes-demo-api
set USERNAME=sudhanv
set IMAGE=%USERNAME%/%NAME%:latest

echo Building the Docker image...
docker build -t %IMAGE% .
if errorlevel 1 exit /b 1

echo Pushing the Docker image to Docker Hub...
docker push %IMAGE%
if errorlevel 1 exit /b 1

echo Applying Kubernetes manifests...
kubectl apply -f k8s/deployment.yaml
if errorlevel 1 exit /b 1

kubectl apply -f k8s/service.yaml
if errorlevel 1 exit /b 1

echo Getting pods...
kubectl get pods

echo Getting services...
kubectl get services

echo Fetching the main service
kubectl get services devops-kubernetes-api-service
