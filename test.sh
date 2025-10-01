

python3 predict_with_dmsfold.py \
    /u/project/lindert/zdrake/dmsfold_1.5/examples/fasta/ \
    /u/project/lindert/zdrake/dmsfold_1.5/examples/1PWT_A_dms.csv \
    --output_dir /u/project/lindert/zdrake/dmsfold_1.5/examples/output/ \
    --model_device cuda:0 \
    --openfold_checkpoint_path /u/project/lindert/zdrake/dmsfold_1.5/openfold/resources/dmsfold_weights.pt \
    --cpus 16 \
    --config_preset model_5_ptm \
    --use_precomputed_alignments \
    /u/project/lindert/zdrake/dmsfold_1.5/examples/
