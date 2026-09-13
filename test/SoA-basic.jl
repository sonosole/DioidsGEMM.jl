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
end

