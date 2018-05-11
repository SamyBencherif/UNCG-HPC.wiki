
This step-by-step tutorial covers the very basics of HPC use.

The following is written for Mac and Linux users. If you are running Windows please [click here](Windows-Remote-Shell).

1. Firstly create a folder on your local machine.
	```bash
	$ mkdir HelloSSH
	```

1. Navigate into that folder.
	```bash
	$ cd HelloSSH
	```

1. Create a text file in nano
	```bash
	$ nano myfile.txt
	```

	You will be presented to a screen like this:

	![nano](nano.png)

	Type in a congratulatory message for yourself to see at the end of this tutorial, and press `ctrl-o` and enter to save the file.

	Press `ctrl-x` to exit nano.

1. Create a python script in nano
	```bash
	$ nano myprog.py
	```
	Enter this one-line python program that reads the contents of the text file:
	```python
	print("Python says: " + open("myfile.txt").read())
	```
	Save and close the same way as last time.

1. Go to https://samybencherif.github.io/UNCG-HPC/ and fill out the form.

	![Chrome screenshot of config generator](henry2-screenshots/scriptgenhenry.PNG)

1. Download the script and move it to `HelloSSH`. You may rename the file but keep the `.sh` extension and avoid using spaces.

	![Chrome screenshot of config generator](henry2-screenshots/dragscript.PNG)


1. List the files in our folder
	```bash
	$ ls
	myfile.txt	myprog.py	config.sh
	```

1. Move to enclosing folder
	```bash
	$ cd ..
	```

1. Copy folder HelloSSH to the cluster.
	```bash
	$ scp -r HelloSSH YOURUSERNAME@HPCDOMAIN:~
	# replace YOURUSERNAME with your username
	# and HPCDOMAIN with the domain specified earlier
	```

1. You will be prompted for your password.

	Once you enter your password the file transfer will initiate. It will list each file it successfully moves to the server.

1. Connect to the server via remote shell

	(NOTE: you will need a VPN for longleaf if you are not located at UNC's main campus)
	```bash
	$ ssh YOURUSERNAME@HPCDOMAIN
	```

1. Once again you will be prompted for your password

	The text behind the cursor will probably change. This is an indication that any commands you type in will now execute on the remote server. It may look something like this:
	```bash
	[YOURUSERNAME@login01 ~]$
	```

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