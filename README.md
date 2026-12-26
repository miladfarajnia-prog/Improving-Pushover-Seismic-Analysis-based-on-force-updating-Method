Improving Pushover Seismic Analysis Based on the Force-Updating Method

1. Overview

This repository provides the OpenSees input files and supporting Tcl scripts used in a research study on the Force-Updating Pushover Analysis Method.

The main objective is to provide computational files for nonlinear structural analysis and to support the evaluation of the proposed pushover procedure through comparisons with Nonlinear Time History Analysis (NLTHA).

2. Repository Contents

The repository includes the following files:

File	Description
3.tcl	OpenSees input/model script
9.tcl	OpenSees input/model script
20.tcl	OpenSees input/model script
Run_pushover.tcl	Pushover analysis script
Run_IDA.tcl	Incremental Dynamic Analysis (IDA) script
TH3st.tcl	Time-history analysis script
TH9st.tcl	Time-history analysis script
TH20st.tcl	Time-history analysis script
time_history.tcl	Supporting time-history analysis script

3. Software Requirements

* OpenSees
* Tcl scripting environment
* Required model input files and ground-motion records, where applicable

The OpenSees version and any additional dependencies should be specified to ensure reproducibility.

4. How to Run

1. Install OpenSees on your computer.
2. Clone or download this repository.
3. Place all required input files and supporting data in their appropriate directories.
4. Open the OpenSees command-line interface.
5. Execute the relevant Tcl analysis script.

Example command:

OpenSees Run_pushover.tcl

The execution command and required input files may need to be adjusted according to the local OpenSees installation and the script dependencies.

5. Research Applications

The provided scripts are intended to support:

* Nonlinear pushover analysis using the Force-Updating Method.
* Nonlinear time-history analysis.
* Comparative assessment of pushover and NLTHA results.
* Evaluation of comparative response criteria.
* Reproducibility and independent verification of computational procedures.

6. Reproducibility and Version Identification

The following commit identifies a specific version of the repository:

Commit Hash:

f2fbcb054eb18e5657cf451085ef8cfa66bfd4f1

Permanent Version URL:

https://github.com/miladfarajnia-prog/Improving-Pushover-Seismic-Analysis-based-on-force-updating-Method/tree/f2fbcb054eb18e5657cf451085ef8cfa66bfd4f1

This commit provides a fixed reference to the repository snapshot used for citation and reproducibility.

7. Repository

GitHub Repository:

https://github.com/miladfarajnia-prog/Improving-Pushover-Seismic-Analysis-based-on-force-updating-Method

8. Citation

If you use these files in academic research, please cite the repository and specify the commit hash corresponding to the version used.

9. Disclaimer

These files are provided for research and academic purposes. Users should verify model assumptions, input parameters, analysis settings, and numerical convergence before relying on computational results.
