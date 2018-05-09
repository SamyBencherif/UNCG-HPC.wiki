# High Performance Clusters -- Getting Started

1. ## Introduction



	- HPC
		- It's a high powered computer
		- You can take advantage of
			- large memory sizes
			- large storage size
			- high cpu counts
			- job scheduling interface
			- interactive interface
		- It is a shared resource
			- Do not run jobs on the login node
			- Do not run processes without using job management tools
			- Exceptions: cd, ls, vim, scp
			- Generally moving, looking at, creating project files is fine
			- Use common sense
				- Misuse / Abuse of the system will result in a message from system admins
			- Avoid over-allocation, especially on subsequent runs
		- Take time to consider if you need a cluster for your project
			- If computations are sped up by parallelization (adoption of concurrent programming techniques and hardware)
			- If computations require large amounts of ram
			- If computations require large amounts of 
			- You can expect a task to evaluated faster on a multicore machine if it contains a set of independent sub-tasks.
			- Consider the following examples
				1. You need to square each the following numbers `242, 51, 318, 91, 432, 95, 27, 345`

					You could evaluate them one after another, but this is a problem that contains independent sub-problems. I do not need to know the square of 242 in order to compute the square of 51. You could share this problem among 8 colleagues and finish the task roughly 8 times faster.

				2. You need to add these numbers together `2456, 2521, 2521, 5942, 8293, 4324, 2931, 3453`

					At first you try to add one number after another, but you wonder if there is a faster way to get to the answer. You distribute the 8 numbers to 8 friends to see if that helps somehow--it doesn't. Maybe this problem is not suitable for so many people. It's the same with cores. Maybe the problem can be solved faster with only 2 concurrent processes, use your discretion.

			- (TODO: other ways to determine if the cluster will benefit the project)

	- Research Computation
	- Hotel Room Analogy & Resource Allocation

1. ## Register an Account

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

1. ## Install Necessary Software

	At the time of writing, UNCG lab computers should come equipped with all the software needed to make use of the clusters.

	If you wish to use your own computer see [this guide](https://github.com/SamyBencherif/HPC-webforms/wiki/Installing-Software-Personal-Computer.md) on installing the software onto a personal computer.

1. ## Create the Project

	Create the project.

1. ## Generate Config

	Visit [this page](https://samybencherif.github.io/HPC-webforms/) to generate a configuration script for your job.

1. ## Moving Files to Cluster

	Now that everything is installed, lets try some demo operations with these tools.

	Pick the demo for the software you are using:
	 - [Filezilla and Putty demo](Filezilla-and-Putty.md)
	<!-- - [Apple OSX remote shell demo](Apple-OSX-Remote-Shell.md) -->
	- [command line tools demo](https://github.com/SamyBencherif/HPC-webforms/wiki/Command-Line-Remote-Shell)

1. ## Running a ob

1. ## Collect Output