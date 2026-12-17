# DMCS — Directed Model Checking with Scheduling Policies

**DMCS** is a directed model checking method for verifying systems operating under scheduling policies. It combines scheduler process-selection constraints with heuristic distance estimates toward error states to detect errors more quickly.

## Repository Structure

* **`ModelChecker`**: Source code for the model checking tool.
* **`schedulingDSL.parent`**: Source code for the domain-specific language (DSL) used to specify scheduling policies.

## Overview

* **Scheduling Constraints**: Restricts and guides the state-space exploration based on how the scheduler selects processes for execution.
* **Error-Directed Heuristics**: Uses distance estimates to error states to prioritize exploring paths that are more likely to reach errors early.
