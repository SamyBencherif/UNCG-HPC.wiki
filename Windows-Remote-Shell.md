
This step-by-step tutorial covers the very basics of HPC use.

The following is written for Windows users. If you are running Mac OSX or Linux please [click here](Unix-Remote-Shell).

1. Firstly create a folder on your local machine.

	![make a folder called HelloSSH](henry2-screenshots/newfolder.PNG)

1. Double click the folder to navigate into it.

1.	Create a new text file by right-clicking inside the folder and selecting `New > Text Document`.

	Title it `myfile.txt`.

	Double click it to edit in notepad.

	Type in a congratulatory message for yourself to see at the end of this tutorial, and press `ctrl-s` to save the file. You may now close out of notepad.

1. Create another text file the same way but this time title it `myprog.py`.

	![Windows will supply a warning when you rename the file](./henry2-screenshots/makepythonscript.PNG)

	Confirm the change of file name extension.

1. Right click the file and find the option to edit it.

	Enter this one-line python program that will read the contents of the text file and display them:
	```python
	print("Python says: " + open("myfile.txt").read())
	```
	Save and close the same way as last time.

1. Go to https://samybencherif.github.io/UNCG-HPC/ and fill out the form.

	![Chrome screenshot of config generator](henry2-screenshots/scriptgenhenry.PNG)

1. Download the script and move it to `HelloSSH`. You may rename the file but keep the `.sh` extension and avoid using spaces.

	![Chrome screenshot of config generator](henry2-screenshots/dragscript.PNG)

	Now the project folder is ready. Follow the next four steps to copy it over to the cluster.

1. Open Command Prompt.

	![you can find it in the windows start menu](./henry2-screenshots/findcmd.PNG)

	Type in the following command, replacing *HPCDOMAIN* with the domain you acquired from [this page](Getting-Started-HPC). Press enter to execute the command

	```batch
	C:\Users\Samy> psftp HPCDOMAIN
	```

1. You will be prompted to continue then queried for your username and your password.

	![screenshot of my command line after logging in with psftp](henry2-screenshots/psftphenry.PNG)


1. Get a copy of the path to the folder.

	![In this example S:\Documents\Projects\HelloSSH is copied](henry2-screenshots/copyhellosshpath.PNG)

1. Back in Command Prompt under the psftp prompt enter `lcd` followed by a space and right click and paste the folder path (do not use Ctrl-V).

	![psftp: lcd S:\Documents\Projects\HelloSSH](henry2-screenshots/pastepath.PNG)

	Next enter:
	```batch
	psftp> lcd ..
	```

	And finally:
	```batch
	psftp> put -R HelloSSH
	```

	If all is as it should be, you have copied the project onto the cluster!

	The next steps are to SSH into the cluster and start running jobs.

1.	Open Putty.

	![Putty can be located with the windows start menu](install-software-screenshots/putty-installed.PNG)


1. Enter the HPC's domain

	(NOTE: you will need a VPN for longleaf if you are not located at UNC's main campus)

	![Under Host Name (or IP address) login01.hpc.ncsu.edu is entered](henry2-screenshots/henry2putty.PNG)

1. Once you enter your credentials and confirm the connection, you will be presented with a prompt.

	![A command line window, similar to command prompt, pops up](henry2-screenshots/henry2loggedin.PNG)

1. List the files in your home directory.
	```bash
	[YOURUSERNAME@login01 ~]$ ls
	HelloSSH
	```

1. Change into the `HelloSSH` directory
	```bash
	[YOURUSERNAME@login01 ~]$ cd HelloSSH
	```

1. Use the appropriate command to schedule a job
	```bash
	# Henry2
	[YOURUSERNAME@login01 ~]$ bsub < henry-2-config.sh

	# Longleaf
	[ ... ]$ slurm < longleaf-config.sh
	```

1. Normally it will take some time, but this is a very small job. It will likely be dispatched and completed within 15 seconds. You can view the output:

	```bash
	[YOURUSERNAME@login01 ~]$ cat log/out*
	```

	You will first see the output of your program, then there will be information about the job (cpu time, memory usage, etc).