import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035792195724,[],[[22538175171920000,7,5,6],[28779960206780000,7,6,7],[24523732752380000,7,7,8],[241581318689200000,6,8],[39769106360000000,1,0],[39769106360000000,1,1],[39769106360000000,1,2],[39769106360000000,1,3],[39769106360000000,1,4],[39769106360000000,1,5],[39769106360000000,1,6],[39769106360000000,1,7],[39769106360000000,1,8]]⟩
def wire : List Int := (([9,7,-22967465313476,28,0,0,0,2451605382612,0,0,1,1,0,2447628471976,0,1,0,3976910636,2,1,0,2447628471976,0,1,0,3976910636,3,2,1,2443651561340,0,2,2,7953821272,1,7953821272,5,2,1,3277859565282,0,1,1,-1660462186612,7,3,1,3273882654646] ++ ([0,2,5,11930731908,3,-2490693279918,15,4,1,3985231654950,0,1,7,-2845396001216,31,5,1,4541441088213,0,1,15,-2781047166315,63,6,1,1723460316487,0,1,31,16907884630356,95,6,1,3197959763152,0,1,31,8060887950366,127,7,1,379978991426,0,2,95,19725865402082,63,9404369275427] ++ [143,5,1,3797340112194,0,1,15,939457713780,159,6,1,4353549545457,0,2,143,-3337256599578,31,1127349256536,191,7,1,1535568773731,0,2,159,19725865402082,63,1315240799292,223,7,1,3010068220396,0,2,159,9404369275427,95,1315240799292,255,8,1,192087448670,0,3,223,22543846173808,191,10747850600488])) ++ ([127,1503132342048,261,3,1,3085772116612,0,1,5,576262346010,263,4,1,3081795205976,0,2,261,15907642544,7,768349794680,271,5,1,3793144206280,0,2,263,-3556745001520,15,960437243350,287,6,1,4349353639543,0,2,271,-3337256599578,31,1152524692020,319,7,1,1531372867817,0,2,287,19725865402082] ++ ([63,1344612140690,351,7,1,3005872314482,0,2,287,9404369275427,95,1344612140690,383,8,1,187891542756,0,3,351,22543846173808,319,10747850600488,127,1536699589360,399,6,1,3605252663524,0,2,271,1127349256536,143,1152524692020,415,7,1,4161462096787,0,3,399,-3893466032841,287,1315240799292,159,1344612140690,447,8] ++ [1,1343481325061,0,3,415,22543846173808,319,1503132342048,191,1536699589360,479,8,1,2817980771726,0,3,415,10747850600488,351,1503132342048,223,1536699589360,511,9,1,0,0,4,479,25361826945534,447,12091331925549,383,1691023884804,255,1728787038030])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,261,263,271,287,319,351,383,399,415,447,479,511],28,511,-22967465313476,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2451605382612,0,21434771664406,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,261,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2447628471976,0,21430794753770,[(0, 3976910636)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,261,263,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,2447628471976,0,21430794753770,[(0, 3976910636)],[2,3,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2443651561340,0,21422840932498,[(2, 7953821272),(1, 7953821272)],[3,7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3277859565282,0,23925464944324,[(1, -1660462186612)],[5,7,15,31,63,95,127,143,159,191,223,255,261,263,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3273882654646,0,23913534212416,[(5, 11930731908),(3, -2490693279918)],[7,15,31,63,95,127,143,159,191,223,255,263,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3985231654950,0,26758930213632,[(7, -2845396001216)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4541441088213,0,29539977379947,[(15, -2781047166315)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1723460316487,0,12632092749591,[(31, 16907884630356)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3197959763152,0,22953588876246,[(31, 8060887950366)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,379978991426,0,3227723474164,[(95, 19725865402082),(63, 9404369275427)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3797340112194,0,28865246441022,[(15, 939457713780)],[143,159,191,223,255,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4353549545457,0,32202503040600,[(143, -3337256599578),(31, 1127349256536)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1535568773731,0,12476637638518,[(159, 19725865402082),(63, 1315240799292)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3010068220396,0,24272633211838,[(159, 9404369275427),(95, 1315240799292)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,192087448670,0,1728787038030,[(223, 22543846173808),(191, 10747850600488),(127, 1503132342048)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,3085772116612,0,25286645928820,[(5, 576262346010)],[261,263,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3081795205976,0,25270738286276,[(261, 15907642544),(7, 768349794680)],[263,271,287,319,351,383,399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3793144206280,0,28827483287796,[(263, -3556745001520),(15, 960437243350)],[271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4349353639543,0,32164739887374,[(271, -3337256599578),(31, 1152524692020)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,1531372867817,0,12438874485292,[(287, 19725865402082),(63, 1344612140690)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3005872314482,0,24234870058612,[(287, 9404369275427),(95, 1344612140690)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,187891542756,0,1691023884804,[(351, 22543846173808),(319, 10747850600488),(127, 1536699589360)],[383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3605252663524,0,30741712066516,[(271, 1127349256536),(143, 1152524692020)],[399,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4161462096787,0,34635178099357,[(399, -3893466032841),(287, 1315240799292),(159, 1344612140690)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1343481325061,0,12091331925549,[(415, 22543846173808),(319, 1503132342048),(191, 1536699589360)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2817980771726,0,25361826945534,[(415, 10747850600488),(351, 1503132342048),(223, 1536699589360)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 25361826945534),(447, 12091331925549),(383, 1691023884804),(255, 1728787038030)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,261,263,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(27, 152, 584784067835438),(26, 48, -915623839427066),(25, 48, -390702036414326),(24, 26, -765345773136652),(23, 10, -262490810228580),(22, 32, -758737317665),(21, 13, -275028177917334),(20, 13, -145272226610814),(19, 10, -304904565861663),(18, 7, -192617538657568),(17, 4, -97231206797374),(16, 1, -24047688243442),(15, 24, -1486598043937),(14, 9, -188065020736632),(13, 9, -99595053936732),(12, 6, -180235817555059),(11, 3, -81222290442824),(10, 6, -22470588391525),(9, 3, -68201141232011),(8, 3, -41660151192041),(7, 3, -92383805083109),(6, 3, -84040663584164),(5, 3, -75504475580516),(4, 1, -24623950589452),(3, 2, -45911069163136),(2, 1, -22963488402840),(1, 1, -22963488402840),(0, 1, -22967465313476)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10715

namespace NOTTKernel.R10715
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10715
