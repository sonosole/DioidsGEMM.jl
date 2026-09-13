module DioidsGEMM

using Dioids
using LoopVectorization

include("SoA.jl")
include("SoA-matmat.jl")
include("SoA-matvec.jl")
include("SoA-vecmat.jl")

end # module DioidsGEMM
