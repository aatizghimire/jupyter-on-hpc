#!/bin/bash 
#SBATCH --comment=pytorch
#SBATCH --partition=gpu        # paration name based on sinfo command
#SBATCH --time=48:00:00        # walltime
#SBATCH --nodes=1             # the number of nodes 
#SBATCH --ntasks-per-node=1   # number of tasks per node
#SBATCH --cpus-per-task=8     # number of cpus per task
##SBATCH --gres=gpu:1          # number of gpus per node, since tuhpc has one gpu per node in 2025 [commeneted]

#removing the old port forwading
if [ -e port_forwarding_command ]
then
  rm port_forwarding_command
fi

#getting the port and node name
SERVER="`hostname`"
PORT_JU=$(($RANDOM + 10000 )) # some random number greaten than 10000

echo $SERVER
echo $PORT_JU 


## for Tribhuvan University HPC
echo "ssh -L localhost:8888:${SERVER}:${PORT_JU} ${USER}@hpc.tu.edu.np -p 7777" > port_forwarding_command
echo "ssh -L localhost:8888:${SERVER}:${PORT_JU} ${USER}@hpc.tu.edu.np -p 7777"

## for Advanced Material Research Laboratory Cluster
#echo "ssh -L localhost:${PORT_JU}:${SERVER}:${PORT_JU} ${USER}@202.70.90.211" > port_forwarding_command
#echo "ssh -L localhost:${PORT_JU}:${SERVER}:${PORT_JU} ${USER}@202.70.90.211"

echo "load module-environment"
module load gnu14 cuda

echo "execute jupyter"
source ~/.bashrc

conda activate large-scale-lm #add env name here !
cd /home/mdsaatiz/large-scale-lm  # the root/work directory of Jupyter lab/notebook
jupyter lab --ip=0.0.0.0 --port=${PORT_JU} --no-browser --NotebookApp.token=${USER} #jupyter token: your account ID 
echo "end of the job"
