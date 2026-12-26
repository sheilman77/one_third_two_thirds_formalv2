import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,23,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004861221004,[],[[348185727911700000,0,5,6],[415444208268600000,0,6,7],[11818503190990000,7,4,5],[7261204785380000000,1,8],[456269976228000000000,5,5,8],[5401356670000000,1,0],[5401356670000000,1,1],[5401356670000000,1,2],[5401356670000000,1,3],[5401356670000000,1,4],[5401356670000000,1,5],[5401356670000000,1,6],[5401356670000000,1,7]]⟩
def wire : List Int := (([9,2,-9702429390954,30,0,0,0,730441563873,0,0,1,1,0,729901428206,0,1,0,540135667,2,1,1,1479920301247,0,1,0,-749478737374,3,2,1,1479380165580,0,2,2,1080271334,1,-1498957474748,5,2,1,729361292539,0,1,1,1080271334,7,3,1,1478840029913] ++ ([0,2,5,-2248436212122,3,1620407001,9,2,1,729361292539,0,1,1,1080271334,11,3,1,1478840029913,0,2,9,-2248436212122,3,1620407001,13,3,1,728821156872,0,2,9,1620407001,5,1620407001,15,4,1,1478299894246,0,3,13,-2997914949496,11,2160542668,7,2160542668,23,4] ++ [1,2700678335,0,1,7,5904557406312,31,5,1,2160542668,0,2,23,2700678335,15,7380696757890,34,2,1,1748690532223,0,1,2,-537540461952,35,3,1,1748150396556,0,2,34,1620407001,3,-806310692928,39,4,1,1747610260889,0,2,35,2160542668,7,-1075080923904,43,4,1,1747610260889])) ++ (([0,2,35,2160542668,11,-1075080923904,47,5,1,1747070125222,0,3,43,2700678335,39,2700678335,15,-1343851154880,55,5,1,271470909311,0,2,39,7380696757890,23,-1343851154880,63,6,1,270930773644,0,3,55,3240814002,47,8856836109468,31,-1612621385856,79,5,1,1477759758579,0,1,15,3484557957452] ++ [95,6,1,1620407001,0,2,79,8856836109468,31,3485098093119,111,6,1,1746529989555,0,2,79,-1612621385856,47,3240814002,127,7,1,270390637977,0,3,111,10332975461046,95,-1881391616832,63,3780949669,151,5,1,2160542668,0,1,23,4157142761021,159,6,1,1620407001,0,2,151,3240814002]) ++ ([31,4157682896688,183,6,1,270930773644,0,2,151,-1612621385856,55,4157682896688,191,7,1,270390637977,0,3,183,3780949669,159,-1881391616832,63,4158223032355,223,7,1,1080271334,0,2,159,3485638228786,95,3780949669,255,8,1,269850502310,0,3,223,-2150161847808,191,4321085336,127,4321085336,511,9] ++ [1,0,0,1,255,2428654520790])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,511],30,511,-9702429390954,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,730441563873,0,4484577449465,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend [⟨1,729901428206,0,4484037313798,[(0, 540135667)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩] [⟨2,1479920301247,0,6734093932921,[(0, -749478737374)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,1479380165580,0,6733013661587,[(2, 1080271334),(1, -1498957474748)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,729361292539,0,4482957042464,[(1, 1080271334)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1478840029913,0,6731393254586,[(5, -2248436212122),(3, 1620407001)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,729361292539,0,5208537385334,[(1, 1080271334)],[9,11,13,15,31,43,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1478840029913,0,8206992470497,[(9, -2248436212122),(3, 1620407001)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,728821156872,0,5206916978333,[(9, 1620407001),(5, 1620407001)],[13,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1478299894246,0,8204831927829,[(13, -2997914949496),(11, 2160542668),(7, 2160542668)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2700678335,0,826835848274,[(7, 5904557406312)],[23,31,55,63,95,127,151,159,183,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2160542668,0,824135169939,[(23, 2700678335),(15, 7380696757890)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,1748690532223,0,9824475077356,[(2, -537540461952)],[34,35,39,43,47,55,63,111,127,183,191,255,511]⟩] [⟨13,1748150396556,0,9822854670355,[(34, 1620407001),(3, -806310692928)],[35,39,43,47,55,63,111,127,183,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1747610260889,0,9820694127687,[(35, 2160542668),(7, -1075080923904)],[39,47,55,63,111,127,183,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1747610260889,0,11296293343598,[(35, 2160542668),(11, -1075080923904)],[43,47,63,111,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,1747070125222,0,11293592665263,[(43, 2700678335),(39, 2700678335),(15, -1343851154880)],[47,63,111,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,271470909311,0,2439997369797,[(39, 7380696757890),(23, -1343851154880)],[55,63,127,183,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,270930773644,0,2436756555795,[(55, 3240814002),(47, 8856836109468),(31, -1612621385856)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1477759758579,0,9139109732119,[(15, 3484557957452)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1620407001,0,282273622651,[(79, 8856836109468),(31, 3485098093119)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1746529989555,0,12765951067172,[(79, -1612621385856),(47, 3240814002)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,270390637977,0,2432975606126,[(111, 10332975461046),(95, -1881391616832),(63, 3780949669)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨23,2160542668,0,554824803296,[(23, 4157142761021)],[151,159,183,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1620407001,0,551583989294,[(151, 3240814002),(31, 4157682896688)],[159,191,223,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,270930773644,0,2436756555795,[(151, -1612621385856),(55, 4157682896688)],[183,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,270390637977,0,2432975606126,[(183, 3780949669),(159, -1881391616832),(63, 4158223032355)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1080271334,0,278492672982,[(159, 3485638228786),(95, 3780949669)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,269850502310,0,2428654520790,[(223, -2150161847808),(191, 4321085336),(127, 4321085336)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨29,0,0,0,[(255, 2428654520790)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255]⟩
def initial : Sparse.Cells := [(29, 186, 95362489606178),(28, 186, -356367251260762),(27, 33, 36879194135497),(26, 66, -66683660409672),(25, 12, -17531240490919),(24, 14, -7075276548662),(23, 3, -3412578467103),(22, 87, -256268570065331),(21, 28, -322968424254344),(20, 19, -4916302562556),(19, 8, -64700138075476),(18, 40, -182111953424671),(17, 9, -46699943936440),(16, 20, -245432131372060),(15, 6, -71068564268974),(14, 6, -71068564268974),(13, 3, -34252124156164),(12, 1, -10989448590280),(11, 11, -49406932387133),(10, 3, -15884006750166),(9, 8, -92576601735092),(8, 2, -19398377153904),(7, 3, -33597678969102),(6, 1, -9700808983953),(5, 3, -33597678969102),(4, 1, -9700808983953),(3, 2, -21651674587029),(2, 1, -10451908128328),(1, 1, -9701889255287),(0, 1, -9702429390954)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def batchB002 : List Choice := [⟨5,84,[]⟩]
def batchB003 : List Choice := [⟨7,57,[]⟩,⟨9,25,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,18,[]⟩,⟨15,12,[]⟩]
def batchB008 : List Choice := [⟨23,61,[]⟩,⟨31,18,[]⟩,⟨34,7,[]⟩,⟨35,6,[]⟩]
def batchB012 : List Choice := [⟨39,7,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨151,4,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB008 batchB012)))⟩
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB008 passB012)))
end NOTTKernel.R03769

namespace NOTTKernel.R03769
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,23,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03769
