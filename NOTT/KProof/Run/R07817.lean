import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002187499000,[],[[937500000000000000,0,3,4],[31250000000000000000,25,7,20,173],[2734373750000000,1,0],[2734373750000000,1,1],[2734373750000000,1,2],[2734373750000000,1,3],[2734373750000000,1,4],[2734373750000000,1,5],[2734373750000000,1,6],[2734373750000000,1,7]]⟩
def wire : List Int := ([8,1,-8547506254143,14,0,0,0,627187499000,0,0,1,1,1,626914061625,0,1,0,273437375,2,1,1,626914061625,0,1,0,273437375,3,2,1,626640624250,0,2,2,546874750,1,546874750,5,2,1,626640624250,0,1,1,546874750,7,3,1,626367186875] ++ ([0,2,5,820312125,3,820312125,15,4,1,626093749500,0,1,7,1093749500,23,4,1,626093749500,0,1,7,9376093749500,31,5,1,625820312125,0,2,23,1367186875,15,1367186875,47,5,1,625820312125,0,1,15,1367186875,63,6,1,625546874750,0,2,47,1640624250] ++ [31,1640624250,95,6,1,625546874750,0,1,31,1640624250,127,7,1,625273437375,0,2,95,1914061625,63,1914061625,255,8,1,0,0,1,127,5002187499000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,255],14,255,-8547506254143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,627187499000,0,5009843745500,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,626914061625,0,5009570308125,[(0, 273437375)],[1,3,5,7,15,23,31,47,63,95,127,255]⟩] [⟨2,626914061625,0,5009570308125,[(0, 273437375)],[2,3,7,15,23,31,47,63,95,127,255]⟩])) (HAppend.hAppend [⟨3,626640624250,0,5009023433375,[(2, 546874750),(1, 546874750)],[3,7,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,626640624250,0,5009023433375,[(1, 546874750)],[5,7,15,23,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,626367186875,0,5008203121250,[(5, 820312125),(3, 820312125)],[7,15,23,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,626093749500,0,5007109371750,[(7, 1093749500)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,626093749500,0,5007109371750,[(7, 9376093749500)],[23,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,625820312125,0,5005742184875,[(23, 1367186875),(15, 1367186875)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,625820312125,0,5005742184875,[(15, 1367186875)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,625546874750,0,5004101560625,[(47, 1640624250),(31, 1640624250)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,625546874750,0,5004101560625,[(31, 1640624250)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,625273437375,0,5002187499000,[(95, 1914061625),(63, 1914061625)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨13,0,0,0,[(127, 5002187499000)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127]⟩
def initial : Sparse.Cells := [(13, 15, 3185062370355),(12, 15, -71847750114645),(11, 6, -23125584415608),(10, 9, -48750876623412),(9, 3, -25630214080554),(8, 6, -23135428161108),(7, 3, 2490684358821),(6, 3, -25634315641179),(5, 3, -25637596889679),(4, 1, -8546685942018),(3, 2, -17093371884036),(2, 1, -8547232816768),(1, 1, -8547232816768),(0, 1, -8547506254143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,32,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,14,[]⟩,⟨7,9,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07817

namespace NOTTKernel.R07817
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07817
