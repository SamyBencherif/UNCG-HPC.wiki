Welcome to the HPC-webforms wiki!

This application generates the configuration scripts needed to use High Performance Clusters at NCSU or Chapel Hill. There are 3 major files that accomplish this.

1. index.html   -- defines page layout
1. delegate.js  -- defines page behaviors
1. scriptgen.js -- converts parameters to a script and downloads
  
These are some sections related to "number of processors":

from index.html
```html
<label>number of processors: </label>
<input id="coreNum" type="number" value="2" min="1" max="10000" step="1">
```

from delegate.js
```javascript
function verifyParams(ev) {

	var options = {
		coreNum: ~~$('#coreNum').val(),
		//...
	}

	//...

	$("#verifyDialog").dialog({
		buttons: [{
			text: "Download Script",
			click: function () {
				getHenryLFS(options); //this function is defined in scriptgen.js
				$(this).dialog("close");
			}
		}]
	});
}
```
and finally from scriptgen.js
```javascript
function getHenryLFS(options) {
	var script = "";
	script += `#!/bin/csh\n`
	script += `#BSUB -n ${options.coreNum}										#number of cores\n`

        //...

	// return script;
	download("run.sh", script);

}
```

In order to add or modify support for a parameter, each of these three files must be visited. First to create an input space for the user, secondly to validate inputs (eg prevent decimal values from making it into the shell script), and thirdly to generate the source and download the file.

   
