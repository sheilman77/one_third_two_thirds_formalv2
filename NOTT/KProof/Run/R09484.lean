import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028976852781,[],[[25000000000000000,7,6,7],[2500000000000000000000,5,7,8],[2500000000000000,28,5,7,5],[25000000000000000000,32,8,100,953,9530,5],[32196503090000000,1,0],[32196503090000000,1,1],[32196503090000000,1,2],[32196503090000000,1,3],[32196503090000000,1,4],[32196503090000000,1,5],[32196503090000000,1,6],[32196503090000000,1,7],[32196503090000000,1,8]]⟩
def wire : List Int := (([9,7,-19764917793717,20,0,0,0,2528976852781,0,0,1,1,0,2525757202472,0,1,0,3219650309,2,1,0,2525757202472,0,1,0,3219650309,3,2,1,2522537552163,0,2,2,6439300618,1,6439300618,5,2,1,2522537552163,0,1,1,6439300618,7,3,1,2519317901854] ++ [0,2,5,9658950927,3,9658950927,11,3,1,2519317901854,0,1,3,9658950927,15,4,1,2516098251545,0,2,11,12878601236,7,12878601236,21,3,1,2519317901854,0,1,5,9658950927,23,4,1,2516098251545,0,2,21,12878601236,7,12878601236,31,5,1,5634253601236,0,2]) ++ ([23,-15590776748455,15,-15590776748455,47,5,1,12878601236,0,1,15,12516098251545,63,6,1,3131033950927,0,2,47,-18708932098146,31,15019317901854,95,6,1,2509658950927,0,1,31,18747567901854,127,7,1,6439300618,0,2,95,17522537552163,63,21872162552163,159,6,1,5631033950927,0,1,31,19317901854] ++ [191,7,1,3127814300618,0,2,159,17522537552163,63,22537552163,223,7,1,2506439300618,0,2,159,21872162552163,95,22537552163,255,8,1,3219650309,0,3,223,20025757202472,191,24996757202472,127,25757202472,511,9,1,0,0,1,255,28976852781]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,511],20,511,-19764917793717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2528976852781,0,15766259263905,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,511]⟩] [⟨1,2525757202472,0,15763039613596,[(0, 3219650309)],[1,3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2525757202472,0,15763039613596,[(0, 3219650309)],[2,3,7,11,15,23,31,47,63,95,127,159,191,223,255,511]⟩] [⟨3,2522537552163,0,15756600312978,[(2, 6439300618),(1, 6439300618)],[3,7,11,15,23,31,47,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2522537552163,0,15756600312978,[(1, 6439300618)],[5,7,15,21,23,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2519317901854,0,15746941362051,[(5, 9658950927),(3, 9658950927)],[7,15,23,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2519317901854,0,15746941362051,[(3, 9658950927)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2516098251545,0,15734062760815,[(11, 12878601236),(7, 12878601236)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2519317901854,0,20746941362051,[(5, 9658950927)],[21,23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2516098251545,0,20734062760815,[(21, 12878601236),(7, 12878601236)],[23,31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5634253601236,0,36324839509270,[(23, -15590776748455),(15, -15590776748455)],[31,63,95,127,159,191,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,12878601236,0,3217964509270,[(15, 12516098251545)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3131033950927,0,21926896607416,[(47, -18708932098146),(31, 15019317901854)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2509658950927,0,17577271607416,[(31, 18747567901854)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6439300618,0,54734055253,[(95, 17522537552163),(63, 21872162552163)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5631033950927,0,41926896607416,[(31, 19317901854)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,3127814300618,0,25025734055253,[(159, 17522537552163),(63, 22537552163)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2506439300618,0,20054734055253,[(159, 21872162552163),(95, 22537552163)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,3219650309,0,28976852781,[(223, 20025757202472),(191, 24996757202472),(127, 25757202472)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 28976852781)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(19, 64, 198246979092032),(18, 64, 196392460514048),(17, 18, -269868691531170),(16, 23, -472084654456495),(15, 9, -317737621235052),(14, 23, 2364345543505),(13, 9, -149183371235052),(12, 14, -312365396921192),(11, 5, -36083115195410),(10, 9, -317911482351738),(9, 4, -78930885162508),(8, 1, -19745599891863),(7, 5, -98663606453135),(6, 2, -39491199783726),(5, 3, -59236799675589),(4, 1, -19755258842790),(3, 2, -39510517685580),(2, 1, -19761698143408),(1, 1, -19761698143408),(0, 1, -19764917793717)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,5,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09484

namespace NOTTKernel.R09484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09484
