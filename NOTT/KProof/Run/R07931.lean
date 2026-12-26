import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002898162963,[],[[323123328677700000,0,6,7],[570823331058700000,0,7,8],[1212273932900000,4,7,8],[52420533165350000000,26,8,20,177],[3220181070000000,1,0],[3220181070000000,1,1],[3220181070000000,1,2],[3220181070000000,1,3],[3220181070000000,1,4],[3220181070000000,1,5],[3220181070000000,1,6],[3220181070000000,1,7],[3220181070000000,1,8]]⟩
def wire : List Int := (([9,1,-12275252166930,21,0,0,0,1051308826268,0,0,1,1,1,1050986808161,0,1,0,322018107,2,1,1,1050986808161,0,1,0,322018107,3,2,1,1050664790054,0,2,2,644036214,1,644036214,5,2,1,1050664790054,0,1,1,644036214,7,3,1,1050342771947] ++ [0,2,5,966054321,3,966054321,15,4,1,1050020753840,0,1,7,1288072428,31,5,1,1050581271157,0,1,15,-2802586585,47,5,1,1050581271157,0,1,15,-2802586585,63,6,1,1051141788474,0,2,47,-3363103902,31,-3363103902,95,6,1,1050259253050,0,1,31,1932108642]) ++ ([127,7,1,1050819770367,0,2,95,-3923621219,63,2254126749,159,6,1,1037253978298,0,1,31,3311197043931,191,7,1,1037814495615,0,2,159,-3923621219,63,3324524336790,223,7,1,1036931960191,0,2,159,2254126749,95,93291050013,255,8,1,1037492477508,0,3,223,-4484138536,191,2576144856] ++ ([127,106618342872,303,6,1,13088793649,0,1,47,11933188175635,319,7,1,13649310966,0,2,303,-3923621219,63,12970680653143,383,8,1,13327292859,0,2,319,2576144856,127,14008173130651,447,8,1,322018107,0,2,319,3337851629649,191,8299939820064,511,9,1,0,0,3,447,2898162963] ++ [383,119945635731,255,9337432297572])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511],21,511,-12275252166930,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1051308826268,0,9428588912176,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] [⟨1,1050986808161,0,9428266894069,[(0, 322018107)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1050986808161,0,9428266894069,[(0, 322018107)],[2,3,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] [⟨3,1050664790054,0,9427622857855,[(2, 644036214),(1, 644036214)],[3,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1050664790054,0,9427622857855,[(1, 644036214)],[5,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1050342771947,0,9426656803534,[(5, 966054321),(3, 966054321)],[7,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1050020753840,0,9425368731106,[(7, 1288072428)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1050581271157,0,9428171317691,[(15, -2802586585)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1050581271157,0,9442941663291,[(15, -2802586585)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1051141788474,0,9446304767193,[(47, -3363103902),(31, -3363103902)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1050259253050,0,9426239209049,[(31, 1932108642)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1050819770367,0,9444050640444,[(95, -3923621219),(63, 2254126749)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,1037253978298,0,8298914361808,[(31, 3311197043931)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1037814495615,0,8302837983027,[(159, -3923621219),(63, 3324524336790)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,1036931960191,0,9332948159036,[(159, 2254126749),(95, 93291050013)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1037492477508,0,9337432297572,[(223, -4484138536),(191, 2576144856),(127, 106618342872)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,13088793649,0,118598159368,[(47, 11933188175635)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,13649310966,0,122521780587,[(303, -3923621219),(63, 12970680653143)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,13327292859,0,119945635731,[(319, 2576144856),(127, 14008173130651)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,322018107,0,2898162963,[(319, 3337851629649),(191, 8299939820064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 2898162963),(383, 119945635731),(255, 9337432297572)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(20, 60, 18693940691859),(19, 18, 27233587367565),(18, 18, 18728791733598),(17, 9, 3118187806689),(16, 3, -1024939190430),(15, 24, -253578001927524),(14, 6, -63422984446665),(13, 9, -80624723486541),(12, 3, -26890912585542),(11, 9, -110486139552654),(10, 3, -36818707391409),(9, 6, -73669186058082),(8, 3, -36824503717335),(7, 3, -36824503717335),(6, 3, -36816095957580),(5, 3, -36819960174864),(4, 1, -12274286112609),(3, 2, -24548572225218),(2, 1, -12274930148823),(1, 1, -12274930148823),(0, 1, -12275252166930)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,53,[]⟩]
def batchB001 : List Choice := [⟨2,43,[]⟩,⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,33,[]⟩,⟨7,24,[]⟩,⟨15,16,[]⟩,⟨31,8,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩]
def batchB009 : List Choice := [⟨95,4,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨303,5,[1,2]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB009))
end NOTTKernel.R07931

namespace NOTTKernel.R07931
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07931
