-include .env

.PHONY: check_env here_add
SHELL := /bin/bash
DOCKER_PS := $(shell $(DOCKER) ps 2> /dev/null)
K3_WH := $(shell which k3d 2> /dev/null)
KU_WH := $(shell which kubectl 2> /dev/null)
HE_WH := $(shell which helm 2> /dev/null)

check_env:
ifndef DOCKER
	$(error Environment variable DOCKER not set)
endif
ifndef K3_CLUSTERNAME
	$(error Environment variable K3_CLUSTERNAME not set)
endif
ifndef KU_NAMESPACE
	$(error Environment variable KU_NAMESPACE not set)
endif
ifndef DOCKER_PS
	$(error $(DOCKER) daemon is not running)
endif
ifndef K3_WH
	$(error k3d is not installed.)
endif
ifndef KU_WH
	$(error kubectl is not installed.)
endif
ifndef HE_WH
	$(error helm is not installed.)
endif

k8s_dash: check_env
	source ./make.sh && k8s-dash

here_add: check_env
	helm repo add kubernetes-dashboard https://kubernetes.github.io/dashboard
	helm repo add aigateway https://gitlab.com/api/v4/projects/gitlab-org%2fcharts%2fai-gateway-helm-chart/packages/helm/develchart/packages/helm/devel

hein_dash: check_env
	helm install -n $(KU_NAMESPACE) dashboard kubernetes-dashboard/kubernetes-dashboard

hein_ai: check_env
	helm install -n $(KU_NAMESPACE) aigateway aigateway/ai-gateway --version 0.5.0

he_ls: check_env
	helm list

here_unins: check_env
	@test $(NAME) || ( echo [Usage] make here_unins NAME=CHART_NAME; exit 1 )
	helm uninstall -n $(KU_NAMESPACE) $(NAME)

kuge_pod: check_env
	kubectl -n $(KU_NAMESPACE) get pods

ku_sa: check_env
	kubectl -n $(KU_NAMESPACE) apply -f admin-user.yml

k3_cr: check_env
	k3d cluster create $(K3_CLUSTERNAME)

k3_de: check_env
	k3d cluster delete $(K3_CLUSTERNAME)

k3_ls: check_env
	k3d cluster list