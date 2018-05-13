# HPC Training Session Scratch Notes

## Monday

```bash
#!/bin/bash
#SBATCH --mem=6G
#SBATCH --time=4-00:00:00     <--- 4 days
10:00 <--- 10 minutes
24 <---- 24 seconds
#SBATCH -n 8


module load python
date

mkdir ../output
python script.py../data/new_data >../output/daata_out.dat

date  #<--- don't do; can give faulty error code
```

-----

$ sbatch submission.sh
Submitted batch job 22507492

$ squeue -u keklund
JOBID    PARTITION   NAME     USER    ST     TIME NODES NODELIST(REASON)
22507492   general   submissi   keklund PD    0:00   1       (regNodeNotAvail, Unavailableodes:c[0523, 0530]


scancel

(a lot like LFS)

module avail         available

module load python/2.7.12      Put this in your bash script
module rm python/2.7.12         removes module

hostname

c1138.11.unc.edu

compute layer row 1138 col 11?

logout - exit - ctrl - D

sftp
rsync
scp

first time you run you don't know what it will do, but you can see the results for futures runs!
saccount

first time you run you should over allocate (just a bit)
then try to bring it down

no real need to specify output
slurm-%A.out           is default

State: Running, Pending, Completing, Cancelled, Failed
		R           PD           CG


interactive work is okay not great

info about resource use
sacct -u keklund

This is the way to get information about memory usage
sacct -u keklund --format=jobid,jobname.,maxrss,elapsed
sacct -u keklund --format=jobid,jobname.,maxrss,elapsed --units=G

sacct -u ... -S 0201       since febuary 1st

read about sacct (saccount)


date
main_job
date

^^^ don't do this!
use scommands to figure that stuff out
this way will mess up your error codes

google is your friend be weary of versions slurm changes quite a bit with version

sbatch --mail-user=sabenche@uncg.edu
sbatch --mail-type=FAIL                                       only email on fails

if you only send 5-10 really important jobs maybe you want

sbatch --mail-user=sabenche@uncg.edu     note to samy: check if any email works
sbatch --mail-type=END


 ------ Questions Session ------

Job arrays

JobID
[1-100]

won't wait for everything in job array to be ready (which is good, means less wait time)
single line in squeue -u uname

SBATCH --dependency=afterok:jobID

cat so/and/so/*.out > so/and/final_.out

wrapperScript

anything inline will override what's in the script

job1=`sbatch array.sh | cut -f 4 -d ' '`
sbatch --dependency=afterok:$job1 ./reduce.sh

Pending reason
(dependency)

scontrol show jobid *jobid*q

## Tuesday


Do not run processes on compute nodes as the job scheduler would not be aware of your usage
but you can request for an interactive session:

srun --pty /bin/bash

sbatch -n cores -N nodes

-o roachjm-%A-`date +%s`.log

windows:
MobaXTerm
Xming  -- be careful when you google this


App Cat and Citrix cover the same applications, but app cat will give you a better experience
xwin32
go to app cat (application catalog)
make sure to close out of VPN
sort by z to A !
install x-win32


using xwin32
click cancel through all the firewall dialogs


connection name is for your own reference

mac:
Xquartz

linux:
native will work just fine

onyenid
results of ls

graphics session
$ srun -n 1 -t 1:00:00 --pty              --x11=first matlab
                                     required         required     the cmd

MATLAB is selecting SOFTWARE OPENGL rendering.

rstudio
$ srun -n 1 -t 10:00 --pty --x11=first rstudio

sass
$

get to node via bash (allocate through interactive job)
then module add stata
then xstata command

Jeff UNC HPC
roachjm@email.unc.edu
or in the future:
research@unc.edu

Karl

If vpn is not available submit a ticket to IT Support.

Sidenote: NC State VCL support for UNCG is broken due to 2014 switch to mycloud.