import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004595797728,[],[[500615281242200000,0,4,5],[389069135215500000,0,5,6],[5348508158980000,7,6,7],[28415250976250000000,25,7,20,173],[5744747160000000,1,0],[5744747160000000,1,1],[5744747160000000,1,2],[5744747160000000,1,3],[5744747160000000,1,4],[5744747160000000,1,5],[5744747160000000,1,6],[5744747160000000,1,7]]⟩
def wire : List Int := ((([8,4,-7622051727034,34,0,0,0,572900817252,0,0,1,1,1,572326342536,0,1,0,574474716,2,1,1,572326342536,0,1,0,574474716,3,2,1,704689038112,0,2,2,-264725391152,1,-264725391152,5,2,1,571751867820,0,1,1,1148949432,7,3,1,704114563396] ++ [0,2,5,-397088086728,3,1723424148,9,2,1,571751867820,0,1,1,1148949432,11,3,1,704114563396,0,2,9,-397088086728,3,1723424148,13,3,1,571177393104,0,2,9,1723424148,5,1723424148,15,4,1,703540088680,0,3,13,-529450782304,11,2297898864,7,2297898864,23,4]) ++ ([1,703540088680,0,1,7,2297898864,31,5,1,702965613964,0,2,23,2872373580,15,2872373580,35,3,1,704114563396,0,1,3,5007876236570,39,4,1,703540088680,0,2,35,2297898864,7,5008450711286,43,4,1,703540088680,0,2,35,2297898864,11,5008450711286,47,5,1,702965613964] ++ [0,3,43,2872373580,39,2872373580,15,5009025186002,55,5,1,702965613964,0,2,39,2872373580,23,2872373580,63,6,1,702391139248,0,3,55,3446848296,47,3446848296,31,3446848296,95,6,1,34603153059,0,1,31,7900866117585,127,7,1,34028678343,0,2,95,4021323012,63,4678537226335])) ++ (([131,3,1,670660359769,0,1,3,102086035029,135,4,1,670085885053,0,2,131,2297898864,7,136114713372,139,4,1,670085885053,0,2,131,2297898864,11,136114713372,143,5,1,669511410337,0,3,139,2872373580,135,2872373580,15,170143391715,151,5,1,669511410337,0,2,135,2872373580] ++ [23,170143391715,159,6,1,668936935621,0,3,151,3446848296,143,3446848296,31,204172070058,163,4,1,670085885053,0,2,131,5008450711286,35,136114713372,167,5,1,669511410337,0,3,163,2872373580,135,5009025186002,39,170143391715,171,5,1,669511410337,0,3,163,2872373580,139,5009025186002,43,170143391715]) ++ ([175,6,1,668936935621,0,4,171,3446848296,167,3446848296,143,5009599660718,47,204172070058,183,6,1,668936935621,0,3,167,3446848296,151,3446848296,55,204172070058,191,7,1,668362460905,0,4,183,4021323012,175,4021323012,159,4021323012,63,238200748401,223,7,1,574474716,0,2,159,8569228578490] ++ [95,238200748401,255,8,1,0,0,3,223,4595797728,191,5346899687240,127,272229426744])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255],34,255,-7622051727034,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,572900817252,0,4431081940947,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩] [⟨1,572326342536,0,4430507466231,[(0, 574474716)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,572326342536,0,4696381806815,[(0, 574474716)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩] [⟨3,704689038112,0,4961107197967,[(2, -264725391152),(1, -264725391152)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,571751867820,0,4429358516799,[(1, 1148949432)],[5,7,13,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,704114563396,0,4959383773819,[(5, -397088086728),(3, 1723424148)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,571751867820,0,4429358516799,[(1, 1148949432)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,704114563396,0,4959383773819,[(9, -397088086728),(3, 1723424148)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,571177393104,0,4427635092651,[(9, 1723424148),(5, 1723424148)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,703540088680,0,4957085874955,[(13, -529450782304),(11, 2297898864),(7, 2297898864)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,703540088680,0,4957085874955,[(7, 2297898864)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,702965613964,0,4954213501375,[(23, 2872373580),(15, 2872373580)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,704114563396,0,4959383773819,[(3, 5007876236570)],[35,39,43,47,55,63,127,163,167,171,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,703540088680,0,4957085874955,[(35, 2297898864),(7, 5008450711286)],[39,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,703540088680,0,4957085874955,[(35, 2297898864),(11, 5008450711286)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,702965613964,0,4954213501375,[(43, 2872373580),(39, 2872373580),(15, 5009025186002)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,702965613964,0,4954213501375,[(39, 2872373580),(23, 2872373580)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,702391139248,0,4950766653079,[(55, 3446848296),(47, 3446848296),(31, 3446848296)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,34603153059,0,242796546129,[(31, 7900866117585)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,34028678343,0,272229426744,[(95, 4021323012),(63, 4678537226335)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,670660359769,0,5359538130992,[(3, 102086035029)],[131,135,139,143,151,159,163,167,171,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,670085885053,0,5357240232128,[(131, 2297898864),(7, 136114713372)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,670085885053,0,5357240232128,[(131, 2297898864),(11, 136114713372)],[139,143,159,171,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,669511410337,0,5354367858548,[(139, 2872373580),(135, 2872373580),(15, 170143391715)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,669511410337,0,5354367858548,[(135, 2872373580),(23, 170143391715)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,668936935621,0,5350921010252,[(151, 3446848296),(143, 3446848296),(31, 204172070058)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,670085885053,0,5357240232128,[(131, 5008450711286),(35, 136114713372)],[163,167,171,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,669511410337,0,5354367858548,[(163, 2872373580),(135, 5009025186002),(39, 170143391715)],[167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,669511410337,0,5354367858548,[(163, 2872373580),(139, 5009025186002),(43, 170143391715)],[171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,668936935621,0,5350921010252,[(171, 3446848296),(167, 3446848296),(143, 5009599660718),(47, 204172070058)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,668936935621,0,5350921010252,[(167, 3446848296),(151, 3446848296),(55, 204172070058)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,668362460905,0,5346899687240,[(183, 4021323012),(175, 4021323012),(159, 4021323012),(63, 238200748401)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,574474716,0,4595797728,[(159, 8569228578490),(95, 238200748401)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(223, 4595797728),(191, 5346899687240),(127, 272229426744)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,131,135,139,143,151,159,163,167,171,175,183,191,223]⟩
def initial : Sparse.Cells := [(33, 264, 165985889160887),(32, 48, 31175890414501),(31, 168, -770688125241058),(30, 30, -137339902442668),(29, 64, -176350785039234),(28, 14, -38583170616229),(27, 14, -38583170616229),(26, 4, -11035755181366),(25, 37, -287812343907773),(24, 8, -62196357195917),(23, 18, -140348538930488),(22, 5, -38941668107296),(21, 5, -38941668107296),(20, 2, -15568233216882),(19, 48, -6068634243532),(18, 11, -693431314267),(17, 37, -178525314856792),(16, 8, -38269581853498),(15, 18, -52780307782544),(14, 5, -14513079710472),(13, 5, -14513079710472),(12, 2, -5756652813800),(11, 11, -87602958607702),(10, 3, -23779481131666),(9, 8, -63855073585416),(8, 2, -15237209757476),(7, 3, -23786374828258),(6, 1, -7620328302886),(5, 3, -23786374828258),(4, 1, -7620328302886),(3, 2, -15772405286940),(2, 1, -7621477252318),(1, 1, -7621477252318),(0, 1, -7622051727034)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[]⟩]
def batchB001 : List Choice := [⟨2,66,[]⟩]
def batchB002 : List Choice := [⟨3,52,[]⟩,⟨5,41,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,31,[]⟩,⟨11,16,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩]
def batchB009 : List Choice := [⟨23,6,[]⟩,⟨31,2,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,16,[]⟩,⟨135,8,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB009)))
end NOTTKernel.R00932

namespace NOTTKernel.R00932
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00932
