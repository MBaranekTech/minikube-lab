#!/bin/bash

# Ensure local directory exists
sudo mkdir -p /mnt/data
sudo chmod 777 /mnt/data

# Start Minikube with resources
minikube start --cpus=4 --memory=8192 --driver=docker

# Enable Addons
minikube addons enable ingress