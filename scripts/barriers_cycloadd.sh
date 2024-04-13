#!/bin/bash

results_dir=results_barriers_cycloadd
data_path=../data/barriers_cycloadd/data.csv
splits_path=../data/barriers_cycloadd/splits.json

#Hyperparameter optimization
# chemprop hyperopt \
# -t regression \
# --data-path $data_path \
# --splits-file $splits_path
# --num-iters 100 \
# --epochs 200 \
# --aggregation norm \
# --search-parameter-keywords depth ffn_num_layers hidden_size ffn_hidden_size dropout max_lr final_lr init_lr batch_size warmup_epochs \
# --config-save-path $results_dir/config.json \
# --hyperopt-checkpoint-dir $results_dir \
# --log-dir $results_dir \
# --reaction \
# --explicit-h \
# --smiles-column rxn_smiles \
# --target-columns G_act

#Training with optimized hyperparameters
chemprop train \
-t regression \
--data-path $data_path \
--splits-file $splits_path \
--epochs 200 \
--aggregation norm \
# --config-path $results_dir/config.json \
--save-dir $results_dir \
--explicit-h \
--ensemble-size 5 \
--save-preds \
--metrics mae \
--reaction-columns rxn_smiles \
--target-columns G_act

