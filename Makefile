# /home/mbednarc/sandbox/kcli/ocp-lab/Makefile
SECRETS := secrets.yml

.PHONY: create-toolbox-net delete-toolbox-net \
        create-toolbox-vm delete-toolbox-vm \
        create-hub-net delete-hub-net \
        create-hub-cluster delete-hub-cluster \
        create-spoke-net delete-spoke-net \
        create-spoke-cluster delete-spoke-cluster

# --- Toolbox ---
create-toolbox-net:
	kcli -d create plan -f toolbox/network.yml toolbox-net

delete-toolbox-net:
	kcli -d delete plan -y toolbox-net

create-toolbox-vm:
	kcli -d create plan -f toolbox/vm.yml --paramfile $(SECRETS) toolbox

delete-toolbox-vm:
	kcli -d delete plan -y toolbox

# --- Hub Cluster ---
create-hub-net:
	kcli -d create plan -f hub/network.yml hub-net

delete-hub-net:
	kcli -d delete plan -y hub-net

create-hub-cluster:
	kcli -d create plan -f hub/cluster.yml --paramfile $(SECRETS) hub

delete-hub-cluster:
	kcli -d delete plan -y hub

# --- Spoke Cluster ---
create-spoke-net:
	kcli -d create plan -f spoke/network.yml spoke-net

delete-spoke-net:
	kcli -d delete plan -y spoke-net

create-spoke-cluster:
	kcli -d create plan -f spoke/cluster.yml --paramfile $(SECRETS) spoke

delete-spoke-cluster:
	kcli -d delete plan -y spoke