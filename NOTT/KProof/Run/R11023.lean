import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,23],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216069247338043734379885,[],[[36737452932389197507976800000,4,3,4],[10386559013028361287710800000,3,5,6,5],[2992702956200118542911650000,7,6,7],[365684572562800000,24,7,1214711769170000,9492800247880647],[1696847709902829003710000000,1,0],[1696847709902829003710000000,1,1],[1696847709902829003710000000,1,2],[1696847709902829003710000000,1,3],[1696847709902829003710000000,1,4],[1696847709902829003710000000,1,5],[1696847709902829003710000000,1,6],[1696847709902829003710000000,1,7]]⟩
def wire : List Int := (([8,0,-26268655719779,20,0,0,1,3668021036528,0,0,1,1,1,3666624122665,0,1,0,1396913863,3,2,1,3885401791889,0,1,1,-437555338448,7,3,1,4183700382268,0,1,3,-894895771137,11,3,1,639454153636,0,1,3,9737842914759,15,4,1,937752744015,0,2] ++ [11,-1193194361516,7,12983790553012,23,4,1,7598861256836,0,1,7,-13660643498272,31,5,1,4352913618583,0,2,23,16229738191265,15,-17075804372840,39,4,1,3247718878927,0,1,7,3743926013364,47,5,1,1771240674,0,2,39,16229738191265,15,4679907516705,55,5,1,6662879753495,0,2,39,-17075804372840]) ++ ([23,4679907516705,63,6,1,3416932115242,0,3,55,19475685829518,47,-20490965247408,31,5615889020046,95,6,1,2130509678087,0,1,31,13334423642976,127,7,1,1194528174746,0,2,95,6551870523387,63,15556827583472,151,5,1,6404333082090,0,1,23,5972640873730,159,6,1,3158385443837,0,2,151,19475685829518] ++ [31,7167169048476,183,6,1,5468351578749,0,2,151,5615889020046,55,7167169048476,191,7,1,2222403940496,0,3,183,22721633467771,159,6551870523387,63,8361697223222,223,7,1,935981503341,0,2,159,15556827583472,95,8361697223222,255,8,1,0,0,3,223,7487852026728,191,17779231523968,127,9556225397968]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255],20,255,-26268655719779,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3668021036528,0,17410485379395,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] [⟨1,3666624122665,0,17409088465532,[(0, 1396913863)],[1,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,3885401791889,0,17846643803980,[(1, -437555338448)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,4183700382268,0,22285785803749,[(3, -894895771137)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,639454153636,0,8108800889221,[(3, 9737842914759)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,937752744015,0,9301995250737,[(11, -1193194361516),(7, 12983790553012)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,7598861256836,0,45413711084191,[(7, -13660643498272)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4352913618583,0,29183972892926,[(23, 16229738191265),(15, -17075804372840)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3247718878927,0,20851825925297,[(7, 3743926013364)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,1771240674,0,4622087734032,[(39, 16229738191265),(15, 4679907516705)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6662879753495,0,44588738810958,[(39, -17075804372840),(23, 4679907516705)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3416932115242,0,25113052981440,[(55, 19475685829518),(47, -20490965247408),(31, 5615889020046)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2130509678087,0,15849549249950,[(31, 13334423642976)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,1194528174746,0,9556225397968,[(95, 6551870523387),(63, 15556827583472)],[127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,6404333082090,0,42520365439718,[(23, 5972640873730)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3158385443837,0,23044679610200,[(151, 19475685829518),(31, 7167169048476)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,5468351578749,0,40500864991739,[(151, 5615889020046),(55, 7167169048476)],[183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2222403940496,0,17779231523968,[(183, 22721633467771),(159, 6551870523387),(63, 8361697223222)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,935981503341,0,7487852026728,[(159, 15556827583472),(95, 8361697223222)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 7487852026728),(191, 17779231523968),(127, 9556225397968)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(19, 33, 35240226897842),(18, 7, -50911464476211),(17, 15, -224038903547313),(16, 3, -92849519595090),(15, 4, -86268828486895),(14, 1, -35287712540043),(13, 11, -114031321502898),(12, 3, -51955037992870),(11, 8, -206186515747965),(10, 2, -77512034172045),(9, 3, -31042315631072),(8, 1, -23855783902137),(7, 3, -91958308921798),(6, 1, -41260353413773),(5, 2, -32776084953610),(4, 1, -16966971229605),(3, 1, -27599709915501),(2, 1, -26704814144364),(1, 1, -26267258805916),(0, 1, -26268655719779)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,27,[]⟩,⟨1,22,[]⟩,⟨3,16,[]⟩,⟨7,6,[]⟩,⟨11,17,[]⟩]
def batchB005 : List Choice := [⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R11023

namespace NOTTKernel.R11023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,23],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11023
