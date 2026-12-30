# Scheduling model

The [paper](https://doi.org/10.1109/JIOT.2024.3369722) defines a collection round in Section III. Its objective in Eq. (14) combines network transmission energy and UAV propulsion energy. The weight on network energy determines how strongly the optimizer trades sensor battery use against flight energy.

Each member must deliver its own data to its cluster head within the round (Eq. 16). Each head must forward the aggregated payload to the UAV (Eq. 17). Flight speed, acceleration, and cluster-head residual energy are constrained by Eqs. (18)–(20).

For example, if two members each owe 50 KB, link capacities of 60 KB and 40 KB leave the second member 10 KB short. Summing capacity across the cluster would hide that deficit. A feasibility report should give per-member shortfalls separately from aggregate energy.

[Project overview](../README.md)
