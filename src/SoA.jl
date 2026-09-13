# Struct of Array, or Array in Struct


# show falls back to its innner AbstractArray
function Base.show(io::IO, x::Dioid{⨁, ⨀, A}) where {⨁, ⨀, A <: AbstractArray}
    print(io, "Dioid{$⨁,$⨀} contains ")
    display(x.data)
end
