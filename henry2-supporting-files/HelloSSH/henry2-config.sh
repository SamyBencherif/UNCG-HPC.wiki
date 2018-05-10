#!/bin/csh
#BSUB -n 1										#number of cores
#BSUB -W 2										#Wall time
#BSUB -R "rusage[mem=10]  span[hosts=1]"		#Memory per core requested 10 mb
source /usr/local/apps/python/python2713.csh
#BSUB -o log/out.%J						#output file location
#BSUB -e log/err.%J						#error file location
python myprog.py							#code to run
