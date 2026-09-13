# Struct of Array, or Array in Struct


# show falls back to its innner AbstractArray
function Base.show(io::IO, x::Dioid{⨁, ⨀, A}) where {⨁, ⨀, A <: AbstractArray}
    print(io, "Dioid{$⨁,$⨀} contains ")
    display(x.data)
end


# Basic infos of inside array
Base.size(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = size(x.data)
Base.size(x::Dioid{⊞,⊡,A}, i::Int) where {⊞,⊡, A <: AbstractArray} = size(x.data, i)
Base.axes(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = axes(x.data)
Base.axes(x::Dioid{⊞,⊡,A}, i::Int) where {⊞,⊡, A <: AbstractArray} = axes(x.data, i)
Base.ndims(::Type{Dioid{⊞,⊡,A}}) where {⊞,⊡, A <: AbstractArray} = ndims(A)
Base.ndims(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = ndims(x.data)
Base.length(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = length(x.data)
Base.eachindex(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = eachindex(x.data)
Base.isempty(x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = isempty(x.data)
Base.eltype(::Type{Dioid{⊞,⊡,A}}) where {⊞,⊡, A <: AbstractArray} = eltype(A)
Base.eltype(::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray} = eltype(A)
Base.IndexStyle(::Type{Dioid{⊞,⊡,A}}) where {⊞,⊡, A <: AbstractArray} = IndexStyle(A)

# about creation of new
function Base.similar(x::Dioid{⊞,⊡,A}, ::Type{T}=eltype(A), dims::Dims{N}=size(x)) where {⊞,⊡, A <: AbstractArray,T,N}
    return Dioid{⊞,⊡}(similar(x.data, T, dims))
end

function Base.zero(x::Dioid{⊞, ⊡, A}) where {⊞, ⊡, A <: AbstractArray}
    y = similar(x)
    fill!(y.data, zero(Dioid{⊞,⊡,eltype(A)}))
    return y
end

function Base.one(x::Dioid{⊞, ⊡, A}) where {⊞, ⊡, A <: AbstractArray}
    y = similar(x)
    fill!(y.data, one(Dioid{⊞,⊡,eltype(A)}))
    return y
end


Base.findmax(x::Dioid) = findmax(x.data)
Base.findmin(x::Dioid) = findmin(x.data)


function Base.getindex(x::Dioid{⊞, ⊡, A}, i...) where {⊞, ⊡, A <: AbstractArray}
    return Dioid{⊞, ⊡}(view(x.data, i...))
end

function Base.setindex!(x::Dioid{⊞, ⊡, A}, v, i...) where {⊞, ⊡, A <: AbstractArray}
    setindex!(x.data, v, i...)
    return x
end


function Base.map(f::Function, x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray}
    return Dioid{⊞,⊡}(map(f, x.data))
end

function Base.map!(f::Function, x::Dioid{⊞,⊡,A}) where {⊞,⊡, A <: AbstractArray}
    map!(f, x.data)
    return x
end




import Base.Broadcast.broadcasted

# (.+) like Dioid{⨁, ⨀}(rand([3.],3,4)) .+ Dioid{⨁, ⨀}(rand([4.],1,4))
function broadcasted(::typeof(+),
                    x::Dioid{⨁, ⨀, Ax},
                    y::Dioid{⨁, ⨀, Ay}) where {⨁, ⨀, Ax <: AbstractArray, Ay <: AbstractArray}
    return Dioid{⨁, ⨀}(⨁.(x.data, y.data))
end

# (.*) like Dioid{⨁,⨀}(rand([3.],3,4)) .* Dioid{⨁, ⨀}(rand([4.],1,4))
function broadcasted(::typeof(*),
                    x::Dioid{⨁, ⨀, Ax},
                    y::Dioid{⨁, ⨀, Ay}) where {⨁, ⨀, Ax <: AbstractArray, Ay <: AbstractArray}
    return Dioid{⨁, ⨀}(⨀.(x.data, y.data))
end
