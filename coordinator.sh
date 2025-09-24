#!/bin/bash
tableid=$1
num_per_group=$2
module load micromamba
eval "$(micromamba shell hook --shell bash)"
micromamba activate openalex_snapshot
mkdir -p /tmp/csv-files-${tableid}-${SLURM_ARRAY_TASK_ID}
python3 flatten-openalex-jsonl-arrayjob-gzlevel.py ${tableid} ${num_per_group} ${SLURM_ARRAY_TASK_ID}
mv /tmp/csv-files-${tableid}-${SLURM_ARRAY_TASK_ID} /xdisk/chrisreidy/baylyd/openalex_data/table_${tableid}_group_${SLURM_ARRAY_TASK_ID}
#python3 flatten-openalex-jsonl-arrayjob-gzlevel.py ${tableid} ${num_per_group} $3

