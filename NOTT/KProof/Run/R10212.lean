import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081812095328,[],[[50000000000000000,7,5,6],[25102265119160000000,1,7],[2500000000000000000000,5,6,7],[102265119160000000,1,0],[102265119160000000,1,1],[102265119160000000,1,2],[102265119160000000,1,3],[102265119160000000,1,4],[102265119160000000,1,5],[102265119160000000,1,6]]⟩
def wire : List Int := (([8,7,-21172168888704,20,0,0,0,2581812095328,0,0,1,1,0,2571585583412,0,1,0,10226511916,2,1,0,2571585583412,0,1,0,10226511916,3,2,1,2561359071496,0,2,2,20453023832,1,20453023832,5,2,1,6304109071496,0,1,1,-7465046976168,7,3,1,6293882559580] ++ [0,2,5,30679535748,3,-11197570464252,15,4,1,6283656047664,0,1,7,40906047664,23,4,1,6283656047664,0,1,7,40906047664,31,5,1,6273429535748,0,2,23,51132559580,15,51132559580,47,5,1,30679535748,0,1,15,31264882559580,63,6,1,20453023832,0,2,47,61359071496]) ++ ([31,37517859071496,69,3,1,6293882559580,0,1,5,30679535748,71,4,1,6283656047664,0,2,69,40906047664,7,40906047664,79,5,1,6273429535748,0,2,71,51132559580,15,51132559580,87,5,1,6273429535748,0,2,71,51132559580,23,51132559580,95,6,1,6263203023832,0,3,87,61359071496] ++ [79,61359071496,31,61359071496,111,6,1,20453023832,0,2,79,37517859071496,47,61359071496,127,7,1,10226511916,0,3,111,71585583412,95,43770835583412,63,71585583412,223,7,1,6252976511916,0,1,95,71585583412,255,8,1,0,0,2,223,50023812095328,127,81812095328]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,223,255],20,255,-21172168888704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2581812095328,0,20353654428976,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,223,255]⟩] [⟨1,2571585583412,0,20343427917060,[(0, 10226511916)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2571585583412,0,20343427917060,[(0, 10226511916)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] [⟨3,2561359071496,0,20322974893228,[(2, 20453023832),(1, 20453023832)],[3,7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6304109071496,0,31551224893228,[(1, -7465046976168)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6293882559580,0,31520545357480,[(5, 30679535748),(3, -11197570464252)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6283656047664,0,31479639309816,[(7, 40906047664)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6283656047664,0,37722389309816,[(7, 40906047664)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6273429535748,0,37671256750236,[(23, 51132559580),(15, 51132559580)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,30679535748,0,214756750236,[(15, 31264882559580)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,20453023832,0,153397678740,[(47, 61359071496),(31, 37517859071496)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,6293882559580,0,37763295357480,[(5, 30679535748)],[69,71,79,87,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6283656047664,0,37722389309816,[(69, 40906047664),(7, 40906047664)],[71,79,87,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6273429535748,0,37671256750236,[(71, 51132559580),(15, 51132559580)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6273429535748,0,43914006750236,[(71, 51132559580),(23, 51132559580)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6263203023832,0,43852647678740,[(87, 61359071496),(79, 61359071496),(31, 61359071496)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,20453023832,0,153397678740,[(79, 37517859071496),(47, 61359071496)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10226511916,0,81812095328,[(111, 71585583412),(95, 43770835583412),(63, 71585583412)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,6252976511916,0,50023812095328,[(95, 71585583412)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 50023812095328),(127, 81812095328)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(19, 59, 743221646876048),(18, 20, -612339531101120),(17, 39, 351894264352816),(16, 10, 48951128615320),(15, 20, -613771242769360),(14, 7, -214500898469748),(13, 7, -214500898469748),(12, 4, -121707115078176),(11, 1, -28596309817208),(10, 9, 39937540753788),(9, 3, 642936370108),(8, 6, -185996627259784),(7, 3, -93151711308632),(6, 3, -93151711308632),(5, 3, -93274429451624),(4, 1, -28626989352956),(3, 2, -42282978705912),(2, 1, -21161942376788),(1, 1, -21161942376788),(0, 1, -21172168888704)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10212

namespace NOTTKernel.R10212
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10212
