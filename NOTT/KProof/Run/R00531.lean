import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002253776970,[],[[123190544218200000,0,1,2],[782055216203200000,0,2,3],[36578429294600000,0,4,5],[5821337323350000000,1,5],[3756294950000000,1,0],[3756294950000000,1,1],[3756294950000000,1,2],[3756294950000000,1,3],[3756294950000000,1,4]]⟩
def wire : List Int := (([6,4,-7435560324062,21,0,0,0,584011879810,0,0,1,1,1,583636250315,0,1,0,375629495,2,1,1,583636250315,0,1,0,375629495,3,2,1,583260620820,0,2,2,751258990,1,751258990,5,2,1,583260620820,0,1,1,1232656701172,7,3,1,582884991325] ++ [0,2,5,1126888485,3,1126888485,9,2,1,583260620820,0,1,1,7821303421022,11,3,1,582884991325,0,2,9,1126888485,3,7821679050517,13,3,1,582884991325,0,2,9,1233032330667,5,1126888485,15,4,1,582509361830,0,3,13,1502517980,11,1502517980,7,1502517980,18,2]) ++ ([1,583260620820,0,1,2,751258990,19,3,1,582884991325,0,2,18,1126888485,3,1126888485,23,4,1,582509361830,0,2,19,1502517980,7,1502517980,27,4,1,582509361830,0,2,19,7822054680012,11,1502517980,31,5,1,582133732335,0,3,27,1878147475,23,1878147475,15,1878147475] ++ ([41,3,1,1126888485,0,1,9,2112185489951,43,4,1,751258990,0,2,41,1502517980,11,2694319222286,45,4,1,751258990,0,2,41,1233407960162,13,2694319222286,47,5,1,375629495,0,3,45,1878147475,43,1878147475,15,3276452954621,59,5,1,375629495,0,2,43,1878147475] ++ [27,2910668661675,63,6,1,0,0,3,59,2253776970,47,2253776970,31,3492802394010])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,41,43,45,47,59,63],21,63,-7435560324062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,584011879810,0,3282463026541,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,41,43,45,47,59,63]⟩] [⟨1,583636250315,0,3282087397046,[(0, 375629495)],[1,3,5,7,9,11,13,15,19,23,27,31,41,43,45,47,59,63]⟩]) (HAppend.hAppend [⟨2,583636250315,0,3282087397046,[(0, 375629495)],[2,3,7,11,15,18,19,23,27,31,43,47,59,63]⟩] [⟨3,583260620820,0,3281336138056,[(2, 751258990),(1, 751258990)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,583260620820,0,2699578035216,[(1, 1232656701172)],[5,7,13,15,23,31,45,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,582884991325,0,3280209249571,[(5, 1126888485),(3, 1126888485)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,583260620820,0,2117819932376,[(1, 7821303421022)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,582884991325,0,2698451146731,[(9, 1126888485),(3, 7821679050517)],[11,15,27,31,43,47,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,582884991325,0,2698451146731,[(9, 1233032330667),(5, 1126888485)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,582509361830,0,3278706731591,[(13, 1502517980),(11, 1502517980),(7, 1502517980)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,583260620820,0,3497309947950,[(2, 751258990)],[18,19,23,27,31,59,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,582884991325,0,3496183059465,[(18, 1126888485),(3, 1126888485)],[19,23,27,31,59,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,582509361830,0,3494680541485,[(19, 1502517980),(7, 1502517980)],[23,31,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,582509361830,0,2912922438645,[(19, 7822054680012),(11, 1502517980)],[27,31,59,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,582133732335,0,3492802394010,[(27, 1878147475),(23, 1878147475),(15, 1878147475)],[31,63]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨15,1126888485,0,5634442425,[(9, 2112185489951)],[41,43,45,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,751258990,0,4131924445,[(41, 1502517980),(11, 2694319222286)],[43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,751258990,0,4131924445,[(41, 1233407960162),(13, 2694319222286)],[45,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,375629495,0,2253776970,[(45, 1878147475),(43, 1878147475),(15, 3276452954621)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨19,375629495,0,2253776970,[(43, 1878147475),(27, 2910668661675)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,0,0,0,[(59, 2253776970),(47, 2253776970),(31, 3492802394010)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,41,43,45,47,59]⟩
def initial : Sparse.Cells := [(20, 45, 54026397894779),(19, 10, 31548514603534),(18, 15, 18030865230487),(17, 3, 4538100573352),(16, 4, 11744501246064),(15, 1, 2498304216406),(14, 20, -65465374243692),(13, 6, 2332488797520),(12, 6, -43358918732490),(11, 3, -22299919641276),(10, 1, -7434433435577),(9, 8, -24476507258222),(8, 2, -4582250047788),(7, 3, 1161736844820),(6, 1, 386118726455),(5, 3, -21068014199094),(4, 1, -6202527993395),(3, 2, -14868866871154),(2, 1, -7435184694567),(1, 1, -7435184694567),(0, 1, -7435560324062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,27,[]⟩,⟨2,35,[23]⟩,⟨3,14,[6]⟩]
def batchB003 : List Choice := [⟨5,36,[1,2,9,16,20,21,27,33]⟩,⟨7,18,[1,2,8,13,14]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,10,[]⟩,⟨19,6,[]⟩,⟨23,4,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00531

namespace NOTTKernel.R00531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00531
