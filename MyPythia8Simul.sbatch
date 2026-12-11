#!/bin/bash -l
#SBATCH -J test_112326_v2                       #job name
#SBATCH --time=00-02:30:00                      #requested time (DD-HH:MM:SS)
#SBATCH -p batch,preempt                        #running on "batch" or "preempt" partition, wherever resource is available first
#SBATCH -N 1                                    #1 nodes #for many shared-memory programs,please leave -N as 1.
#SBATCH -n 2                                    #2 tasks total and 1 cpu per task, that gives you 2 cpu cores for this job
#SBATCH --mem=2g                                #requesting 2GB of RAM total for the number of cpus you requested
#SBATCH --output=test_112326_v2.%j.%N.out       #saving standard output to file, %j=JOBID, %N=NodeName
#SBATCH --error=test_112326_v2.%j.%N.err        #saving standard error to file, %j=JOBID, %N=NodeName
#SBATCH --mail-type=ALL    #email options
#SBATCH --mail-user=sam.venetianer@tufts.edu    #please make sure to use your own Tufts email

./MyPythia8Simul MyPythia8Simul_Main.cmnd -outroot test_112326_v2 > test_112326_v2.txt