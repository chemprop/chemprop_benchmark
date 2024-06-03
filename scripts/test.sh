#!/bin/bash

chemprop_dir=../../../chemprop  # location of chemprop directory, CHANGE ME

results_dir=results_hiv
train_path=../data/hiv/train.csv
val_path=../data/hiv/val.csv
test_path=../data/hiv/test.csv

#Hyperparameter optimization
chemprop hpopt \
-t classification \
--data-path $train_path \
--separate-val-path $val_path \
--separate-test-path $val_path \
--raytune-num-samples 30 \
--epochs 50 \
--aggregation norm \
--search-parameter-keywords depth ffn_num_layers  hidden_size ffn_hidden_size dropout \
--config-save-path $results_dir/config.json \
--hpopt-checkpoint-dir $results_dir \
--log-dir $results_dir 

#Training with optimized hyperparameters
chemprop train \
-t classification \
--data-path $train_path \
--separate-val-path $val_path \
--separate-test-path $test_path \
--epochs 50 \
--aggregation norm \
--config-path $results_dir/config.json \
--save-dir $results_dir \
--ensemble-size 5 \
--metrics prc
# --save-preds \

