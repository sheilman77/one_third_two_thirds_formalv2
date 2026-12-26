import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019163635452,[],[[250000000000000000,2,5,6],[25000000000000000000,32,8,200,1849,9245,3],[21292928280000000,1,0],[21292928280000000,1,1],[21292928280000000,1,2],[21292928280000000,1,3],[21292928280000000,1,4],[21292928280000000,1,5],[21292928280000000,1,6],[21292928280000000,1,7],[21292928280000000,1,8]]⟩
def wire : List Int := ([9,7,-43023630731494,15,0,0,0,5019163635452,0,0,1,1,0,5017034342624,0,1,0,2129292828,2,1,0,5017034342624,0,1,0,2129292828,3,2,1,5014905049796,0,2,2,4258585656,1,4258585656,5,2,1,5014905049796,0,1,1,4258585656,7,3,1,5012775756968] ++ ([0,2,5,6387878484,3,6387878484,15,4,1,5010646464140,0,1,7,8517171312,31,5,1,5008517171312,0,1,15,10646464140,47,5,1,8517171312,0,1,15,25010646464140,63,6,1,6387878484,0,2,47,12775756968,31,30012775756968,95,6,1,10006387878484,0,1,31,-29987224243032] ++ [127,7,1,5004258585656,0,2,95,35014905049796,63,-34985094950204,223,7,1,10004258585656,0,1,95,14905049796,255,8,1,5002129292828,0,2,223,40017034342624,127,17034342624,511,9,1,0,0,1,255,45019163635452]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,511],15,511,-43023630731494,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5019163635452,0,35095818177260,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,511]⟩] (HAppend.hAppend [⟨1,5017034342624,0,35093688884432,[(0, 2129292828)],[1,3,5,7,15,31,47,63,95,127,223,255,511]⟩] [⟨2,5017034342624,0,35093688884432,[(0, 2129292828)],[2,3,7,15,31,47,63,95,127,223,255,511]⟩])) (HAppend.hAppend [⟨3,5014905049796,0,35089430298776,[(2, 4258585656),(1, 4258585656)],[3,7,15,31,47,63,95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5014905049796,0,35089430298776,[(1, 4258585656)],[5,7,15,31,47,63,95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5012775756968,0,35083042420292,[(5, 6387878484),(3, 6387878484)],[7,15,31,47,63,95,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5010646464140,0,35074525248980,[(7, 8517171312)],[15,31,47,63,95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5008517171312,0,40063878784840,[(15, 10646464140)],[31,63,95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,8517171312,0,10063878784840,[(15, 25010646464140)],[47,63,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6387878484,0,10051103027872,[(47, 12775756968),(31, 30012775756968)],[63,127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,10006387878484,0,80051103027872,[(31, -29987224243032)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5004258585656,0,45036197978076,[(95, 35014905049796),(63, -34985094950204)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,10004258585656,0,85036197978076,[(95, 14905049796)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5002129292828,0,45019163635452,[(223, 40017034342624),(127, 17034342624)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 45019163635452)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,223,255]⟩
def initial : Sparse.Cells := [(14, 12, 24866249349192),(13, 12, -515363714276232),(12, 3, -218892031596930),(11, 9, -416676094790790),(10, 3, -218936746746318),(9, 6, -92873493492636),(8, 3, -53975074017222),(7, 3, -128975074017222),(6, 3, -129007013409642),(5, 3, -129032564923578),(4, 1, -43017242853010),(3, 2, -86034485706020),(2, 1, -43021501438666),(1, 1, -43021501438666),(0, 1, -43023630731494)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,2,[]⟩,⟨47,5,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10667

namespace NOTTKernel.R10667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10667
