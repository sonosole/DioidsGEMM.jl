@testset "Basic Array Ops" begin
    a = randn(3,4)
    x = Dioid{max,+}(a)
    @test size(a) == size(x)
    @test axes(a) == axes(x)
    @test ndims(a) == ndims(x)
    @test length(a) == length(x)
    @test eachindex(a) == eachindex(x)
    @test eltype(a) == eltype(x)
    @test eltype(similar(x)) == eltype(x)
    @test isempty(x) == false
    @test typeof(one(x)) == typeof(zero(x)) == typeof(x)
    @test all(Dioid{max,+}(a[1:2,3:4]) .== x[1:2,3:4])
    @test all(Dioid{max,+}(map(exp,a)) .== map(exp,x))

    fn(x,y) = sqrt(x^2 + y^2)
    _3 = Dioid{fn,+}(rand([3.],3,4))
    _4 = Dioid{fn,+}(rand([4.],1,4))
    _5 = Dioid{fn,+}(5ones(3,4))
    @test all(_3 .+ _4 .== _5)

    _3 = Dioid{+,fn}(rand([3.],3,4))
    _4 = Dioid{+,fn}(rand([4.],1,4))
    _5 = Dioid{+,fn}(5ones(3,4))
    @test all(_3 .* _4 .== _5)
end

