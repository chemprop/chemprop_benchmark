#!/bin/bash

results_dir=results_qm9_u0
data_path=../data/qm9/data.csv
splits_path=../data/qm9/splits.json

#Hyperparameter optimization
# chemprop hyperopt \
# -t regression \
# --data-path $data_path \
# --splits-file $splits_path
# --num-iters 30 \
# --epochs 50 \
# --aggregation norm \
# --search-parameter-keywords depth ffn_num_layers  hidden_size ffn_hidden_size dropout \
# --config-save-path $results_dir/config.json \
# --hyperopt-checkpoint-dir $results_dir \
# --log-dir $results_dir \
# --target-columns u0_atom 

#Training with optimized hyperparameters
chemprop train \
-t regression \
--data-path $data_path \
--splits-file $splits_path \
--epochs 50 \
--aggregation norm \
# --config-path $results_dir/config.json \
--save-dir $results_dir \
--ensemble-size 5 \
--save-preds \
--metrics mae \
--show-individual-scores \
--target-columns u0_atom 
