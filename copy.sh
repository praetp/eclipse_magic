#!/bin/bash
set -e
./build.sh 
cp build/* /media/spetsnaz/9C33-6BBD/ML/scripts/
sudo umount /media/spetsnaz/9C33-6BBD/
echo "done ! remove the sd card"

