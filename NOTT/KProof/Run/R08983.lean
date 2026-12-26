import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨15120000000000,151209011283629040,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,16,16],[[4791950944812360000000,0,3,4],[4951970967337632000000,0,4,5],[1690301589287976000000,15],[30528596103012000000000,1,7],[11264104555200000000,1,0],[11264104555200000000,1,1],[11264104555200000000,1,2],[11264104555200000000,1,3],[11264104555200000000,1,4],[11264104555200000000,1,5],[11264104555200000000,1,6],[1,33,5,0,50709047678639280000000000],[1,34,5,1,50709047678639280000000000],[1,33,7,0,50709047678639280000000000],[1,34,7,1,16903015892879760000000000],[1,33,15,0,50709047678639280000000000],[1,34,15,1,10141809535727856000000000],[1,33,21,0,50709047678639280000000000],[1,34,21,1,50709047678639280000000000],[1,33,23,0,101418095357278560000000000],[1,34,23,1,25354523839319640000000000],[1,33,31,0,152127143035917840000000000],[1,34,31,1,16903015892879760000000000],[1,33,47,0,50709047678639280000000000],[1,34,47,1,7244149668377040000000000],[1,33,63,0,202836190714557120000000000],[1,34,63,1,12677261919659820000000000],[1,33,127,0,202836190714557120000000000],[1,34,127,1,12677261919659820000000000],[1,33,255,0,202836190714557120000000000],[1,34,255,1,12677261919659820000000000]]⟩
def wire : List Int := ([8,7,-2927689628760,16,0,0,0,202430190707,0,0,1,1,0,202355692661,0,1,0,74498046,2,1,0,202355692661,0,1,0,74498046,3,2,1,202281194615,0,2,2,148996092,1,148996092,5,2,1,202281194615,-3353772994619,1,1,148996092,7,3,1,202206696569] ++ ([-1117924331540,2,5,223494138,3,223494138,11,3,1,202206696569,0,1,3,223494138,15,4,1,202132198523,-670754598924,2,11,297992184,7,297992184,21,3,1,202206696569,-3353772994619,1,5,3169503219543,23,4,1,202132198523,-1676886497310,2,21,297992184,7,3169577717589,31,5,1,202057700477,-1117924331540,2] ++ [23,372490230,15,372490230,43,4,1,202132198523,0,1,11,3275411065820,47,5,1,202057700477,-479110427803,2,43,372490230,15,3275485563866,63,6,1,201983202431,-838443248655,2,47,446988276,31,446988276,127,7,1,201908704385,-838443248655,1,63,521486322,255,8,1,0,-838443248655,1,127,1615269635080]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,255],16,255,-2927689628760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,202430190707,0,1617355580368,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,255]⟩] (HAppend.hAppend [⟨1,202355692661,0,1617281082322,[(0, 74498046)],[1,3,5,7,11,15,21,23,31,43,47,63,127,255]⟩] [⟨2,202355692661,0,1617281082322,[(0, 74498046)],[2,3,7,11,15,23,31,43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,202281194615,0,1617132086230,[(2, 148996092),(1, 148996092)],[3,7,11,15,23,31,43,47,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,202281194615,-3353772994619,1617132086230,[(1, 148996092)],[5,7,15,21,23,31,47,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,202206696569,-1117924331540,1616908592092,[(5, 223494138),(3, 223494138)],[7,15,23,31,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,202206696569,0,1616908592092,[(3, 223494138)],[11,15,31,43,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,202132198523,-670754598924,1616610599908,[(11, 297992184),(7, 297992184)],[15,31,47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,202206696569,-3353772994619,1616908592092,[(5, 3169503219543)],[21,23,31,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,202132198523,-1676886497310,1616610599908,[(21, 297992184),(7, 3169577717589)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,202057700477,-1117924331540,1616238109678,[(23, 372490230),(15, 372490230)],[31,63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,202132198523,0,1616610599908,[(11, 3275411065820)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,202057700477,-479110427803,1616238109678,[(43, 372490230),(15, 3275485563866)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,201983202431,-838443248655,1615791121402,[(47, 446988276),(31, 446988276)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,201908704385,-838443248655,1615269635080,[(63, 521486322)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,-838443248655,0,[(127, 1615269635080)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127]⟩
def initial : Sparse.Cells := [(15, 16, 1222473664320),(14, 16, -24621840496960),(13, 16, -24630184278112),(12, 7, -913986585659),(11, 2, 696336850672),(10, 9, -23723349504870),(9, 4, -5738205680820),(8, 1, -3111735909698),(7, 5, -17988496236120),(6, 2, -5854485280968),(5, 3, -12135500916072),(4, 1, -6281239129241),(3, 2, -5854932269244),(2, 1, -2927615130714),(1, 1, -2927615130714),(0, 1, -2927689628760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,26,[]⟩,⟨5,54,[]⟩,⟨7,12,[]⟩]
def batchB003 : List Choice := [⟨11,10,[]⟩,⟨15,6,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08983

namespace NOTTKernel.R08983
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08983
