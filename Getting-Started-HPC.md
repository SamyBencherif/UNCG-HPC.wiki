# High Performance Clusters -- Getting Started

1. ## Introduction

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

*Here below is system specific.*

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

1. ## Running a Job

1. ## Collect Output