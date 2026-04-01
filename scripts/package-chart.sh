#!/bin/bash
cd helm
helm package myapp
helm repo index . --url https://your-helm-repo-url