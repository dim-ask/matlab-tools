# Library path manager for matlab

This tool is for adding paths to a project in matlab easily. It is not for maintaining or updating libraries etc. This has to be done manually.

In general it adds the top level of the folder and if it finds a subfolder named `src` on the top level, it runs `addpath(genpath('...'))` on it.

