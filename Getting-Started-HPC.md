# High Performance Clusters -- Getting Started

1. ## HPC Introduction

	High Performance Clusters are used to solve problems beyond the scope of traditional personal computers. This document is a starting point for students and faculty who wish to use the technology. Specifically I will offer steps to registering for and using NCSU's Henry2 and UNC-CH's Longleaf Clusters. Please bear in mind these are both shared resources, so it is of the upmost importance you learn how to use them properly.

1. ## Register an Account

	To make use of NC State or Chapel Hill's clusters you must create an account with the corresponding university--if you are student you will likely need a faculty sponsor.

	#### Choosing a cluster

	If you are unsure which to use, Henry2 is probably the best choice; it is simpler and general purpose--and account registration usually takes less time.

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

1. ## Proper Use

	As with any shared resource, there are special rules and requirements to follow when using High Performance Clusters. The organization is much like that of a hotel. When you log on to a cluster you will be situated in its login node, this is like the lobby of the hotel. *Do not sleep in the lobby*. The lobby is the place for making reservations. Similarly, the login node is the place to make reservations for your program--**do not run significant processes on the login node**.

	Henry2 and Longleaf both use job management systems. They are put in place to make sure the systems are fairly distributed among its users. Just like you wouldn't go to a hotel and demand a room without reservation, you should not try to run processes on the compute nodes without using the job scheduler. Depending on the amount of resources requested there will be a delay before a job is executed; more resources generally means more waiting.

	It is acceptable however to traverse directories and create/move/delete files from login nodes. File operations tend to not be very cpu or memory intensive. You can view your resource impact using the [`top`](http://www.manpages.info/freebsd/top.1.html) command. Note that your home directory (the default working directory) is not suitable for large files. Instead it should be used to store only programs, logs, and reasonably small files. Scratch storage is designed for large amounts of data (typically in TBs) but it is only kept temporarily (about 21 or 35 days). Each cluster comes with different storage volumes that serve different purposes--do your research before using them.

	Please read more about the [Henry2](https://projects.ncsu.edu/hpc/Documents/BladeCenter/GettingStartedbc.php) or [Longleaf](https://help.unc.edu/subject/longleaf/).

1. ## Remote Computing Protocols

	Unlike a personal computer, you typically do not need to come in contact with a cluster to use it. Both Longleaf and Henry2 can be accessed with the following two protocols:

	1. **FTP**, which stands for **F**ile **T**ransfer **P**rotocol, is the easiest way to copy your project files onto the cluster.

	1. **SSH**, which stands for **S**ecure **Sh**ell, is used to run commands on a remote machine.

	Before you can make use of these protocols you will need two identifiers. The first identifier is your *username*, it will be provided to you once your account is ready. The second identifier is the *domain name*. The domains are listed below.

	- Longleaf:
		`longleaf.unc.edu`
	- Henry2:

		`login01.hpc.ncsu.edu`

		`login02.hpc.ncsu.edu`

		`login03.hpc.ncsu.edu`

		`login04.hpc.ncsu.edu`

	*Keep track of the two identifiers you need before continuing.*

---

## Next Steps

Choose the one that applies to you.

- [I am using a Personal Computer.](Installing-Software-Personal-Computer)
- [I am using a UNCG Lab or Library Computer](Windows-Remote-Shell)

TODO: should I link this to a windows tutorial or should I have a choice of OS?