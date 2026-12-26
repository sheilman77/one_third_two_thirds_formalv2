import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,43],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011226847976,[],[[144750063063700000,0,4,5],[38854687529080000,7,2,3],[39078093177400000,4,4,5],[1957095575697000000000,5,3,5],[23207579444100000000,1,6],[16038354250000000,1,0],[16038354250000000,1,1],[16038354250000000,1,2],[16038354250000000,1,3],[16038354250000000,1,4],[16038354250000000,1,5]]⟩
def wire : List Int := (([7,6,-18484916607318,18,0,0,0,2330380956957,0,0,1,1,0,5251605955765,0,1,0,-2921224998808,2,1,1,2328777121532,0,1,0,1603835425,3,2,1,5250002120340,0,2,2,-5842449997616,1,3207670850,5,2,1,398800108897,0,1,1,9705611693736,7,3,1,425645125306] ++ [0,2,5,-80535049227,3,14473070985102,9,2,1,5221279721854,0,1,1,60652467822,11,3,1,5248124738263,0,2,9,-80535049227,3,5632146231,13,3,1,368473874986,0,2,9,14558417540604,5,90978701733,15,4,1,423767743229,0,3,13,-221175472972,11,19297427980136,7,7509528308,23,4]) ++ ([1,4811506274,0,1,7,1683334476128,31,5,1,2934124197,0,2,23,9386910385,15,2104168095160,43,4,1,7565948558476,0,1,11,-7823794650215,47,5,1,2741591563442,0,2,43,24121784975170,15,-10141618470428,63,6,1,2320757944410,0,2,47,2525001714192,31,-13906942921278,107,5,1,5245190614066] ++ [0,1,43,11603789722050,111,6,1,420833619032,0,2,107,28946141970204,47,13924547666460,127,7,1,0,0,2,111,2945835333224,63,16245305610870]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,107,111,127],18,127,-18484916607318,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2330380956957,0,10734935721806,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,107,111,127]⟩] [⟨1,5251605955765,0,13656160720614,[(0, -2921224998808)],[1,3,5,7,9,11,13,15,23,31,43,47,63,107,111,127]⟩]) (HAppend.hAppend [⟨2,2328777121532,0,12661705063591,[(0, 1603835425)],[2,3,7,11,15,23,31,43,47,63,107,111,127]⟩] [⟨3,5250002120340,0,18504155061207,[(2, -5842449997616),(1, 3207670850)],[3,7,11,15,23,31,43,47,63,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,398800108897,0,3950549026878,[(1, 9705611693736)],[5,7,13,15,23,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,425645125306,0,4031084076105,[(5, -80535049227),(3, 14473070985102)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5221279721854,0,18779772852384,[(1, 60652467822)],[9,11,13,15,31,43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5248124738263,0,23739958764888,[(9, -80535049227),(3, 5632146231)],[11,15,31,43,47,63,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,368473874986,0,4221355311780,[(9, 14558417540604),(5, 90978701733)],[13,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,423767743229,0,4442530784752,[(13, -221175472972),(11, 19297427980136),(7, 7509528308)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4811506274,0,2347749599977,[(7, 1683334476128)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2934124197,0,2338362689592,[(23, 9386910385),(15, 2104168095160)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,7565948558476,0,40992167974854,[(11, -7823794650215)],[43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2741591563442,0,16870382999684,[(43, 24121784975170),(15, -10141618470428)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2320757944410,0,16245305610870,[(47, 2525001714192),(31, -13906942921278)],[63,127]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨15,5245190614066,0,31891977303428,[(43, 11603789722050)],[107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,420833619032,0,2945835333224,[(107, 28946141970204),(47, 13924547666460)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 2945835333224),(63, 16245305610870)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,43,47,63,107,111]⟩
def initial : Sparse.Cells := [(17, 36, 82331353556385),(16, 14, 28191307943889),(15, 3, -55803471384349),(14, 22, -344498372491780),(13, 11, -156013670913434),(12, 3, -90614840550499),(11, 11, -63283348300400),(10, 3, -23513616267814),(9, 8, -56631237525021),(8, 2, -18396622808357),(7, 3, -67143456599854),(6, 1, -21345489138304),(5, 3, -28563619696198),(4, 1, -11700529912390),(3, 2, -45728696704785),(2, 1, -18483312771893),(1, 1, -21406141606126),(0, 1, -18484916607318)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,32,[]⟩,⟨3,18,[]⟩]
def batchB002 : List Choice := [⟨5,83,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB003))
end NOTTKernel.R06296

namespace NOTTKernel.R06296
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,43],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06296
