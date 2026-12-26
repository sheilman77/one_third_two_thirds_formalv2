import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002488037364,[],[[789473684210500000,0,6,7],[10526315789475000000,32,8,200,1849,9245,3],[2764485960000000,1,0],[2764485960000000,1,1],[2764485960000000,1,2],[2764485960000000,1,3],[2764485960000000,1,4],[2764485960000000,1,5],[2764485960000000,1,6],[2764485960000000,1,7],[2764485960000000,1,8]]⟩
def wire : List Int := ([9,7,-22113455506588,15,0,0,0,2107751195259,0,0,1,1,0,2107474746663,0,1,0,276448596,2,1,0,2107474746663,0,1,0,276448596,3,2,1,2107198298067,0,2,2,552897192,1,552897192,5,2,1,2107198298067,0,1,1,552897192,7,3,1,2106921849471] ++ ([0,2,5,829345788,3,829345788,15,4,1,2106645400875,0,1,7,1105794384,31,5,1,2106368952279,0,1,15,1382242980,63,6,1,2106092503683,0,1,31,1658691576,95,6,1,2106092503683,0,1,31,1658691576,127,7,1,2105816055087,0,2,95,1935140172,63,1935140172] ++ [191,7,1,2105816055087,0,1,63,7896671982277,255,8,1,2105539606491,0,2,191,2211588768,127,2211588768,447,8,1,276448596,0,1,191,16844316851928,511,9,1,0,0,2,447,2488037364,255,18949856458419]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,447,511],15,511,-22113455506588,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2107751195259,0,18959808607875,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,2107474746663,0,18959532159279,[(0, 276448596)],[1,3,5,7,15,31,63,95,127,191,255,447,511]⟩] [⟨2,2107474746663,0,18959532159279,[(0, 276448596)],[2,3,7,15,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend [⟨3,2107198298067,0,18958979262087,[(2, 552897192),(1, 552897192)],[3,7,15,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2107198298067,0,18958979262087,[(1, 552897192)],[5,7,15,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2106921849471,0,18958149916299,[(5, 829345788),(3, 829345788)],[7,15,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2106645400875,0,18957044121915,[(7, 1105794384)],[15,31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,2106368952279,0,18955661878935,[(15, 1382242980)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2106092503683,0,18954003187359,[(31, 1658691576)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,2106092503683,0,18954003187359,[(31, 1658691576)],[95,127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,2105816055087,0,18952068047187,[(95, 1935140172),(63, 1935140172)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2105816055087,0,16846804889292,[(63, 7896671982277)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,2105539606491,0,18949856458419,[(191, 2211588768),(127, 2211588768)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨13,276448596,0,2488037364,[(191, 16844316851928)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,0,0,[(447, 2488037364),(255, 18949856458419)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(14, 12, 3208868794389),(13, 3, 7900016244399),(12, 9, -175247319687873),(11, 3, -42632934311385),(10, 6, -132634289675400),(9, 3, -66322950258216),(8, 3, -66322950258216),(7, 3, -66327926332944),(6, 3, -66332073061884),(5, 3, -66335390445036),(4, 1, -22112626160800),(3, 2, -44225252321600),(2, 1, -22113179057992),(1, 1, -22113179057992),(0, 1, -22113455506588)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10747

namespace NOTTKernel.R10747
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10747
