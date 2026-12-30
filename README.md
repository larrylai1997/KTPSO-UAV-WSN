# Energy-Efficient Scheduling in UAV-Assisted Hierarchical Wireless Sensor Networks

**[Project website](https://larrylai1997.github.io/KTPSO-UAV-WSN/)** · **[Paper guide and experimental settings](https://github.com/larrylai1997/Energy-Efficient-Scheduling-in-UAV-Assisted-Hierarchical-Wireless-Sensor-Networks)** · [Full text (PDF)](https://s2.smu.edu/~jiazhang/Papers/JiaZhang-UAV.pdf) · [BibTeX](docs/paper.bib) · [Changelog](CHANGELOG.md)

Rui Lai, Boyuan Zhang, Guanghong Gong, Haitao Yuan, Jinhong Yang, Jia Zhang, and MengChu Zhou

*IEEE Internet of Things Journal* (**IEEE IoTJ**), 11(11), 20194–20206, June 2024 · [DOI 10.1109/JIOT.2024.3369722](https://doi.org/10.1109/JIOT.2024.3369722)

**KTPSO-UAV-WSN** is the MATLAB project for knowledge transfer-based particle swarm optimization (**KTPSO**). The paper uses KTPSO to schedule data collection in its energy-efficient UAV-assisted hierarchical architecture for wireless sensor networks (**EUW**).

**Code availability** · This repository currently contains documentation only. For the original MATLAB files, see the supplementary material on [IEEE Xplore](https://ieeexplore.ieee.org/document/10445189/).

## What does KTPSO optimize?

In a hierarchical wireless sensor network, member nodes send their measurements to cluster heads. The cluster heads aggregate the data and forward it to a passing UAV. The paper studies how to reduce the weighted energy cost of the sensor network and the UAV while delivering each node's data on time.

The optimizer chooses cluster heads, schedules transmissions, and plans the UAV route. These choices interact. For example, changing a cluster head changes the distances that member nodes must transmit over and the locations the UAV must reach.

KTPSO reuses information from high-quality solutions found in the previous collection round to initialize the search for the next round. This is useful when node locations stay fixed while their remaining battery levels change.

## Repository layout

The directories below are reserved for future contributions.

| Directory | Planned contents |
| --- | --- |
| [algorithms/](algorithms/) | KTPSO, exemplar updates, and knowledge transfer |
| [models/](models/) | Channel rates, energy models, fitness, and constraints |
| [trajectory/](trajectory/) | UAV paths and flight dynamics |
| [configs/](configs/) | Scenario definitions, parameter bounds, and units |
| [experiments/](experiments/) | Experiment entry points and comparisons |
| [examples/](examples/) | Minimal runnable examples |
| [tests/](tests/) | Component tests and schedule feasibility checks |
| [results/](results/) | Versioned summaries and figure data |
| [docs/](docs/) | Project website, citation, and research notes |

## Versions and reproducibility

The journal hosts the [original supplementary material](https://ieeexplore.ieee.org/document/10445189/). Files added here later may differ from that publication. See the [implementation notes](docs/implementation_notes.md) for the distinction and the [reproduction guide](docs/reproduction.md) for what to record with an experiment.

For the scheduling problem and its constraints, see the [model overview](docs/mathematical_model.md). The [changelog](CHANGELOG.md) records changes made in this repository.

## Cite the paper

Rui Lai, Boyuan Zhang, Guanghong Gong, Haitao Yuan, Jinhong Yang, Jia Zhang, and MengChu Zhou. “Energy-Efficient Scheduling in UAV-Assisted Hierarchical Wireless Sensor Networks.” *IEEE Internet of Things Journal*, vol. 11, no. 11, pp. 20194–20206, June 2024. [doi:10.1109/JIOT.2024.3369722](https://doi.org/10.1109/JIOT.2024.3369722).

```bibtex
@article{Lai2024KTPSO,
  author  = {Lai, Rui and Zhang, Boyuan and Gong, Guanghong and Yuan, Haitao and Yang, Jinhong and Zhang, Jia and Zhou, MengChu},
  title   = {Energy-Efficient Scheduling in {UAV}-Assisted Hierarchical Wireless Sensor Networks},
  journal = {IEEE Internet of Things Journal},
  year    = {2024},
  volume  = {11},
  number  = {11},
  pages   = {20194--20206},
  doi     = {10.1109/JIOT.2024.3369722}
}
```

## Project website

Open [docs/index.html](docs/index.html) locally to preview the site. For GitHub Pages, select **Settings → Pages → Deploy from a branch → main → /docs**. The site uses only static files.

## Licensing

No software license has been selected. Refer to the original publication for the terms governing its supplementary material.
