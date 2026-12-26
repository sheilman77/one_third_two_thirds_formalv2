import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025195341861,[],[[157786885245900000,2,4,5],[171106557377050000,2,6,7],[266393442623000000000,5,7,8],[15778688524590000000,32,8,200,1849,9245,3],[27994824290000000,1,0],[27994824290000000,1,1],[27994824290000000,1,2],[27994824290000000,1,3],[27994824290000000,1,4],[27994824290000000,1,5],[27994824290000000,1,6],[27994824290000000,1,7],[27994824290000000,1,8]]⟩
def wire : List Int := (([9,7,-24963056933442,17,0,0,0,3180933046779,0,0,1,1,0,3178133564350,0,1,0,2799482429,2,1,0,3178133564350,0,1,0,2799482429,3,2,1,3175334081921,0,2,2,5598964858,1,5598964858,5,2,1,3175334081921,0,1,1,5598964858,7,3,1,3172534599492] ++ [0,2,5,8398447287,3,8398447287,15,4,1,3169735117063,0,1,7,11197929716,23,4,1,13997412145,0,1,7,12634148749388,31,5,1,11197929716,0,2,23,13997412145,15,15792685936735,47,5,1,6322673339552,0,1,15,-15764691112445,63,6,1,3430529594828,0,2,47,17352862468344]) ++ ([31,-20515989990672,111,6,1,2897742709582,0,1,47,20549583779820,127,7,1,5598964858,0,2,111,20245006213068,63,23974514409790,191,7,1,6317074374694,0,1,63,-20205813459062,255,8,1,2892143744724,0,2,191,27399445039760,127,-23092358238928,447,8,1,3424930629970,0,1,191,23137149957792,511,9] ++ [1,0,0,2,447,30824375669730,255,26029293702516]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,447,511],17,511,-24963056933442,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3180933046779,0,19060402938813,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,3178133564350,0,19057603456384,[(0, 2799482429)],[1,3,5,7,15,23,31,47,63,111,127,191,255,447,511]⟩] [⟨2,3178133564350,0,19057603456384,[(0, 2799482429)],[2,3,7,15,23,31,47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3175334081921,0,19052004491526,[(2, 5598964858),(1, 5598964858)],[3,7,15,23,31,47,63,111,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3175334081921,0,19052004491526,[(1, 5598964858)],[5,7,15,23,31,47,63,111,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3172534599492,0,19043606044239,[(5, 8398447287),(3, 8398447287)],[7,15,23,31,47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3169735117063,0,22188145819441,[(7, 11197929716)],[15,31,47,63,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,13997412145,0,6409457294851,[(7, 12634148749388)],[23,31,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,11197929716,0,6395459882706,[(23, 13997412145),(15, 15792685936735)],[31,63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6322673339552,0,43731525456476,[(15, -15764691112445)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3430529594828,0,26911449873378,[(47, 17352862468344),(31, -20515989990672)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,2897742709582,0,23181941676656,[(47, 20549583779820)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5598964858,0,2936935463588,[(111, 20245006213068),(63, 23974514409790)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6317074374694,0,53428738742276,[(63, -20205813459062)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2892143744724,0,26029293702516,[(191, 27399445039760),(127, -23092358238928)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,3424930629970,0,30824375669730,[(191, 23137149957792)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 30824375669730),(255, 26029293702516)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(16, 30, 81731855570964),(15, 9, -231076053864477),(14, 21, -511226639344965),(13, 9, -439310403484605),(12, 12, -41402942351064),(11, 3, -60450508325331),(10, 9, -257458082353047),(9, 3, -122099259664791),(8, 6, -64321470149256),(7, 3, -36936333868440),(6, 3, -74805186327456),(5, 3, -74838780116604),(4, 1, -24954658486155),(3, 2, -49909316972310),(2, 1, -24960257451013),(1, 1, -24960257451013),(0, 1, -24963056933442)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,11,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10435

namespace NOTTKernel.R10435
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10435
