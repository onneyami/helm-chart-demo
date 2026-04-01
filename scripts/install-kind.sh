#!/bin/bash
kind create cluster --name helm-demo
kubectl cluster-info --context kind-helm-demo