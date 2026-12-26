import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006882128210,[],[[487606082305000000,0,1,2],[117952979743200000,0,3,4],[28214411987100000,0,4,5],[90691667834000000,4,1,2],[6665837585800000,4,3,4],[139563467710800000,4,4,5],[386138850000000000000,5,5,6],[906916678340000000,27,7958],[9831611730000000,1,0],[9831611730000000,1,1],[9831611730000000,1,2],[9831611730000000,1,3],[9831611730000000,1,4],[9831611730000000,1,5],[9831611730000000,1,6]]⟩
def wire : List Int := (([7,6,-8447647561799,19,0,0,0,979822340730,-5441500070040,0,1,1,0,1049715443504,-5441500070040,1,0,-69893102774,2,1,1,5898967034,0,1,0,973923373696,3,2,1,75792069808,0,2,2,-139786205548,1,1947846747392,5,2,1,1996080360744,-5441500070040,1,1,2983330988570,7,3,1,1509898041542] ++ [0,2,5,1458546957606,3,-4302317915202,9,2,1,977221176711,-5441500070040,1,1,144988533586,11,3,1,3297803015,0,2,9,2921770121088,3,217482800379,13,3,1,1923586093951,-5441500070040,2,9,2036966071330,5,217482800379,15,4,1,1437403774749,0,3,13,1944729276808,11,-5736423886936,7,289977067172,21,3]) ++ ([1,559665964066,-5441500070040,1,5,5488772987466,23,4,1,73483644864,0,2,21,1944729276808,7,6925187384144,29,4,1,487171697273,-5441500070040,2,21,289977067172,13,5745657586712,31,5,1,989378071,0,3,29,2430911596010,23,362471333965,15,7182071983390,39,4,1,2030669652984,0,1,7,-1800942325897,47,5] ++ [1,1958175386191,0,2,39,362471333965,15,-2321713937339,55,5,1,594255256306,0,2,39,8361601780822,23,-2603858057210,63,6,1,521760989513,0,3,55,434965600758,47,8618486380068,31,-3124629668652,127,7,1,0,0,1,63,3652326926591]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,127],19,127,-8447647561799,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,979822340730,-5441500070040,3024965322920,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,127]⟩] [⟨1,1049715443504,-5441500070040,4138674902164,[(0, -69893102774)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,5898967034,0,2051041949224,[(0, 973923373696)],[2,3,7,11,15,23,31,39,47,55,63,127]⟩] [⟨3,75792069808,0,2190828154772,[(2, -139786205548),(1, 1947846747392)],[3,7,11,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1996080360744,-5441500070040,8323670856178,[(1, 2983330988570)],[5,7,13,15,21,23,29,31,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1509898041542,0,7815355976048,[(5, 1458546957606),(3, -4302317915202)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,977221176711,-5441500070040,4895115475481,[(1, 144988533586)],[9,11,13,15,29,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3297803015,0,1973345354393,[(9, 2921770121088),(3, 217482800379)],[11,15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1923586093951,-5441500070040,8704266440661,[(9, 2036966071330),(5, 217482800379)],[13,15,29,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1437403774749,0,7709769241329,[(13, 1944729276808),(11, -5736423886936),(7, 289977067172)],[15,31,47,63,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,559665964066,-5441500070040,2834897868712,[(5, 5488772987466)],[21,23,29,31,55,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,73483644864,0,890168591904,[(21, 1944729276808),(7, 6925187384144)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,487171697273,-5441500070040,2958608853949,[(21, 289977067172),(13, 5745657586712)],[29,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,989378071,0,527697257939,[(29, 2430911596010),(23, 362471333965),(15, 7182071983390)],[31,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2030669652984,0,12448894308171,[(7, -1800942325897)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1958175386191,0,12270813306659,[(39, 362471333965),(15, -2321713937339)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,594255256306,0,4087292527349,[(39, 8361601780822),(23, -2603858057210)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,521760989513,0,3652326926591,[(55, 434965600758),(47, 8618486380068),(31, -3124629668652)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(63, 3652326926591)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(18, 33, 21731874404740),(17, 33, -98794914172763),(16, 7, -21785604842628),(15, 11, -119917345754704),(14, 3, -32266329837324),(13, 15, -8070627931705),(12, 3, -16240957593342),(11, 4, -4188648118930),(10, 1, -5486936758577),(9, 8, -70164718420563),(8, 2, -22535313075361),(7, 3, -19199020719973),(6, 1, -13814052201027),(5, 3, -26863502859633),(4, 1, -10975709746043),(3, 2, -14183204310832),(2, 1, -7473724188103),(1, 1, -13959040734613),(0, 1, -13889147631839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,74,[]⟩]
def batchB001 : List Choice := [⟨3,23,[]⟩,⟨5,18,[]⟩,⟨7,0,[]⟩,⟨9,17,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩]
def batchB009 : List Choice := [⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R03556

namespace NOTTKernel.R03556
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03556
