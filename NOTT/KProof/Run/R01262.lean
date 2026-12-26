import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006169539677,[],[[753390187501900000,0,2,3],[65245834975500000,4,1,2],[6524583497550000,7,2,3],[5087230757160000,7,5,6],[32622917487750000000,25,6,20,157],[8813628110000000,1,0],[8813628110000000,1,1],[8813628110000000,1,2],[8813628110000000,1,3],[8813628110000000,1,4],[8813628110000000,1,5],[8813628110000000,1,6]]⟩
def wire : List Int := (([7,4,-7028341199831,19,0,0,0,706126857291,0,0,1,1,1,914912985175,0,1,0,-208786127884,2,1,1,5288176863,0,1,0,700838680428,3,2,1,214074304747,0,2,2,-417572255768,1,1401677360856,5,2,1,704364131671,0,1,1,421097707008,7,3,1,3525451243] ++ [0,2,5,2102516041284,3,631646560512,9,2,1,1566489972119,0,1,1,6230747901131,11,3,1,992094412161,0,2,9,1723186679874,3,5199841552777,13,3,1,1355941118615,0,2,9,631646560512,5,-1954730960832,15,4,1,781545558657,0,3,13,2297582239832,11,842195414016,7,-3112080429656,23,4]) ++ ([1,2644088432,0,1,7,3525451244,31,5,1,780664195846,0,2,23,-3890100537070,15,4406814055,47,5,1,145497999661,0,1,15,3180237794980,63,6,1,144616636850,0,2,47,5288176866,31,3816285353976,75,4,1,847477775311,0,1,11,578466547400,79,5,1,636928921807,0,2] ++ [75,1052744267520,15,723083184250,95,6,1,636047558996,0,2,79,5288176866,31,867699821100,111,6,1,881362811,0,2,79,3816285353976,47,867699821100,127,7,1,0,0,3,111,6169539677,95,4452332912972,63,1012316457950]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,75,79,95,111,127],19,127,-7028341199831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,706126857291,0,1856939711272,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,75,79,95,111,127]⟩] [⟨1,914912985175,0,2975350647468,[(0, -208786127884)],[1,3,5,7,9,11,13,15,23,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,5288176863,0,1156101030844,[(0, 700838680428)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] [⟨3,214074304747,0,1573673286612,[(2, -417572255768),(1, 1401677360856)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,704364131671,0,3044542767384,[(1, 421097707008)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3525451243,0,942026726100,[(5, 2102516041284),(3, 631646560512)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1566489972119,0,6619489249647,[(1, 6230747901131)],[9,11,13,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,992094412161,0,4896302569773,[(9, 1723186679874),(3, 5199841552777)],[11,15,31,47,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1355941118615,0,6351689395589,[(9, 631646560512),(5, -1954730960832)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,781545558657,0,4054107155757,[(13, 2297582239832),(11, 842195414016),(7, -3112080429656)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2644088432,0,938501274856,[(7, 3525451244)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,780664195846,0,4828601811926,[(23, -3890100537070),(15, 4406814055)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,145497999661,0,873869360777,[(15, 3180237794980)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,144616636850,0,1012316457950,[(47, 5288176866),(31, 3816285353976)],[63,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,847477775311,0,4875199161173,[(11, 578466547400)],[75,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,636928921807,0,3822454893653,[(75, 1052744267520),(15, 723083184250)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,636047558996,0,4452332912972,[(79, 5288176866),(31, 867699821100)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,881362811,0,6169539677,[(79, 3816285353976),(47, 867699821100)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 6169539677),(95, 4452332912972),(63, 1012316457950)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,47,63,75,79,95,111]⟩
def initial : Sparse.Cells := [(18, 60, 58720926098125),(17, 19, 25867376160986),(16, 22, -66547611629231),(15, 11, -19640500062908),(14, 3, 271365259014),(13, 19, -17901396473927),(12, 8, -3412861238642),(11, 11, -56509979543949),(10, 3, -16020168846697),(9, 8, -28854763598482),(8, 2, -9145493447611),(7, 3, -1464034383186),(6, 1, -1006379426584),(5, 3, -16030745200429),(4, 1, -6816029620707),(3, 2, -12580524742030),(2, 1, -6327502519403),(1, 1, -7237127327715),(0, 1, -7028341199831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,49,[]⟩]
def batchB001 : List Choice := [⟨2,58,[39]⟩,⟨3,26,[10]⟩]
def batchB003 : List Choice := [⟨5,33,[13,27]⟩,⟨7,38,[1,2,11,14,17,20,24,27,28,31,34]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,11,[1,2,5,8]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01262

namespace NOTTKernel.R01262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01262
