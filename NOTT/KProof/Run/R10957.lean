import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861578528823083,[],[[294638762950745718567467000000000,5,2,4],[4600365031095664051278080000,8,6,7],[378720709542400000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-18228546014828,24,0,0,1,3887207095424,0,0,1,1,1,6300292904575,0,1,0,-2413085809151,3,2,1,6287792904575,0,1,1,25000000000,5,2,1,1436621286273,0,1,1,9727343236604,7,3,1,1424121286273,0,2,5,37500000000,3,14591014854906,11,3,1,6275292904575] ++ [0,1,3,37500000000,15,4,1,1411621286273,0,2,11,19454686473208,7,50000000000,31,5,1,3824707095424,0,1,15,-12065429045755,47,5,1,1399121286273,0,1,15,62500000000,63,6,1,3812207095424,0,2,47,-14478514854906,31,75000000000,95,6,1,25000000000,0,1,31,22798242572544]) ++ ([127,7,1,12500000000,0,2,95,87500000000,63,26597949667968,128,1,1,3874707095424,0,1,0,12500000000,129,2,1,6287792904575,0,2,128,-4826171618302,1,25000000000,131,3,1,6275292904575,0,2,129,37500000000,3,37500000000,133,3,1,1424121286273,0,2,129,14591014854906,5,37500000000] ++ ([135,4,1,1411621286273,0,3,133,50000000000,131,19454686473208,7,50000000000,139,4,1,6262792904575,0,2,131,50000000000,11,50000000000,143,5,1,1399121286273,0,3,139,24318358091510,135,62500000000,15,62500000000,159,6,1,3812207095424,0,2,143,-14478514854906,31,75000000000,175,6,1,1386621286273] ++ [0,2,143,75000000000,47,75000000000,191,7,1,3799707095424,0,3,175,-16891600664057,159,87500000000,63,87500000000,223,7,1,12500000000,0,2,159,26597949667968,95,87500000000,255,8,1,0,0,3,223,100000000000,191,30397656763392,127,100000000000])))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223,255],24,255,-18228546014828,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3887207095424,0,18322070954242,[],[0,1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223,255]⟩] [⟨1,6300292904575,0,20735156763393,[(0, -2413085809151)],[1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,6287792904575,0,25561328381695,[(1, 25000000000)],[3,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,1436621286273,0,11007813526789,[(1, 9727343236604)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1424121286273,0,10970313526789,[(5, 37500000000),(3, 14591014854906)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,6275292904575,0,30374999999997,[(3, 37500000000)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1411621286273,0,10920313526789,[(11, 19454686473208),(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3824707095424,0,22985742572544,[(15, -12065429045755)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1399121286273,0,12219434813062,[(15, 62500000000)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,3812207095424,0,26697949667968,[(47, -14478514854906),(31, 75000000000)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(31, 22798242572544)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,12500000000,0,100000000000,[(95, 87500000000),(63, 26597949667968)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3874707095424,0,22096778049666,[(0, 12500000000)],[128,129,131,133,135,139,143,159,175,191,223,255]⟩] [⟨13,6287792904575,0,26922949667968,[(128, -4826171618302),(1, 25000000000)],[129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,6275292904575,0,31736621286270,[(129, 37500000000),(3, 37500000000)],[131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1424121286273,0,12331934813062,[(129, 14591014854906),(5, 37500000000)],[133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1411621286273,0,12281934813062,[(133, 50000000000),(131, 19454686473208),(7, 50000000000)],[135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,6262792904575,0,36537792904572,[(131, 50000000000),(11, 50000000000)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1399121286273,0,12219434813062,[(139, 24318358091510),(135, 62500000000),(15, 62500000000)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3812207095424,0,26697949667968,[(143, -14478514854906),(31, 75000000000)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1386621286273,0,13506056099335,[(143, 75000000000),(47, 75000000000)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,3799707095424,0,30397656763392,[(175, -16891600664057),(159, 87500000000),(63, 87500000000)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,12500000000,0,100000000000,[(159, 26597949667968),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 100000000000),(191, 30397656763392),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(23, 72, 699545701614267),(22, 21, 169908355429668),(21, 42, -809112992042400),(20, 18, -68702318306049),(19, 18, -323388828266904),(18, 15, -52312967398830),(17, 4, -84542113105067),(16, 8, -47804935752584),(15, 3, -25353608334672),(14, 3, -64162981281088),(13, 2, -43658849457109),(12, 1, -18216046014828),(11, 9, 59048754164535),(10, 3, 14271589673148),(9, 6, -115073033516421),(8, 3, -17739350907219),(7, 3, -54123138044484),(6, 3, -17926850907219),(5, 1, -20579131823979),(4, 2, -16902405556448),(3, 1, -10914288587375),(2, 1, -20616631823979),(1, 1, -20641631823979),(0, 1, -18228546014828)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10957

namespace NOTTKernel.R10957
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10957
