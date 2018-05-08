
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

#### Command Line

If instead of the gui applications listed above you wish to use the command line, that option is available on most machines.

The following two commands are installed built in on many POSIX comforming systems (Linux, Unix, OSX, and recently Windows)

1. `scp`
	- Used for Secure File Transfers
1. `ssh`
	- Secure shell

Try typing these commands into your command line (Terminal, Command Prompt, etc). If they are installed you will see output like this:

![usage of ssh and usage of scp](sshftpoutput.png)