module Utils

using NearestNeighbors: inrangecount

export digamma

function digamma(x::Real)
    return log(x) - 1 / (2x)
end

# NearestNeighbors.inrangecount includes points exactly on the radius.
# For a floating-point k-NN distance, the preceding representable radius
# gives the strict (< radius) count without changing the tree search.
# The query point itself belongs to each marginal tree and is excluded.
function strict_neighborcount(tree, point, radius::AbstractFloat)
    radius <= 0 && return 0
    return inrangecount(tree, point, prevfloat(radius)) - 1
end

end
