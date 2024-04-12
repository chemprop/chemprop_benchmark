import sys
import csv

data_paths = sys.argv[1:]

for data_path in data_paths:
    with (
        open(data_path + "/test_constraints.csv", "r") as _test,
        open(data_path + "/train_constraints.csv", "r") as _train,
        open(data_path + "/val_constraints.csv", "r") as _val,
        open(data_path + "/constraints.csv", "w") as _data,
    ):
        data = csv.writer(_data)

        test = csv.reader(_test)
        data.writerow(next(test))  # write header

        train = csv.reader(_train)
        next(train)  # remove header

        val = csv.reader(_val)
        next(val)  # remove header

        for row in test:
            data.writerow(row)

        for row in train:
            data.writerow(row)

        for row in val:
            data.writerow(row)
