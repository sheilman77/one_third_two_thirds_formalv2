import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062567208127,[],[[30005152454790000,7,4,5],[34997423772600000,7,5,6],[17576920896460000000,1,7],[1749871188630000000000,5,6,7],[78209010160000000,1,0],[78209010160000000,1,1],[78209010160000000,1,2],[78209010160000000,1,3],[78209010160000000,1,4],[78209010160000000,1,5],[78209010160000000,1,6]]⟩
def wire : List Int := (([8,7,-13850881011071,16,0,0,0,1812438396756,0,0,1,1,0,1804617495740,0,1,0,7820901016,2,1,0,1804617495740,0,1,0,7820901016,3,2,1,1796796594724,0,2,2,15641802032,1,15641802032,5,2,1,1796796594724,0,1,1,15641802032,7,3,1,4408707850206] ++ [0,2,5,-7835733766446,3,-7835733766446,15,4,1,5146665013454,0,1,7,-2951828652992,31,5,1,1392550802696,0,1,15,18770571053790,47,5,1,3769756012790,0,1,15,6884545003320,63,6,1,15641802032,0,2,47,22524685264548,31,8261454003984,71,4,1,4400886949190,0,1,7,31283604064]) ++ ([79,5,1,5138844112438,0,2,71,-3689785816240,15,39104505080,95,6,1,1384729901680,0,2,79,22524685264548,31,46925406096,111,6,1,3761935111774,0,2,79,8261454003984,47,46925406096,127,7,1,7820901016,0,3,111,26278799475306,95,9638363004648,63,54746307112,255,8,1,0,0,1] ++ [127,62567208128]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,255],16,255,-13850881011071,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1812438396756,0,16385238856624,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,1804617495740,0,16377417955608,[(0, 7820901016)],[1,3,5,7,15,31,47,63,71,79,95,111,127,255]⟩] [⟨2,1804617495740,0,16377417955608,[(0, 7820901016)],[2,3,7,15,31,47,63,71,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1796796594724,0,16361776153576,[(2, 15641802032),(1, 15641802032)],[3,7,15,31,47,63,71,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1796796594724,0,16361776153576,[(1, 15641802032)],[5,7,15,31,47,63,71,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4408707850206,0,24197509920022,[(5, -7835733766446),(3, -7835733766446)],[7,15,31,47,63,71,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5146665013454,0,27149338573014,[(7, -2951828652992)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1392550802696,0,8378767519224,[(15, 18770571053790)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3769756012790,0,22641998779788,[(15, 6884545003320)],[47,63,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,15641802032,0,117313515240,[(47, 22524685264548),(31, 8261454003984)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4400886949190,0,28535829661084,[(7, 31283604064)],[71,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5138844112438,0,32225615477324,[(71, -3689785816240),(15, 39104505080)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1384729901680,0,9700930212776,[(79, 22524685264548),(31, 46925406096)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3761935111774,0,26341366683434,[(79, 8261454003984),(47, 46925406096)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,7820901016,0,62567208128,[(111, 26278799475306),(95, 9638363004648),(63, 54746307112)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 62567208128)],[255]⟩])))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127]⟩
def initial : Sparse.Cells := [(15, 24, 161607103569666),(14, 24, 160105490574594),(13, 9, -153174398457309),(12, 9, -31936932742515),(11, 6, -149692591527078),(10, 3, -64895605411215),(9, 6, 21633881612160),(8, 3, -53191307172423),(7, 3, -17533229021013),(6, 3, -73844942182383),(5, 3, -64989456223407),(4, 1, -13827418308023),(3, 2, -27654836616046),(2, 1, -13843060110055),(1, 1, -13843060110055),(0, 1, -13850881011071)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10565

namespace NOTTKernel.R10565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10565
