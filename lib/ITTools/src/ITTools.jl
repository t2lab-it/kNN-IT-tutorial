module ITTools

export estimate
export ShannonEntropy, MutualInformation, KLdivergence, ConditionalMutualInformation

"""
    estimate(method, data...)

Estimate an information measure from samples. The type of `method` selects both
the quantity and the estimation algorithm.

```julia
estimate(ShannonEntropy.Hist(), x)
estimate(MutualInformation.kNN(), x, y)
estimate(KLdivergence.kNN(), x, y)
estimate(ConditionalMutualInformation.kNN(), x, y, z)
```

For joint Shannon entropy, pass one sample vector per dimension. For multivariate
inputs to the other measures, group the component vectors of each variable in a tuple.
"""
function estimate end

include("Utils.jl")
export Utils

include("ShannonEntropy.jl")
using .ShannonEntropy

include("MutualInformation.jl")
using .MutualInformation

include("KLdivergence.jl")
using .KLdivergence

include("ConditionalMutualInformation.jl")
using .ConditionalMutualInformation

end
