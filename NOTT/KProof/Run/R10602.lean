import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024452987775,[],[[30040763687060000,7,4,5],[34979618156470000,7,5,6],[17520375312950000000,1,7],[1748980907823000000000,5,6,7],[30566234720000000,1,0],[30566234720000000,1,1],[30566234720000000,1,2],[30566234720000000,1,3],[30566234720000000,1,4],[30566234720000000,1,5],[30566234720000000,1,6]]⟩
def wire : List Int := ([8,7,-14347601794498,15,0,0,0,1773433895597,0,0,1,1,0,1770377272125,0,1,0,3056623472,2,1,0,1770377272125,0,1,0,3056623472,3,2,1,1767320648653,0,2,2,6113246944,1,6113246944,5,2,1,1767320648653,0,1,1,6113246944,7,3,1,1764264025181] ++ ([0,2,5,9169870416,3,9169870416,15,4,1,5126269900254,0,1,7,-13448023500292,31,5,1,1372473726635,0,1,15,18768980868095,47,5,1,3759909420562,0,1,15,6831802398460,63,6,1,6113246943,0,2,47,22522777041714,31,8198162878152,79,5,1,5123213276783,0,1,15,15283117355] ++ [95,6,1,1369417103164,0,2,79,22522777041714,31,18339740826,111,6,1,3756852797091,0,2,79,8198162878152,47,18339740826,127,7,1,3056623472,0,3,111,26276573215333,95,9564523357844,63,21396364297,255,8,1,0,0,1,127,24452987776]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,255],15,255,-14347601794498,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1773433895597,0,13583309338860,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,1770377272125,0,13580252715388,[(0, 3056623472)],[1,3,5,7,15,31,47,63,79,95,111,127,255]⟩] [⟨2,1770377272125,0,13580252715388,[(0, 3056623472)],[2,3,7,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,1767320648653,0,13574139468444,[(2, 6113246944),(1, 6113246944)],[3,7,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1767320648653,0,13574139468444,[(1, 6113246944)],[5,7,15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1764264025181,0,13564969598028,[(5, 9169870416),(3, 9169870416)],[7,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5126269900254,0,27012993098320,[(7, -13448023500292)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1372473726635,0,8244012230225,[(15, 18768980868095)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3759909420562,0,22568626393787,[(15, 6831802398460)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6113246943,0,45849352073,[(47, 22522777041714),(31, 8198162878152)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5123213276783,0,32111753387334,[(15, 15283117355)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1369417103164,0,9588976345620,[(79, 22522777041714),(31, 18339740826)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3756852797091,0,26301026203109,[(79, 8198162878152),(47, 18339740826)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3056623472,0,24452987776,[(111, 26276573215333),(95, 9564523357844),(63, 21396364297)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,0,0,0,[(127, 24452987776)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(14, 18, 53756047701180),(13, 18, 53315893921212),(12, 6, -121472948919369),(11, 6, -42687571019778),(10, 3, -83286007309809),(9, 6, 2301456235515),(8, 3, -62836449466494),(7, 3, -27024914057589),(6, 3, -83331856661874),(5, 3, -42987786160998),(4, 1, -14338431924082),(3, 2, -28676863848164),(2, 1, -14344545171026),(1, 1, -14344545171026),(0, 1, -14347601794498)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10602

namespace NOTTKernel.R10602
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10602
