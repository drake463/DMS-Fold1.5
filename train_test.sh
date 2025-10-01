python3 /u/project/lindert/zdrake/dmsfold_1.5/train_openfold.py \
	    /u/scratch/z/zdrake/dmsfold_training/mmcif_train/ \
	    /u/scratch/z/zdrake/dmsfold_training/alignment_db/ \
		/u/project/lindert/ehday/alphafold_dbs/pdb_mmcif/mmcif_files/ \
		/u/scratch/z/zdrake/dmsfold_training/training_output/dmsfold_test/ \
		1900-10-10 \
		--val_data_dir /u/scratch/z/zdrake/dmsfold_training/mmcif_val/ \
		--val_alignment_dir /u/scratch/z/zdrake/dmsfold_training/alignment_db/ \
		--kalign_binary_path /u/project/lindert/zdrake/kalign \
		--template_release_dates_cache_path /u/project/lindert/mbolz13/for_zach/template_release_cache.json \
		--deepspeed_config_path /u/scratch/z/zdrake/dmsfold_training/deepspeed_config_hrfold.json \
		--obsolete_pdbs_file_path /u/project/lindert/ehday/alphafold_dbs/pdb_mmcif/obsolete.dat \
		--use_small_bfd True \
		--train_chain_data_cache_path /u/scratch/z/zdrake/dmsfold_training/chain_data_cache.json \
		--seed 2185447 \
		--gpus 2 \
		--num_nodes 2 \
		--checkpoint_every_epoch \
		--train_epoch_len=10000 \
		--replace_sampler_ddp=True \
		--config_preset "model_5_ptm" \
		--log_lr \
		--wandb \
		--experiment_name Hoffman_DMS-Fold_Test_v2_multinode \
		--wandb_project Hoffman_DMS-Fold \
		--wandb_entity drake-463 \
        --resume_from_jax_params /u/project/lindert/zdrake/openfold/openfold/resources/params/params_model_5_ptm.npz \
		--precision bf16 \
		--alignment_index_path /u/scratch/z/zdrake/dmsfold_training/alignment_db/super.index \
		--enable_progress_bar True 