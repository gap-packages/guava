gap> C := BestKnownLinearCode( 18, 9, GF(2) );;
gap> Display(C);
a linear [18,9,6]3..5 extended code of
a cyclic [17,9,5]3..4 quadratic residue code over GF(2)
gap> C := BestKnownLinearCode( 24,  12, GF(2));;
gap> Display(C);
a linear [24,12,8]4 extended binary Golay code over GF(2)
gap> C := BestKnownLinearCode( 42,  21, GF(2));;
gap> Display(C);
a linear [42,21,10]6..13 code defined by generator matrix over GF(2)
gap> D := ExtendedCode(QRCode(41,2));;
gap> Display(D);
a linear [42,21,8..10]6..13 extended code  of
a cyclic [41,21,7..10]6..12 quadratic residue code over GF(2)
gap> C=D;
false
gap> IsEquivalent(C,D);
true
gap> C := BestKnownLinearCode( 48,  24, GF(2));;
gap> Display(C);
a linear [48,24,12]7..24 code defined by generator matrix over GF(2)
gap> D := ExtendedCode(QRCode(47,2));;
gap> Display(D);
a linear [48,24,12]7..24 extended code of
a cyclic [47,24,11]6..16 quadratic residue code over GF(2)
gap> C=D;
false
gap> IsEquivalent(C,D);
false
gap> C := BestKnownLinearCode( 80,  40, GF(2));;
gap> Display(C);
a linear [80,40,16]10..40 code defined by generator matrix over GF(2)
gap> D := ExtendedCode(QRCode(79,2));;
gap> Display(D);
a linear [80,40,12..16]10..40 extended code of
a cyclic [79,40,11..18]10..28 quadratic residue code over GF(2)
gap> C=D;
true
gap> C := BestKnownLinearCode( 90,  45, GF(2));;
gap> Display(C);
a linear [90,45,18..20]11..45 extended code of
a cyclic [89,45,1..20]11..29 code defined by generator polynomial over GF(2)
gap> D := ExtendedCode(QRCode(89,2));;
gap> Display(D);
a linear [90,45,10..18]11..45 extended code of
a cyclic [89,45,10..20]11..29 quadratic residue code over GF(2)
gap> C=D;
false
gap> C := BestKnownLinearCode( 104, 52, GF(2));;
gap> Display(C);
a linear [104,52,20..24]13..52 code defined by generator matrix over GF(2)
gap> D := ExtendedCode(QRCode(103,2));;
gap> Display(D);
a linear [104,52,12..20]13..52 extended code of
a cyclic [103,52,11..24]13..38 quadratic residue code over GF(2)
gap> C=D;
false
gap> C:=QRCode(7,9);;
gap> Display(C);
a cyclic [7,4,1..4]2..3 quadratic residue code over GF(9)
