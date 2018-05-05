# HPC -- Getting Started
## What is an HPC?

HPC stands for High Performance Cluster. HPC's are used for computational jobs that are too big for the common personal computer.

## Register an Account

To make use of NC State or Chapel Hill's clusters you must create an account with the corresponding university.

#### Choosing a cluster

If you are unsure which of the two to use, Henry2 is probably the best choice; it is simpler to use and general purpose--and account registration usually takes less time.

Longleaf may take more involvement, but it offers a higher degree of control. It is a heterogenous partition based cluster, so you can choose between a few different modes (general purpose, big data, large memory, gpu).

#### Henry2
1. To make use of NC State's Cluster, Henry2
	- [Submit a request](https://its.uncg.edu/Software/Application-Request/) using the Application request form
		- Faculty Sponsor: Somya Mohanty
	- [Additional information](https://its.uncg.edu/Research/HPC/) about HPC's and Henry2

#### Longleaf
1. To use UNCCH's cluster, Longleaf, you must [create an Onyen account](http://its.unc.edu/onyen-services/).
1. Select "Create or Manage Onyen".
	- Under "Onyen Services", select "Create an Onyen".
	- You will need to provide your full name, D.O.B., and your PID.
1. Subscribe to Cluster
	- Once you've logged into your Onyen account, you may access [the subscription page](https://improv.itsapps.unc.edu/#ServiceSubscriptionPlace).
	- Find the service Longleaf and subscribe to it. ([Additional help](http://help.unc.edu/help/how-do-i-get-an-account-on-killdevil-research-computing-cluster/))

## Install Necessary Software *

### Python

The Python programming language simplifies many aspects of high-volume and high-intensity computations.

Python can be downloaded and installed to your computer from [The Python Software Foundation](https://www.python.org/downloads/).

> -- Note --
>
> Both clusters have Python already installed.

Learn about Python [here](https://www.python.org/doc/).

### FTP and SSH

FTP stands for File Transfer Protocol. It is the easiest way to copy your project onto the HPC.

SSH stands for Secure SHell. It is used to interact directly with a remote machine.

#### Windows (GUI)

- Download and install [FileZilla](https://filezilla-project.org/), the recommended FTP client.

- Download and install [Putty](https://www.chiark.greenend.org.uk/~sgtatham/putty/latest.html), the recommended SSH client.

#### Apple OSX (GUI)

OSX has a built in set of tools for FTP and SSH. The steps to opening them are:

1. Open Terminal
1. Use the menu to find Shell > New Remote Connection

![screenshot](newshellconnection.png)


<!-- ..

...
etc
- SSH
 -->

#### Command Line

If instead of the gui applications listed above you wish to use the command line, that option is available on most machines.

The following two commands are installed built in on many POSIX comforming systems (Linux, Unix, OSX, and recently Windows)

1. `scp`
	- Used for Secure File Transfers
1. `ssh`
	- Secure shell

Try typing these commands into your command line (Terminal, Command Prompt, etc). If they are installed you will see output like this:

![usage of ssh and usage of scp](sshftpoutput.png)

## Using SSH and FTP

Now that we know where everything is installed, lets try some demo operations with these tools.

Pick the demo for the software you are using:

<!-- - [Filezilla and Putty demo](Apple-OSX-Remote-Shell.md)
- [Apple OSX remote shell demo](Filezilla-and-Putty.md) -->
- [command line tools demo](https://github.com/SamyBencherif/HPC-webforms/wiki/Command-Line-Remote-Shell)

## Create a Project *

Check out some examples [here](<link needed&gt;).

Installing modules

- `pip install --upgrade pip`
- virtualenv
	- `pip install virtualenv`
	- `virtualenv venv`
	- `source venv/bin/activate`
	- `pip install numpy`
	- `python yourScript.py`
	- `deactivate`

## Generate Configuration

Visit [this page](https://samybencherif.github.io/HPC-webforms/) to generate a configuration script for your job.

## Moving Files to Cluster
## Linux Guide*

Separate wiki

## Run Job
## Collect Output

\*Currently drafting sections marked with the star.