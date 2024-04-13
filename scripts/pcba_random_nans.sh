#!/bin/bash

results_dir=results_pcba_random_nans
data_path=../data/pcba_random_nans/data.csv
splits_path=../data/pcba_random_nans/splits.json

#Hyperparameter optimization
# chemprop hyperopt \
# -t classification \
# --data-path $data_path \
# --splits-file $splits_path
# --num-iters 30 \
# --epochs 50 \
# --aggregation norm \
# --search-parameter-keywords depth ffn_num_layers  hidden_size ffn_hidden_size dropout \
# --config-save-path $results_dir/config.json \
# --hyperopt-checkpoint-dir $results_dir \
# --log-dir $results_dir 

#Training with optimized hyperparameters
chemprop train \
-t classification \
--data-path $data_path \
--splits-file $splits_path \
--epochs 50 \
--aggregation norm \
# --config-path $results_dir/config.json \
--save-dir $results_dir \
--ensemble-size 5 \
--save-preds \
--metrics prc

