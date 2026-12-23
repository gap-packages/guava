##
###################### GUAVA test file
##
## Focused tests for decoder and construction APIs not directly invoked in
## the current .tst files.
##
gap> F := GF(2);;
gap> C := HammingCode(3,F);;
gap> c := CodewordNr(C,2);;
gap> v := ShallowCopy(c);;
gap> v[1] := v[1] + One(F);;
gap> v := Codeword(v);;
gap> HammingDecoder(C,v) = InformationWord(C,c);
true
gap> PermutationDecode(C,v) = c;
true
gap> PermutationDecodeNC(C,v,AutomorphismGroup(C)) = c;
true
gap> B := BCHCode(7,1,3,F);;
gap> c := CodewordNr(B,2);;
gap> v := ShallowCopy(c);;
gap> v[1] := v[1] + One(F);;
gap> v := Codeword(v);;
gap> CyclicDecoder(B,v) = InformationWord(B,c);
true
gap> C := HammingCode(4,F);;
gap> c := CodewordNr(C,2);;
gap> v := ShallowCopy(c);;
gap> v[1] := v[1] + One(F);;
gap> v := Codeword(v);;
gap> BitFlipDecoder(C,v) = c;
true

gap> F5 := GF(5);;
gap> R := PolynomialRing(F5,1);;
gap> P := [Zero(F5),One(F5),2*One(F5),3*One(F5)];;
gap> C := GeneralizedReedSolomonCode(P,2,R);;
gap> c := NullWord(4,F5);;
gap> r := Codeword([One(F5),Zero(F5),Zero(F5),Zero(F5)],F5);;
gap> L := GeneralizedReedSolomonListDecoder(C,r,2);;
gap> ForAny(L,w->w=c);
true
gap> N := NearestNeighborDecodewords(C,r,2);;
gap> c in N;
true
gap> NG := NearestNeighborGRSDecodewords(C,r,2);;
gap> ForAny(NG,pair->pair[1]=c);
true

gap> B := ConstructionBCode(HammingCode(3,F));;
gap> [WordLength(B),Dimension(B)];
[ 3, 1 ]
gap> RCode := ResidueCode(BCHCode(15,7));;
gap> [WordLength(RCode),Dimension(RCode)];
[ 8, 4 ]
gap> LCode := LengthenedCode(CordaroWagnerCode(5));;
gap> [WordLength(LCode),Dimension(LCode)];
[ 6, 3 ]
gap> VCode := ConversionFieldCode(RepetitionCode(2,GF(4)));;
gap> [WordLength(VCode),Size(VCode)];
[ 4, 4 ]
gap> S := SimplexCode(3,F);;
gap> [WordLength(S),Dimension(S)];
[ 7, 3 ]
gap> C := GeneratorMatCode(One(F)*[[0,1,1,0],[0,1,0,1],[0,0,1,1]],F);;
gap> Std := StandardFormCode(C);;
gap> List(GeneratorMat(Std),row->row{[1..Dimension(Std)]}) =
> IdentityMat(Dimension(Std),F);
true
gap> H := HammingCode(3,F);;
gap> w := Codeword("1011011",H);;
gap> Coset := CosetCode(H,w);;
gap> Size(Coset) = Size(H);
true
gap> D := DirectProductCode(RepetitionCode(2,F),RepetitionCode(2,F));;
gap> [WordLength(D),Dimension(D)];
[ 4, 1 ]
gap> Concat := ConcatenationCode(RepetitionCode(2,F),RepetitionCode(2,F));;
gap> [WordLength(Concat),Dimension(Concat)];
[ 4, 1 ]
