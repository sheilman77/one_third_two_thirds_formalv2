import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022000617792,[],[[50000000000000000,7,6,7],[1434495481221000000000,5,7,8],[3565504518779000000,27,9418],[24445130880000000,1,0],[24445130880000000,1,1],[24445130880000000,1,2],[24445130880000000,1,3],[24445130880000000,1,4],[24445130880000000,1,5],[24445130880000000,1,6],[24445130880000000,1,7],[24445130880000000,1,8]]⟩
def wire : List Int := (([9,6,-32054095497040,23,0,0,0,3587505136571,-21393027112674,0,1,1,0,3585060623483,-21393027112674,1,0,2444513088,2,1,1,3585060623483,0,1,0,2444513088,3,2,1,3582616110395,0,2,2,4889026176,1,4889026176,5,2,1,3582616110395,-21393027112674,1,1,4889026176,7,3,1,3580171597307] ++ [0,2,5,7333539264,3,7333539264,9,2,1,3582616110395,-21393027112674,1,1,4889026176,11,3,1,3580171597307,0,2,9,7333539264,3,7333539264,13,3,1,3580171597307,-21393027112674,2,9,7333539264,5,7333539264,15,4,1,3577727084219,0,3,13,9778052352,11,9778052352,7,9778052352,23,4]) ++ ([1,3577727084219,0,1,7,9778052352,31,5,1,6252528052352,0,2,23,-13374004840665,15,-13374004840665,39,4,1,3577727084219,0,1,7,9778052352,47,5,1,3575282571131,0,2,39,12222565440,15,12222565440,55,5,1,3575282571131,0,2,39,12222565440,23,12222565440,63,6,1,6250083539264] ++ ([0,3,55,-16048805808798,47,-16048805808798,31,14667078528,95,6,1,7333539264,0,1,31,37471167078528,127,7,1,4889026176,0,2,95,17111591616,63,43716361591616,159,6,1,8381092576822,0,1,31,-12771387146820,191,7,1,8378648063734,0,2,159,17111591616,63,-14899951671290,223,7,1,2135898063734] ++ [0,2,159,43716361591616,95,-14899951671290,255,8,1,2133453550646,0,3,223,19556104704,191,49961556104704,127,-17028516195760,511,9,1,0,0,1,255,19201081955814])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511],23,511,-32054095497040,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3587505136571,-21393027112674,26311284720413,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] [⟨1,3585060623483,-21393027112674,26308840207325,[(0, 2444513088)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,3585060623483,0,26308840207325,[(0, 2444513088)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,3582616110395,0,26303951181149,[(2, 4889026176),(1, 4889026176)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3582616110395,-21393027112674,26303951181149,[(1, 4889026176)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3580171597307,0,26296617641885,[(5, 7333539264),(3, 7333539264)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3582616110395,-21393027112674,26303951181149,[(1, 4889026176)],[9,11,13,15,31,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3580171597307,0,26296617641885,[(9, 7333539264),(3, 7333539264)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3580171597307,-21393027112674,26296617641885,[(9, 7333539264),(5, 7333539264)],[13,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3577727084219,0,26286839589533,[(13, 9778052352),(11, 9778052352),(7, 9778052352)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3577727084219,0,26286839589533,[(7, 9778052352)],[23,31,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6252528052352,0,39660844430198,[(23, -13374004840665),(15, -13374004840665)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3577727084219,0,29852344108312,[(7, 9778052352)],[39,47,55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3575282571131,0,29840121542872,[(39, 12222565440),(15, 12222565440)],[47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3575282571131,0,29840121542872,[(39, 12222565440),(23, 12222565440)],[55,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6250083539264,0,45888927351670,[(55, -16048805808798),(47, -16048805808798),(31, 14667078528)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,7333539264,0,2189677351670,[(31, 37471167078528)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4889026176,0,2172565760054,[(95, 17111591616),(63, 43716361591616)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,8381092576822,0,62936999652134,[(31, -12771387146820)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,8378648063734,0,69162638060518,[(159, 17111591616),(63, -14899951671290)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,2135898063734,0,19220638060518,[(159, 43716361591616),(95, -14899951671290)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,2133453550646,0,19201081955814,[(223, 19556104704),(191, 49961556104704),(127, -17028516195760)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨22,0,0,0,[(255, 19201081955814)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(22, 100, 241968076093100),(21, 100, -1678140119488300),(20, 22, -410202326177776),(19, 39, -2373340725951512),(18, 11, -639925465890095),(17, 39, -179415858111316),(16, 11, -87257369411267),(15, 28, -1316404840773073),(14, 6, -192104566804320),(13, 11, -352191705807920),(12, 3, -96088951098480),(11, 11, -499440207275075),(10, 3, -96088951098480),(9, 8, -256237202929280),(8, 2, -106864911062372),(7, 3, -96118285255536),(6, 1, -53439789070450),(5, 3, -96118285255536),(4, 1, -53439789070450),(3, 2, -64093523915552),(2, 1, -32051650983952),(1, 1, -53444678096626),(0, 1, -53447122609714)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,41,[]⟩,⟨7,7,[]⟩]
def batchB004 : List Choice := [⟨9,37,[]⟩,⟨11,6,[]⟩,⟨13,11,[]⟩,⟨15,5,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06241

namespace NOTTKernel.R06241
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06241
