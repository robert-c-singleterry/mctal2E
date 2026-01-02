#!/bin/csh
#
echo "********************  Running test for gcr00.m"
echo
fpm run --target mctal2E  -- build/dependencies/sato_coeff_data/ Data/gcr00.m 0 Data/male.dat Data/female.dat >& gcr00.log
#
#exit
#
echo "********************  Running test for gcr.m"
echo
fpm run --target mctal2E  -- build/dependencies/sato_coeff_data/ Data/gcr.m   0 Data/male.dat Data/female.dat >& gcr.log
#
#exit
#
echo "********************  Running test for spe.m"
echo
fpm run --target mctal2E  -- build/dependencies/sato_coeff_data/ Data/spe.m   0 Data/male.dat Data/female.dat >& spe.log
#
foreach file ( `ls -1 Out` )
    echo "Differences on output file: $file"
    diff -iEbwBy --width=164 --strip-trailing-cr --suppress-common-lines $file Out/$file
    rm $file
    echo "End Differences"
    echo
end
#
