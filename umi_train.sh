#!/bin/bash
#SBATCH --account=aersp_crch_jxg1052
#SBATCH --job-name=umi_train
#SBATCH --partition=standard
#SBATCH --nodes=1
#SBATCH --ntasks=1
#SBATCH --cpus-per-task=8
#SBATCH --mem=64G
#SBATCH --time=40:00:00
#SBATCH --gres=gpu:a100:1
#SBATCH --output=%x.%j.out

# load whatever your environment needs
module load anaconda
conda activate umi_train

export LD_LIBRARY_PATH="$CONDA_PREFIX/lib:$LD_LIBRARY_PATH"

cd /storage/home/yvz6008/work/ws2/src/universal_manipulation_interface
python train.py --config-name=train_diffusion_unet_timm_umi_workspace task.dataset_path=diffusion_policy/Mydata/dataset.zarr.zip 

