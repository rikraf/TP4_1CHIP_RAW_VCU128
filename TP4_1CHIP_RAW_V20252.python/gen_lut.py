#gen_lut.py
#Make a csv file with constants for testing the LUTs in TP4
out_file = "./results/Gain_LUT.csv"
f = open(out_file, 'w')
numrows = 512
numcols = 448
#define a region
min_row = 100
max_row = 300
min_col = 220
max_col = 350
#a value for inside the region and outside
inside_val = .7
outside_val = 2.11
for col in range(numcols):
    for row in range(numrows):
        if ((row >= min_row) & (row <= max_row) & (col >= min_col) & (col <= max_col)):
            f.write(str(inside_val))
        else:
            f.write(str(outside_val))
        if (row<numrows-1): f.write(',')
    f.write('\n')

f.close()