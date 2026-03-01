#install stress
sudo apt install -y stress

#test auto scaling
stress --cpu 2 --timeout 300