#!/bin/bash -l
#$ -cwd                             # Run from current working directory
#$ -l h_rt=48:00:00                 # Walltime: 28 hours
#$ -l highp                         # High priority queue
#$ -l gpu=1                         # Number of GPUs
#$ -l L40S                          # Specific GPU model
#$ -l cuda=2                        # CUDA requirement
#$ -N dmsfold_training                # Job name
#$ -l h_vmem=4G
#$ -l h_data=4G
#$ -pe shared 32
#$ -j y                             # Join stdout and stderr
#$ -m be                            # Email at begin/end
#$ -M zacharydrake@g.ucla.edu         # Your email address

. /u/local/Modules/default/init/modules.sh
module load mamba/1.5.5
mamba activate /u/project/lindert/zdrake/mamba_envs/openfold_env
module load cuda/12.3

cd /u/project/lindert/zdrake/dmsfold_1.5

python3 /u/project/lindert/zdrake/dmsfold_1.5/train_openfold.py \
	    /u/scratch/z/zdrake/dmsfold_training/mmcif_train/ \
	    /u/scratch/z/zdrake/dmsfold_training/alignment_db/ \
		/u/scratch/e/ehday/OpenProteinSet/mmcif_files/ \
		/u/scratch/z/zdrake/dmsfold_training/training_output/dmsfold_test/ \
		1900-10-10 \
		--val_data_dir /u/scratch/z/zdrake/dmsfold_training/mmcif_val/ \
		--val_alignment_dir /u/scratch/z/zdrake/dmsfold_training/alignment_db/ \
		--kalign_binary_path /u/project/lindert/zdrake/kalign \
		--template_release_dates_cache_path /u/project/lindert/mbolz13/for_zach/template_release_cache.json \
		--deepspeed_config_path /u/scratch/z/zdrake/dmsfold_training/deepspeed_config_hrfold.json \
		--obsolete_pdbs_file_path /u/scratch/e/ehday/OpenProteinSet/obsolete.dat \
		--use_small_bfd True \
		--train_chain_data_cache_path /u/scratch/z/zdrake/dmsfold_training/chain_data_cache.json \
		--seed 2185447 \
		--gpus 2 \
		--num_nodes 1 \
		--checkpoint_every_epoch \
		--train_epoch_len=10000 \
		--config_preset "model_5_ptm" \
		--log_lr \
		--wandb \
		--experiment_name Hoffman_DMS-Fold_updated_final_v4 \
		--wandb_project Hoffman_DMS-Fold \
		--wandb_entity drake-463 \
        --resume_from_jax_params /u/project/lindert/zdrake/openfold/openfold/resources/params/params_model_5_ptm.npz \
		--precision bf16 \
		--alignment_index_path /u/scratch/z/zdrake/dmsfold_training/alignment_db/super.index
