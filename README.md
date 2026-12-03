# kNN-IT-tutorial

The first Julia tutorial compares histogram and k-nearest-neighbor (kNN) estimates of differential entropy and mutual information with exact values for Gaussian data. The second applies both methods to study how multiple time series contribute information about a target's next value.

| Tutorial | Julia package | Notebooks |
| --- | --- | --- |
| Differential entropy and mutual information | [ITTools.jl](https://github.com/t2lab-it/ITTools.jl) | [English](tutorial-en.ipynb) · [Japanese](tutorial-ja.ipynb) |
| Synergistic-Unique-Redundant Decomposition (SURD) | [SURD.jl](https://github.com/tkrhsmt/SURD.jl) | [English](tutorial-surd-en.ipynb) · [Japanese](tutorial-surd-ja.ipynb) |

## Differential entropy and mutual information

- **Differential entropy.** Estimate the entropy of a standard normal distribution and see how the estimates change with the number of histogram bins or the neighbor count `k`.
- **Mutual information.** Generate paired Gaussian samples with correlation 0.5 and compare the histogram and Kraskov–Stögbauer–Grassberger (KSG) estimates with the exact mutual information.
- **Combining entropy estimates.** Use three kNN entropy estimates to calculate $h(X) + h(Y) - h(X,Y)$, then compare the result with the direct KSG estimate as `k` varies.

## SURD for time series

SURD separates information that is unique to one source, shared by several sources, or available only when sources are observed together. Each collider example uses 10,000 simulated time steps. Compare the histogram and kNN decompositions with the published results in [Figures 4 and 5 of Martínez-Sánchez et al. (2024)](https://www.nature.com/articles/s41467-024-53373-4).

- **Synergistic collider.** Two sources, $Q_2$ and $Q_3$, jointly drive $Q_1$. Examine their synergistic contribution to predicting $Q_1$ and the unique information each source's past provides about its own next value.
- **Redundant collider.** $Q_3$ copies $Q_2$, so the two sources share information about $Q_1$. In this example, the kNN estimates agree more closely with the published decomposition than the histogram estimates do.

## Run locally

With Julia 1.13 installed, clone the repository and start Julia from its directory.

```sh
git clone https://github.com/t2lab-it/kNN-IT-tutorial.git
cd kNN-IT-tutorial
julia
```

At the Julia prompt, launch Jupyter in the current directory with [IJulia](https://ijulia.org/stable/manual/running/).

```julia
using Pkg
Pkg.add("IJulia")  # Run once to install the Julia kernel for Jupyter
using IJulia
IJulia.notebook(dir=pwd())
```

Open the notebook for your topic and language, select the Julia 1.13 kernel, and run the cells from top to bottom. The first cell activates the project and installs the dependencies listed in [Project.toml](Project.toml).

## License

[MIT License](LICENSE)
