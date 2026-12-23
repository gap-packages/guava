##
## Basic code transformation tests
##
gap> START_TEST("Code transformations");;
gap> T_F := GF(2);;
gap> T_C := GeneratorMatCode([[1,1,0,0]] * Z(2)^0, T_F);;
gap> T_D := DualCode(T_C);;
gap> [Dimension(T_D), Size(T_D), DualCode(T_D) = T_C];
[ 3, 8, true ]
gap> T_H := HullCode(T_C);;
gap> [Dimension(T_H), T_H = T_C];
[ 1, true ]
gap> T_left := GeneratorMatCode(
>     [[1,0,0,0,0],[0,1,0,0,0],[0,0,1,0,0]] * Z(2)^0, T_F);;
gap> T_right := GeneratorMatCode(
>     [[1,0,0,0,0],[0,1,0,0,0],[0,0,0,1,0]] * Z(2)^0, T_F);;
gap> T_intersection := IntersectionCode(T_left, T_right);;
gap> [Dimension(T_intersection), Size(T_intersection),
>     ForAll(AsSSortedList(T_intersection),
>            w -> w in T_left and w in T_right)];
[ 2, 4, true ]
gap> T_small := RepetitionCode(4, T_F);;
gap> T_middle := EvenWeightSubcode(WholeSpaceCode(4, T_F));;
gap> T_large := WholeSpaceCode(4, T_F);;
gap> T_aux_small := RepetitionCode(1, T_F);;
gap> T_aux_large := WholeSpaceCode(3, T_F);;
gap> T_X := ConstructionXCode([T_large, T_small, T_middle],
>     [T_aux_large, T_aux_small]);;
gap> [WordLength(T_X), Dimension(T_X), Size(T_X), MinimumDistance(T_X)];
[ 8, 4, 16, 3 ]
gap> T_big := WholeSpaceCode(5, T_F);;
gap> T_C2 := GeneratorMatCode(
>     [[1,0,0,0,0],[0,1,0,0,0],[0,0,1,0,0]] * Z(2)^0, T_F);;
gap> T_C3 := GeneratorMatCode(
>     [[1,0,0,0,0],[0,1,0,0,0],[0,0,0,1,0]] * Z(2)^0, T_F);;
gap> T_XX := ConstructionXXCode(T_C2, T_big, T_C3,
>     WholeSpaceCode(2, T_F), WholeSpaceCode(2, T_F));;
gap> [WordLength(T_XX), Dimension(T_XX), Size(T_XX),
>     MinimumDistance(T_XX)];
[ 9, 5, 32, 1 ]