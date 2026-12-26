import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030258431757,[],[[22534576490800000,7,4,5],[137327117546000000,2,6,7],[25000000000000000000,32,8,200,1849,9245,3],[33620479730000000,1,0],[33620479730000000,1,1],[33620479730000000,1,2],[33620479730000000,1,3],[33620479730000000,1,4],[33620479730000000,1,5],[33620479730000000,1,6],[33620479730000000,1,7],[33620479730000000,1,8]]⟩
def wire : List Int := (([9,7,-43841214846675,17,0,0,0,5030258431756,0,0,1,1,0,5026896383783,0,1,0,3362047973,2,1,0,5026896383783,0,1,0,3362047973,3,2,1,5023534335810,0,2,2,6724095946,1,6724095946,5,2,1,5023534335810,0,1,1,6724095946,7,3,1,5020172287837] ++ [0,2,5,10086143919,3,10086143919,15,4,1,5576907138543,0,1,7,-2226939402824,31,5,1,2759990542812,0,1,15,14084582978655,47,5,1,7827002739650,0,1,15,-11250478005535,63,6,1,5010086143919,0,2,47,16901499574386,31,-13500573606642,95,6,1,10086143919,0,1,31,16499426393358]) ++ ([127,7,1,2260181745026,0,2,95,-15750669207749,63,19249330792251,175,6,1,10570183042597,0,1,47,-16459081817682,191,7,1,7753266446866,0,2,175,19718416170117,63,-19202262120629,255,8,1,5003362047973,0,2,191,21999235191144,127,-21945442423576,447,8,1,2749904398893,0,1,191,40026896383784,511,9] ++ [1,0,0,2,447,24749139590037,255,45030258431757]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,447,511],17,511,-43841214846675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5030258431756,0,35711389057459,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5026896383783,0,35708027009486,[(0, 3362047973)],[1,3,5,7,15,31,47,63,95,127,175,191,255,447,511]⟩] [⟨2,5026896383783,0,35708027009486,[(0, 3362047973)],[2,3,7,15,31,47,63,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5023534335810,0,35701302913540,[(2, 6724095946),(1, 6724095946)],[3,7,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5023534335810,0,35701302913540,[(1, 6724095946)],[5,7,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5020172287837,0,35691216769621,[(5, 10086143919),(3, 10086143919)],[7,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5576907138543,0,37918156172445,[(7, -2226939402824)],[15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2759990542812,0,23833573193790,[(15, 14084582978655)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,7827002739650,0,59235646374818,[(15, -11250478005535)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5010086143919,0,42334146800432,[(47, 16901499574386),(31, -13500573606642)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,10086143919,0,7334146800432,[(31, 16499426393358)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2260181745026,0,23084816008181,[(95, -15750669207749),(63, 19249330792251)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,10570183042597,0,84494452143938,[(47, -16459081817682)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,7753266446866,0,64776035973821,[(175, 19718416170117),(63, -19202262120629)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5003362047973,0,45030258431757,[(191, 21999235191144),(127, -21945442423576)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,2749904398893,0,24749139590037,[(191, 40026896383784)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 24749139590037),(255, 45030258431757)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(16, 27, 88454873827206),(15, 9, -174671681061375),(14, 18, -770160353193378),(13, 9, -534913748515431),(12, 3, -221272625354634),(11, 9, -235730739586059),(10, 3, -46391917768944),(9, 6, -257582798947374),(8, 3, -171895379901588),(7, 3, -95890196949018),(6, 3, -138143945884983),(5, 3, -131463127676511),(4, 1, -43831128702756),(3, 2, -87662257405512),(2, 1, -43837852798702),(1, 1, -43837852798702),(0, 1, -43841214846675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10644

namespace NOTTKernel.R10644
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10644
