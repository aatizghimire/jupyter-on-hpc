## Installing Conda
Once logging in to Tribhuvan University High Performance Computing, you will need to have either [Anaconda](https://www.anaconda.com/) or [Miniconda](https://docs.conda.io/en/latest/miniconda.html) installed on your scratch directory. Anaconda is distribution of the Python and R programming languages for scientific computing, aiming to simplify package management and deployment. Anaconda comes with +150 data science packages, whereas Miniconda, a small bootstrap version of Anaconda, comes with a handful of what's needed.

1. Check the Neuron system specification
```
[mdsaatiz@tuhpc:~]$ cat /etc/*release*
OpenHPC release 3 (EL_9)
HOME_URL="http://openhpc.community"
BUG_REPORT_URL="https://github.com/openhpc/ohpc/issues"
NAME="Rocky Linux"
VERSION="9.6 (Blue Onyx)"
ID="rocky"
ID_LIKE="rhel centos fedora"
VERSION_ID="9.6"
PLATFORM_ID="platform:el9"
PRETTY_NAME="Rocky Linux 9.6 (Blue Onyx)"
ANSI_COLOR="0;32"
LOGO="fedora-logo-icon"
CPE_NAME="cpe:/o:rocky:rocky:9::baseos"
HOME_URL="https://rockylinux.org/"
VENDOR_NAME="RESF"
VENDOR_URL="https://resf.org/"
BUG_REPORT_URL="https://bugs.rockylinux.org/"
SUPPORT_END="2032-05-31"
ROCKY_SUPPORT_PRODUCT="Rocky-Linux-9"
ROCKY_SUPPORT_PRODUCT_VERSION="9.6"
REDHAT_SUPPORT_PRODUCT="Rocky Linux"
REDHAT_SUPPORT_PRODUCT_VERSION="9.6"
Rocky Linux release 9.6 (Blue Onyx)
Rocky Linux release 9.6 (Blue Onyx)
Derived from Red Hat Enterprise Linux 9.6
Rocky Linux release 9.6 (Blue Onyx)
cpe:/o:rocky:rocky:9::baseos

```

2. Download Anaconda or Miniconda. Miniconda comes with python, conda (package & environment manager), and some basic packages. Miniconda is fast to install and could be sufficient for distributed deep learning training practices. 
```
# (option 1) Anaconda 
[mdsaatiz@tuhpc:~]$ cd /scratch/$USER  ## Note that $USER means your user account name on Neuron
[mdsaatiz@tuhpc:~]$ wget https://repo.anaconda.com/archive/Anaconda3-2022.10-Linux-x86_64.sh --no-check-certificate
```
```
# (option 2) Miniconda 
[mdsaatiz@tuhpc:~]$ cd /scratch/$USER  ## Note that $USER means your user account name on Neuron
[mdsaatiz@tuhpc:~]$ wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh --no-check-certificate
```

3. Install Miniconda. By default conda will be installed in your home directory, which has a limited disk space. You will install and create subsequent conda environments on your scratch directory. 
```
[mdsaatiz@tuhpc:~]$ chmod 755 Miniconda3-latest-Linux-x86_64.sh
[mdsaatiz@tuhpc:~]$ ./Miniconda3-latest-Linux-x86_64.sh

Welcome to Miniconda3 py39_4.12.0

In order to continue the installation process, please review the license
agreement.
Please, press ENTER to continue
>>>                               <======== press ENTER here
.
.
.
Do you accept the license terms? [yes|no]
[no] >>> yes                      <========= type yes here 

Miniconda3 will now be installed into this location:
/home/mdsaatiz/miniconda3        

  - Press ENTER to confirm the location
  - Press CTRL-C to abort the installation
  - Or specify a different location below

[/home/mdsaatiz/miniconda3] >>> /scratch/$USER/miniconda3  <======== type /scratch/$USER/miniconda3 here or on home directory
PREFIX=/scratch/mdsaatiz/miniconda3
Unpacking payload ...
Collecting package metadata (current_repodata.json): done
Solving environment: done

## Package Plan ##

  environment location: /scratch/mdsaatiz/miniconda3
.
.
.
Preparing transaction: done
Executing transaction: done
installation finished.
Do you wish to update your shell profile to automatically initialize conda?
This will activate conda on startup and change the command prompt when activated.
If you'd prefer that conda's base environment not be activated on startup,
   run the following command when conda is activated:

conda config --set auto_activate_base false

You can undo this by running `conda init --reverse $SHELL`? [yes|no]
[no] >>> yes         <========== type yes here
.
.
.
no change     /scratch/mdsaatiz/miniconda3/etc/profile.d/conda.csh
modified      /home/mdsaatiz/.bashrc

==> For changes to take effect, close and re-open your current shell. <==

Thank you for installing Miniconda3!
```

4. finalize installing Miniconda with environment variables set including conda path

```
[mdsaatiz@tuhpc:~]$ source ~/.bashrc    # set conda path and environment variables 
[mdsaatiz@tuhpc:~]$ conda config --set auto_activate_base false
[mdsaatiz@tuhpc:~]$ which conda
/scratch/$USER/miniconda3/condabin/conda
[mdsaatiz@tuhpc:~]$ conda --version
conda 24.3.0
```
## Creating a Conda Virtual Environment
You need to create a virtual envrionment for a large-scale language model tutorial.

1. Create a conda virtual environment with a python version 3.10
```
[mdsaatiz@tuhpc:~]$ conda create -n large-scale-lm python=3.12 -y
Channels:
 - defaults
Platform: linux-64
Collecting package metadata (repodata.json): done
Solving environment: done

## Package Plan ##

  environment location: /scratch/mdsaatiz/miniconda3/envs/large-scale-lm

  added / updated specs:
    - python=3.10
.
.
.
Preparing transaction: done
Verifying transaction: done
Executing transaction: done
#
# To activate this environment, use
#
#     $ conda activate large-scale-lm
#
# To deactivate an active environment, use
#
#     $ conda deactivate
```

2. Install PyTorch, jupyter, transformers and datasets
```
[mdsaatiz@tuhpc:~]$ module load gnu14 cuda
[mdsaatiz@tuhpc:~]$ conda activate large-scale-lm
(large-scale-lm) [mdsaatiz@tuhpc:~]$ pip install torch==2.5.0 torchvision==0.20.0 torchaudio==2.5.0 --index-url https://download.pytorch.org/whl/cu121
(large-scale-lm) [mdsaatiz@tuhpc:~]$ pip install jupyter transformers datasets torchgpipe deepspeed nltk pybind11
```


## Activate and Run jupyter hub into Cluster
The ```jupyter.slurm``` is slurm script to run jupyter hub on node but,
Check:
```
1. partition name : by $sinfo command, which nodes do you need
2. uncomment or edit the script based on need, such as module name, env name and working directory
```

```
[mdsaatiz@tuhpc]$ sbatch jupyter.slurm
Submitted batch job 1352
```

After submiting, it gives a file port_forwarding_command, on same directory, inside which contain port forwarding command, run this command on new terminal:
```
[mdsaatiz@tuhpc]$ cat port_forwarding_command
ssh -L localhost:8888:gpu:39437 mdsaatiz@hpc.tu.edu.np -p 7777
```

After, ruuning this port command go to browser. Run ```localhost:8888```, if ask for ```password``` or token type your ```YOUR_USERNAME```.



