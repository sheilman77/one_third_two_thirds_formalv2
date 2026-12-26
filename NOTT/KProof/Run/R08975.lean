import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨831600000000000,8321219338375666800,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,16,2,7,16,4,18,50,66],[[249940277486749080000000,15],[4095482549960340000000000,1,7],[4088958376991796000000,7,6,7],[6524172968544000000000,1,0],[6524172968544000000000,1,1],[6524172968544000000000,1,2],[6524172968544000000000,1,3],[6524172968544000000000,1,4],[6524172968544000000000,1,5],[6524172968544000000000,1,6],[1,33,5,0,7498208324602472400000000000],[1,34,5,1,7498208324602472400000000000],[1,33,7,0,7498208324602472400000000000],[1,34,7,1,2499402774867490800000000000],[1,33,15,0,7498208324602472400000000000],[1,34,15,1,1499641664920494480000000000],[1,33,21,0,7498208324602472400000000000],[1,34,21,1,7498208324602472400000000000],[1,33,23,0,14996416649204944800000000000],[1,34,23,1,3749104162301236200000000000],[1,33,31,0,22494624973807417200000000000],[1,34,31,1,2499402774867490800000000000],[1,33,47,0,7498208324602472400000000000],[1,34,47,1,1071172617800353200000000000],[1,33,63,0,29992833298409889600000000000],[1,34,63,1,1874552081150618100000000000],[1,33,127,0,29992833298409889600000000000],[1,34,127,1,1874552081150618100000000000],[1,33,143,0,7498208324602472400000000000],[1,34,143,1,1071172617800353200000000000],[1,33,159,0,29992833298409889600000000000],[1,34,159,1,1874552081150618100000000000],[1,33,175,0,14996416649204944800000000000],[1,34,175,1,833134258289163600000000000],[1,33,191,0,74982083246024724000000000000],[1,34,191,1,1499641664920494480000000000],[1,33,255,0,104974916544434613600000000000],[1,34,255,1,1590529038552039600000000000]]⟩
def wire : List Int := (([8,7,-1373917306370,22,0,0,0,497973997202,0,0,1,1,0,497189464618,0,1,0,784532584,2,1,0,497189464618,0,1,0,784532584,3,2,1,496404932034,0,2,2,1569065168,1,1569065168,5,2,1,496404932034,-9016604526939,1,1,1569065168,7,3,1,495620399450] ++ [-3005534842313,2,5,2353597752,3,2353597752,11,3,1,617831871865,0,1,3,-364280819493,15,4,1,617047339281,-1803320905388,2,11,3138130336,7,-485707759324,21,3,1,495620399450,-9016604526939,1,5,2353597752,23,4,1,494835866866,-4508302263470,2,21,3138130336,7,3138130336,31,5,1,616262806697,-3005534842313,2]) ++ ([23,-607134699155,15,3922662920,43,4,1,617047339281,0,1,11,3138130336,47,5,1,616262806697,-1288086360992,2,43,3922662920,15,3922662920,63,6,1,615478274113,-2254151131735,2,47,4707195504,31,4707195504,127,7,1,784532584,-2254151131735,1,63,4302856190703,139,4,1,617047339281,0,1,11,3138130336] ++ ([143,5,1,616262806697,-1288086360992,2,139,3922662920,15,3922662920,159,6,1,615478274113,-2254151131735,2,143,4707195504,31,4707195504,171,5,1,616262806697,0,2,139,3922662920,43,3922662920,175,6,1,615478274113,-1001844947438,3,171,4707195504,143,4707195504,47,4707195504,191,7,1,614693741529,-1803320905388,3] ++ [175,5491728088,159,5491728088,63,5491728088,255,8,1,0,-1912613081472,2,191,4917549932232,127,6276260672])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,139,143,159,171,175,191,255],22,255,-1373917306370,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,497973997202,0,3714550273564,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,139,143,159,171,175,191,255]⟩] [⟨1,497189464618,0,3713765740980,[(0, 784532584)],[1,3,5,7,11,15,21,23,31,43,47,63,127,139,143,159,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,497189464618,0,3713765740980,[(0, 784532584)],[2,3,7,11,15,23,31,43,47,63,127,139,143,159,171,175,191,255]⟩] (HAppend.hAppend [⟨3,496404932034,0,3712196675812,[(2, 1569065168),(1, 1569065168)],[3,7,11,15,23,31,43,47,63,127,139,143,159,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,496404932034,-9016604526939,3712196675812,[(1, 1569065168)],[5,7,15,21,23,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,495620399450,-3005534842313,3709843078060,[(5, 2353597752),(3, 2353597752)],[7,15,23,31,47,63,127,143,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,617831871865,0,4320900440135,[(3, -364280819493)],[11,15,31,43,47,63,127,139,143,159,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,617047339281,-1803320905388,4317762309799,[(11, 3138130336),(7, -485707759324)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,495620399450,-9016604526939,3709843078060,[(5, 2353597752)],[21,23,31,63,127,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,494835866866,-4508302263470,3706704947724,[(21, 3138130336),(7, 3138130336)],[23,31,63,127,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,616262806697,-3005534842313,4313839646879,[(23, -607134699155),(15, 3922662920)],[31,63,127,159,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,617047339281,0,4317762309799,[(11, 3138130336)],[43,47,63,127,171,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,616262806697,-1288086360992,4313839646879,[(43, 3922662920),(15, 3922662920)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,615478274113,-2254151131735,4309132451375,[(47, 4707195504),(31, 4707195504)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,784532584,-2254151131735,6276260672,[(63, 4302856190703)],[127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,617047339281,0,4931671518744,[(11, 3138130336)],[139,143,159,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,616262806697,-1288086360992,4927748855824,[(139, 3922662920),(15, 3922662920)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,615478274113,-2254151131735,4923041660320,[(143, 4707195504),(31, 4707195504)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨18,616262806697,0,4927748855824,[(139, 3922662920),(43, 3922662920)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,615478274113,-1001844947438,4923041660320,[(171, 4707195504),(143, 4707195504),(47, 4707195504)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,614693741529,-1803320905388,4917549932232,[(175, 5491728088),(159, 5491728088),(63, 5491728088)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,-1912613081472,0,[(191, 4917549932232),(127, 6276260672)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127,139,143,159,171,175,191]⟩
def initial : Sparse.Cells := [(21, 66, 69210536587762),(20, 50, -180250475894660),(19, 18, -49799855596692),(18, 4, -6915134939420),(17, 16, -65362603351186),(16, 7, -21484725088174),(15, 2, -3465412795550),(14, 16, 3483095700062),(13, 16, -65362603351186),(12, 7, -21484725088174),(11, 2, -3465412795550),(10, 9, -43953193391077),(9, 4, -23497496976000),(8, 1, -10385814637805),(7, 5, -18046770933060),(6, 2, -3471689056222),(5, 3, -13124234859537),(4, 1, -10388168235557),(3, 2, -2743127417236),(2, 1, -1373132773786),(1, 1, -1373132773786),(0, 1, -1373917306370)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,44,[1,31]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[1]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08975

namespace NOTTKernel.R08975
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08975
