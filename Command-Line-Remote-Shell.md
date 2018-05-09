
This tutorial shows how to use a local Unix shell to create a folder with contents (python script included), move it to a remote server, and execute code via SSH.

We will be using `unix.uncg.edu` as the remote server for practice. (Only current UNCG faculty/students will have credentials.)

1. Firstly create a folder.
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

1. List the files in our folder
	```bash
	$ ls
	myfile.txt	myprog.py
	```

1. Move to enclosing folder
	```bash
	$ cd ..
	```

1. Copy folder HelloSSH to UNCG's unix server
	```bash
	$ scp -r HelloSSH YOURUSERNAME@unix.uncg.edu:~
	```

1. You will be prompted for your password.

	Once you enter your password the file transfer will initiate. It will list each file it successfully moves to the server.

1. Connect to the server via remote shell
	```bash
	$ ssh YOURUSERNAME@unix.uncg.edu
	```

1. Once again you will be prompted for your password

	The text behind the cursor will probably change. This is an indication that any commands you type in will now execute on the remote server. It may look something like this:
	```bash
	YOURUSERNAME@plx-webfs1-41!
	```

1. List the files in the Unix Server
	```bash
	user@plx-webfs1-41! ls
	HelloSSH
	```
	The files copied over!

1. Run the program from the server.
	```bash
	user@plx-webfs1-41! cd HelloSSH
	user@plx-webfs1-41! python myprog.py
	Python says: You did a remote computation!
	```