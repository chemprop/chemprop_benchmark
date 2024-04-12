"""
Given a file path, concatenate test.csv, train.csv, and val.csv into a single
csv and generate a JSON file (named splits.json) with the indices for
each split.

Run
python3 v2ify_data.py data/*   
Do similarly for data_constraints.py
"""

import sys
import csv
import json

# print(sys.argv)
data_paths = sys.argv[1:]

for data_path in data_paths:
    test_end = None
    train_end = None
    val_end = None

    with (
        open(data_path + "/test.csv", "r") as _test,
        open(data_path + "/train.csv", "r") as _train,
        open(data_path + "/val.csv", "r") as _val,
        open(data_path + "/data.csv", "w") as _data,
    ):
        data = csv.writer(_data)

        test = csv.reader(_test)
        data.writerow(next(test))  # write header

        train = csv.reader(_train)
        next(train)  # remove header

        val = csv.reader(_val)
        next(val)  # remove header

        i = 0
        for i, row in enumerate(test):
            data.writerow(row)

        test_end = i
        i += 1
        for i, row in enumerate(train, i):
            data.writerow(row)

        train_end = i
        i += 1
        for i, row in enumerate(val, i):
            data.writerow(row)

        val_end = i

    with open(data_path + "/splits.json", "w") as _splits:
        splits = [
            {
                "test": "0-" + str(test_end),
                "train": str(test_end + 1) + "-" + str(train_end),
                "var": str(train_end + 1) + "-" + str(val_end),
            }
        ]
        json.dump(splits, _splits, indent=4)
