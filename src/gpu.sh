#!/bin/bash
apt update -y
apt install -y python3 python3-opengl libgl1-mesa-glx
apt install -y python3-pip  python3-psutil
pip3 install --upgrade pip
pip3 install nvidia-ml-py  PyOpenGL PyOpenGL_accelerate
if 
	nvidia-smi|grep -q "CUDA Version:12";then
	pip3 install cupy-cuda12x
elif	
	nvidia-smi|grep -q "CUDA Version:11";then
	pip3 install cupy-cuda11x
else
	pip3 install cupy-cuda13x
fi

python3 nvidia_gpu_stress_test.py -d 10000 -t 100
