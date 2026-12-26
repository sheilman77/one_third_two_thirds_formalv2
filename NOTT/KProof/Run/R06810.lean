import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,37],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111111,[],[[84092267254550000,2,3,4],[565519408534000000000,5,2,4],[38763176231870000,7,4,5],[19540318274670000000,1,6],[1938158811594000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-13581892544903,26,0,0,0,2049269922704,0,0,1,1,1,5500533872203,0,1,0,-3451263949499,2,1,1,2033396906831,0,1,0,15873015873,3,2,1,5484660856330,0,2,2,-6902527898998,1,31746031746,5,2,1,4353622039262,0,1,1,2293823665882,7,3,1,4337749023389] ++ ([0,2,5,47619047619,3,3440735498823,11,3,1,3786942495366,0,1,3,5093155082892,15,4,1,2640030662425,0,2,11,4587647331764,7,6790873443856,21,3,1,1745337408584,0,1,5,7824853892034,23,4,1,1729464392711,0,2,21,63492063492,7,10433138522712,31,5,1,31746031747,0,2] ++ [23,8488591804820,15,13041423153390,33,2,1,5484660856329,0,1,1,31746031748,35,3,1,5468787840456,0,2,33,47619047619,3,47619047622,37,3,1,4337749023388,0,2,33,3440735498823,5,47619047622,39,4,1,4321876007515,0,3,37,63492063492,35,4587647331764,7,63492063496,43,4,1,3771069479492])) ++ ([0,2,35,6790873443856,11,63492063496,47,5,1,2624157646551,0,3,43,5734559164705,39,8488591804820,15,79365079370,53,4,1,1729464392710,0,2,37,10433138522712,21,63492063496,55,5,1,1713591376837,0,3,53,79365079365,39,13041423153390,23,79365079370,63,6,1,15873015873,0,3,55,10186310165784] ++ ([47,15649707784068,31,95238095244,101,4,1,4321876007515,0,1,37,63492063492,103,5,1,4306002991642,0,2,101,79365079365,39,79365079365,111,6,1,2608284630678,0,2,103,10186310165784,47,95238095238,117,5,1,1713591376837,0,2,101,13041423153390,53,79365079365,119,6,1,1697718360964,0,3] ++ [117,95238095238,103,15649707784068,55,95238095238,127,7,1,0,0,3,119,11884028526748,111,18257992414746,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,101,103,111,117,119,127],26,127,-13581892544903,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2049269922704,0,15425846683084,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,101,103,111,117,119,127]⟩] (HAppend.hAppend [⟨1,5500533872203,0,18877110632583,[(0, -3451263949499)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,101,103,111,117,119,127]⟩] [⟨2,2033396906831,0,15666287133712,[(0, 15873015873)],[2,3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5484660856330,0,22568815032710,[(2, -6902527898998),(1, 31746031746)],[3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4353622039262,0,16583286966701,[(1, 2293823665882)],[5,7,15,21,23,31,37,39,47,53,55,63,101,103,111,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4337749023389,0,19128079533887,[(5, 47619047619),(3, 3440735498823)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3786942495366,0,17835419691509,[(3, 5093155082892)],[11,15,31,43,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2640030662425,0,13247772359745,[(11, 4587647331764),(7, 6790873443856)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1745337408584,0,8758433074667,[(5, 7824853892034)],[21,23,31,53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1729464392711,0,8694941011175,[(21, 63492063492),(7, 10433138522712)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,31746031747,0,206349206355,[(23, 8488591804820),(15, 13041423153390)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,5484660856329,0,24250660377795,[(1, 31746031748)],[33,35,37,39,43,47,53,55,63,101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,5468787840456,0,27926491762049,[(33, 47619047619),(3, 47619047622)],[35,39,43,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4337749023388,0,20809924878972,[(33, 3440735498823),(5, 47619047622)],[37,39,47,53,55,63,101,103,111,117,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4321876007515,0,23338844430285,[(37, 63492063492),(35, 4587647331764),(7, 63492063496)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3771069479492,0,21495378059884,[(35, 6790873443856),(11, 63492063496)],[43,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2624157646551,0,15760818895179,[(43, 5734559164705),(39, 8488591804820),(15, 79365079370)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,1729464392710,0,10376786356260,[(37, 10433138522712),(21, 63492063496)],[53,55,63,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1713591376837,0,10297421276895,[(53, 79365079365),(39, 13041423153390),(23, 79365079370)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,15873015873,0,111111111111,[(55, 10186310165784),(47, 15649707784068),(31, 95238095244)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 37 (default : Site)) (HAppend.hAppend [⟨20,4321876007515,0,25020689775376,[(37, 63492063492)],[101,103,111,117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,4306002991642,0,27533736310816,[(101, 79365079365),(39, 79365079365)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2608284630678,0,18257992414746,[(103, 10186310165784),(47, 95238095238)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨23,1713591376837,0,11979266621986,[(101, 13041423153390),(53, 79365079365)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,1697718360964,0,11884028526748,[(117, 95238095238),(103, 15649707784068),(55, 95238095238)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 11884028526748),(111, 18257992414746),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,101,103,111,117,119]⟩
def initial : Sparse.Cells := [(25, 100, 976997467088755),(24, 30, -42714802124975),(23, 5, -16041561645165),(22, 28, -158465895306352),(21, 10, -141112452140474),(20, 2, -28125404617745),(19, 42, 305766854438092),(18, 15, -43962628084776),(17, 3, -14237098572295),(16, 18, -120930830538002),(15, 5, -61112554476815),(14, 8, -113780698316379),(13, 2, -28252388744729),(12, 3, -54328511210475),(11, 1, -17001410462654),(10, 9, 35313777603690),(9, 4, -20831771978797),(8, 1, -6914478936486),(7, 5, -43015933403743),(6, 2, -27283647724900),(5, 3, -45280200673939),(4, 1, -14739332828520),(3, 2, -37469957890684),(2, 1, -13566019529030),(1, 1, -17033156494402),(0, 1, -13581892544903)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06810

namespace NOTTKernel.R06810
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,37],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06810
