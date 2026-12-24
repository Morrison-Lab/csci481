# Software Setup

Code

Install Python and PyTorch before the first lab session

Published

Last modified: 2026-12-24 06:16:19 (PST)

The homework is in Python and uses [PyTorch](https://pytorch.org/). The packages on this page also run the code in the [course notes](https://morrison-lab.github.io/dds/). Finish the steps on this page before the first lab session, on Friday, April 2, 2027. Start a few days early, so that there is time to get help if a step fails.

# Choose a computer

You do not need to buy or bring a laptop. As of December 2026, CF 420 is one of the Computer Science department’s [computer labs](https://support.cs.wwu.edu/home/survival_guide/resources/Labs.html), and its computers run Windows. You are welcome to work on your own laptop instead.

Your own computer needs one of these systems:

- Windows on an Intel or AMD processor.
- macOS 14 or later on an Apple processor (M1 or later).
- Linux.

PyTorch 2.16.0, the version this course uses, [has no installation files](https://pypi.org/project/torch/2.16.0/#files) for Macs with Intel processors. If your computer does not fit the list, use a department lab computer.

You do not need a graphics processing unit (GPU): the homework is written to run on an ordinary processor.

# Install Python

Use Python 3.12, 3.13, or 3.14. To see which version you have, open a terminal (PowerShell on Windows, and Terminal on macOS and Linux) and run the command for your system:

## Windows

``` powershell
python --version
```

## macOS

``` bash
python3 --version
```

## Linux

``` bash
python3 --version
```

The department’s lab computers [have Python 3.13](https://support.cs.wwu.edu/home/survival_guide/resources/lab_software/lab_images.html). On your own Windows or macOS computer, install Python 3.14 from [python.org](https://www.python.org/downloads/) if you have none of these three versions. Then open a new terminal and check the version again. If it still shows another version, write `py -3.14` (Windows) or `python3.14` (macOS) in place of the first word of each command until you have turned on the environment that the next section makes.

On Ubuntu or Debian, also run `sudo apt install python3-venv`. If your Linux system has only an older Python, install [uv](https://docs.astral.sh/uv/getting-started/installation/), which can download a newer one.

# Make a virtual environment

A [virtual environment](https://docs.python.org/3/library/venv.html) is a folder that holds the packages for one project, so that they cannot conflict with the packages of another.

First, make a folder for the course, such as `csci481`. On a Windows lab computer, make it on the `H:` drive, which is [your own storage](https://support.cs.wwu.edu/home/survival_guide/day_to_day/Accounts_Passwords_and_Profile_Storage.html) and follows you to the other lab computers. An environment made on Windows does not work on the department’s Linux lab computers, so use a separate folder there.

Next, download these two files into that folder:

- [`requirements.txt`](setup/requirements.txt) lists the course’s packages and their versions.
- [`check_setup.py`](setup/check_setup.py) checks that they work.

Then, in the terminal, use `cd` to move into the folder, and run these commands to make the environment and turn it on:

## Windows

``` powershell
python -m venv .venv
.venv\Scripts\Activate.ps1
```

If PowerShell says that running scripts is disabled, run the following command once, and then run the `Activate.ps1` command again:

``` powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

## macOS

``` bash
python3 -m venv .venv
source .venv/bin/activate
```

## Linux

``` bash
python3 -m venv .venv
source .venv/bin/activate
```

If you installed uv, run `uv venv --seed --python 3.13` in place of the first command.

The prompt now starts with `(.venv)`. Turn the environment on again each time you open a new terminal for the course.

# Install the packages

With the environment on, run the command for your system:

## Windows

``` powershell
python -m pip install -r requirements.txt
```

## macOS

``` bash
python -m pip install -r requirements.txt
```

## Linux

``` bash
python -m pip install -r requirements.txt --extra-index-url https://download.pytorch.org/whl/cpu
```

The web address at the end of this command gets the version of PyTorch without GPU support. If your computer has an NVIDIA GPU that you want to use, leave out `--extra-index-url` and the address. The version with GPU support takes about 6 GB of disk space, out of the [20 GB](https://support.cs.wwu.edu/home/survival_guide/day_to_day/Common_Problems.html) you have on the lab computers.

# Check the setup

Run the check:

``` bash
python check_setup.py
```

It prints the version of Python and of each package, and then the line `Your setup works.`

If you get an error instead:

- `ModuleNotFoundError` means that the environment is off or the packages are not installed. Turn the environment on, and install the packages again.
- `No matching distribution found` means that a package does not support your version of Python or your computer. Check that both are among the ones this page lists.
- For any other error, post the command and the whole error message on Canvas Discussions, or bring your computer to the first lab session.

# If you want a GPU

A GPU is optional. [Google Colab](https://colab.research.google.com/) runs Python notebooks in a web browser, with PyTorch already installed, and its free plan sometimes includes a GPU. Its package versions can differ from the ones on this page. Colab’s computer is temporary, so save your files to Google Drive or download them before you close the notebook.

Back to top
