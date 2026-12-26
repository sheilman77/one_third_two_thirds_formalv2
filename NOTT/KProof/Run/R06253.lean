import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017897341140,[],[[158794248232800000,3,5,6,5],[39173431273520000,7,7,8],[4494714390320000000,27,9418],[19885934600000000,1,0],[19885934600000000,1,1],[19885934600000000,1,2],[19885934600000000,1,3],[19885934600000000,1,4],[19885934600000000,1,5],[19885934600000000,1,6],[19885934600000000,1,7],[19885934600000000,1,8]]⟩
def wire : List Int := (([9,6,-39622766391202,28,0,0,0,4512611731458,-26968286341920,0,1,1,0,4510623137998,-26968286341920,1,0,1988593460,2,1,1,4510623137998,0,1,0,1988593460,3,2,1,4508634544538,0,2,2,3977186920,1,3977186920,5,2,1,4508634544538,-26968286341920,1,1,3977186920,7,3,1,4654324601935] ++ ([0,2,5,-437070172191,3,-437070172191,9,2,1,4508634544538,-26968286341920,1,1,3977186920,11,3,1,4506645951078,0,2,9,5965780380,3,5965780380,13,3,1,4506645951078,-26968286341920,2,9,5965780380,5,5965780380,15,4,1,5625991642779,0,3,13,-4477382766804,11,-4477382766804,7,-3886668163376,23,4] ++ [1,4652336008475,0,1,7,7954373840,31,5,1,5624003049319,0,2,23,-4858335204220,15,9942967300,39,4,1,2916714875291,0,1,7,6950438906576,47,5,1,3888381916135,0,2,39,-4858335204220,15,8688048633220,55,5,1,2914726281831,0,2,39,9942967300,23,8688048633220,63,6,1,3886393322675])) ++ ([0,3,55,-5830002245064,47,11931560760,31,10425658359864,95,6,1,7209956938187,0,1,31,-9515723333208,127,7,1,5472347211543,0,2,95,12163268086508,63,-11101677222076,223,7,1,2316969583072,0,1,95,34250911485805,255,8,1,579359856428,0,2,223,13900877813152,127,39143898840920,271,5,1,5046631786351] ++ ([0,1,15,2896799282140,287,6,1,5044643192891,0,2,271,11931560760,31,3476159138568,303,6,1,3309022059707,0,2,271,10425658359864,47,3476159138568,319,7,1,3307033466247,0,3,303,13920154220,287,12163268086508,63,4055518994996,351,7,1,6630597081759,0,2,287,-11101677222076,95,4055518994996,383,8] ++ [1,4892987355115,0,3,351,13900877813152,319,-12687631110944,127,4634878851424,479,8,1,1737609726644,0,2,351,39143898840920,223,4634878851424,511,9,1,0,0,3,479,15638487539796,383,44036886196035,255,5214238707852])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511],28,511,-39622766391202,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4512611731458,-26968286341920,33955735563697,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨1,4510623137998,-26968286341920,33953746970237,[(0, 1988593460)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] [⟨2,4510623137998,0,33953746970237,[(0, 1988593460)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,4508634544538,0,33949769783317,[(2, 3977186920),(1, 3977186920)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4508634544538,-26968286341920,33949769783317,[(1, 3977186920)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4654324601935,0,34386839955508,[(5, -437070172191),(3, -437070172191)],[7,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4508634544538,-26968286341920,37485023534252,[(1, 3977186920)],[9,11,13,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4506645951078,0,37479057753872,[(9, 5965780380),(3, 5965780380)],[11,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4506645951078,-26968286341920,37479057753872,[(9, 5965780380),(5, 5965780380)],[13,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5625991642779,0,41956440520676,[(13, -4477382766804),(11, -4477382766804),(7, -3886668163376)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4652336008475,0,36114506714852,[(7, 7954373840)],[23,31,55,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5624003049319,0,43682118686560,[(23, -4858335204220),(15, 9942967300)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2916714875291,0,27436401048932,[(7, 6950438906576)],[39,47,55,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3888381916135,0,33268391887456,[(39, -4858335204220),(15, 8688048633220)],[47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2914726281831,0,27426458081632,[(39, 9942967300),(23, 8688048633220)],[55,63,127,255,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3886393322675,0,33256460326696,[(55, -5830002245064),(47, 11931560760),(31, 10425658359864)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,7209956938187,0,53366028006809,[(31, -9515723333208)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5472347211543,0,44358137548772,[(95, 12163268086508),(63, -11101677222076)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨18,2316969583072,0,19115116521004,[(95, 34250911485805)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,579359856428,0,5214238707852,[(223, 13900877813152),(127, 39143898840920)],[255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5046631786351,0,41788833599175,[(15, 2896799282140)],[271,287,303,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5044643192891,0,43512523171599,[(271, 11931560760),(31, 3476159138568)],[287,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3309022059707,0,31363175239311,[(271, 10425658359864),(47, 3476159138568)],[303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3307033466247,0,31349255085091,[(303, 13920154220),(287, 12163268086508),(63, 4055518994996)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6630597081759,0,54782386380716,[(287, -11101677222076),(95, 4055518994996)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4892987355115,0,44036886196035,[(351, 13900877813152),(319, -12687631110944),(127, 4634878851424)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,1737609726644,0,15638487539796,[(351, 39143898840920),(223, 4634878851424)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 15638487539796),(383, 44036886196035),(255, 5214238707852)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(27, 226, 446156080480337),(26, 41, -525049268007422),(25, 135, -5574697063806567),(24, 30, -1535541054352077),(23, 66, -2033878952545704),(22, 19, -604088910166725),(21, 19, -777651023485125),(20, 8, -329088310568277),(19, 50, -300967148694635),(18, 11, -214808846248609),(17, 39, -1765680013186578),(16, 11, -591568872592464),(15, 28, -997060127327574),(14, 6, -193354070055270),(13, 11, -396643617001608),(12, 3, -99310295629311),(11, 11, -486895915927176),(10, 3, -120137749227519),(9, 8, -352262704825397),(8, 2, -133158242344724),(7, 3, -118832504491326),(6, 1, -66585086952742),(5, 3, -120161612349039),(4, 1, -66585086952742),(3, 2, -79233601221644),(2, 1, -39620777797742),(1, 1, -66589064139662),(0, 1, -66591052733122)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,17,[]⟩,⟨7,4,[]⟩,⟨9,9,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06253

namespace NOTTKernel.R06253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06253
