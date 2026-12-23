"""Check that this computer has the software for CSCI 481/581."""

import platform

import lightning
import matplotlib
import numpy
import pandas
import sklearn
import torch
import torchvision

print("Python", platform.python_version())
for package in (torch, torchvision, lightning, numpy, matplotlib, pandas, sklearn):
    print(package.__name__, package.__version__)

# The derivative of x^2 is 2x, so its value at x = 3 is 6.
x = torch.tensor(3.0, requires_grad=True)
(x**2).backward()
if x.grad.item() != 6:
    raise SystemExit("PyTorch is installed, but it computed a wrong derivative.")

print("Your setup works.")
