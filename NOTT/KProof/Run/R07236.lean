import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004865463248,[],[[688029523364000000,0,3,4],[219242164353700000,0,5,6],[46364156141150000000,25,7,20,173],[6081829060000000,1,0],[6081829060000000,1,1],[6081829060000000,1,2],[6081829060000000,1,3],[6081829060000000,1,4],[6081829060000000,1,5],[6081829060000000,1,6],[6081829060000000,1,7]]⟩
def wire : List Int := (([8,1,-11077076258972,17,0,0,0,932148586071,0,0,1,1,1,931540403165,0,1,0,608182906,2,1,1,931540403165,0,1,0,608182906,3,2,1,930932220259,0,2,2,1216365812,1,1216365812,5,2,1,930932220259,0,1,1,1216365812,7,3,1,930324037353] ++ [0,2,5,1824548718,3,1824548718,11,3,1,930324037353,0,1,3,1824548718,15,4,1,929715854447,0,2,11,2432731624,7,2432731624,21,3,1,930324037353,0,1,5,6882119782358,23,4,1,929715854447,0,2,21,2432731624,7,6882727965264,31,5,1,929107671541,0,2]) ++ ([23,3040914530,15,3040914530,47,5,1,929107671541,0,1,15,3040914530,63,6,1,928499488635,0,2,47,3649097436,31,3649097436,87,5,1,929107671541,0,1,23,2195462558067,95,6,1,928499488635,0,2,87,3649097436,31,2196070740973,127,7,1,927891305729,0,2,95,4257280342] ++ [63,4257280342,255,8,1,0,0,1,127,7423130445832]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,255],17,255,-11077076258972,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,932148586071,0,7440159567200,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,255]⟩] (HAppend.hAppend [⟨1,931540403165,0,7439551384294,[(0, 608182906)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,255]⟩] [⟨2,931540403165,0,7439551384294,[(0, 608182906)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,930932220259,0,7438335018482,[(2, 1216365812),(1, 1216365812)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,930932220259,0,7438335018482,[(1, 1216365812)],[5,7,15,21,23,31,47,63,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,930324037353,0,7436510469764,[(5, 1824548718),(3, 1824548718)],[7,15,23,31,47,63,87,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,930324037353,0,7436510469764,[(3, 1824548718)],[11,15,31,47,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,929715854447,0,7434077738140,[(11, 2432731624),(7, 2432731624)],[15,31,47,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,930324037353,0,7436510469764,[(5, 6882119782358)],[21,23,31,63,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,929715854447,0,7434077738140,[(21, 2432731624),(7, 6882727965264)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,929107671541,0,7431036823610,[(23, 3040914530),(15, 3040914530)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,929107671541,0,7431036823610,[(15, 3040914530)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,928499488635,0,7427387726174,[(47, 3649097436),(31, 3649097436)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,929107671541,0,7431036823610,[(23, 2195462558067)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,928499488635,0,7427387726174,[(87, 3649097436),(31, 2196070740973)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,927891305729,0,7423130445832,[(95, 4257280342),(63, 4257280342)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 7423130445832)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(16, 27, 12868273491817),(15, 27, -187556248545647),(14, 13, -60292114198197),(13, 4, -7980946552820),(12, 14, -127379080916684),(11, 5, -55339767576910),(10, 9, -72090400703878),(9, 4, -16762796785088),(8, 1, -4193131927896),(7, 5, -55354972149560),(6, 2, -22146854323072),(5, 3, -33220281484608),(4, 1, -11075251710254),(3, 2, -22150503420508),(2, 1, -11076468076066),(1, 1, -11076468076066),(0, 1, -11077076258972)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,30,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,14,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07236

namespace NOTTKernel.R07236
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07236
