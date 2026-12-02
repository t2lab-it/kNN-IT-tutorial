# kNN-IT-tutorial

This tutorial compares histogram and k-nearest-neighbor (kNN) estimates of differential entropy and mutual information with exact values for Gaussian data. The examples use the Julia package [ITTools.jl](https://github.com/t2lab-it/ITTools.jl).

Both notebooks contain the same examples and plots. Read the tutorial in [English](tutorial-en.ipynb) or [Japanese](tutorial-ja.ipynb).

## Examples

- **Differential entropy.** Estimate the entropy of a standard normal distribution and see how the estimates change with the number of histogram bins or the neighbor count `k`.
- **Mutual information.** Generate paired Gaussian samples with correlation 0.5 and compare the histogram and Kraskov–Stögbauer–Grassberger (KSG) estimates with the exact mutual information.
- **Combining entropy estimates.** Use three kNN entropy estimates to calculate $h(X) + h(Y) - h(X,Y)$, then compare the result with the direct KSG estimate as `k` varies.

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

Open either notebook, select the Julia 1.13 kernel, and run the cells from top to bottom. The first cell activates the project and installs the dependencies listed in [Project.toml](Project.toml).

## License

[MIT License](LICENSE)
