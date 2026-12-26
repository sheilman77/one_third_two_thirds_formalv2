import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030561523065,[],[[50000000000000000,7,4,5],[2356347500000000000000,5,5,7],[13218262500000000000,32,8,200,1849,9245,3],[33957247850000000,1,0],[33957247850000000,1,1],[33957247850000000,1,2],[33957247850000000,1,3],[33957247850000000,1,4],[33957247850000000,1,5],[33957247850000000,1,6],[33957247850000000,1,7],[33957247850000000,1,8]]⟩
def wire : List Int := (([9,7,-22969188659224,17,0,0,0,2674214023065,0,0,1,1,0,2670818298280,0,1,0,3395724785,2,1,0,2670818298280,0,1,0,3395724785,3,2,1,2667422573495,0,2,2,6791449570,1,6791449570,5,2,1,2667422573495,0,1,1,6791449570,7,3,1,2664026848710] ++ [0,2,5,10187174355,3,10187174355,15,4,1,6259728623925,0,1,7,-14382807100860,31,5,1,13582899140,0,1,15,31230728623925,47,5,1,6543637899140,0,1,15,-1419546376075,63,6,1,297492174355,0,2,47,37476874348710,31,-1703455651290,79,5,1,6256332899140,0,1,15,16978623925]) ++ ([95,6,1,10187174355,0,2,79,37476874348710,31,20374348710,111,6,1,6540242174355,0,2,79,-1703455651290,47,20374348710,127,7,1,294096449570,0,3,111,43723020073495,95,-1987364926505,63,23770073495,191,7,1,2650443949570,0,1,63,-16470662426505,255,8,1,2647048224785,0,2,191,27165798280] ++ [127,-18823614201720,511,9,1,0,0,1,255,23823434023065]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,511],17,511,-22969188659224,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2674214023065,0,19901125115325,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,511]⟩] (HAppend.hAppend [⟨1,2670818298280,0,19897729390540,[(0, 3395724785)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,511]⟩] [⟨2,2670818298280,0,19897729390540,[(0, 3395724785)],[2,3,7,15,31,47,63,79,95,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2667422573495,0,19890937940970,[(2, 6791449570),(1, 6791449570)],[3,7,15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2667422573495,0,19890937940970,[(1, 6791449570)],[5,7,15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2664026848710,0,19880750766615,[(5, 10187174355),(3, 10187174355)],[7,15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,6259728623925,0,34263557867475,[(7, -14382807100860)],[15,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,13582899140,0,3032829243550,[(15, 31230728623925)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,6543637899140,0,42500464243550,[(15, -1419546376075)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,297492174355,0,5023589894840,[(47, 37476874348710),(31, -1703455651290)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6256332899140,0,40489329243550,[(15, 16978623925)],[79,95,111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10187174355,0,3012454894840,[(79, 37476874348710),(31, 20374348710)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6540242174355,0,48722839894840,[(79, -1703455651290),(47, 20374348710)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,294096449570,0,4999819821345,[(111, 43723020073495),(95, -1987364926505),(63, 23770073495)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2650443949570,0,23850599821345,[(63, -16470662426505)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2647048224785,0,23823434023065,[(191, 27165798280),(127, -18823614201720)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 23823434023065)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255]⟩
def initial : Sparse.Cells := [(16, 24, 79359544946424),(15, 24, -492402871607136),(14, 6, -126059900191464),(13, 18, -27680910574392),(12, 6, -233246675632434),(11, 6, -17754860632434),(10, 3, -111943928362347),(9, 6, -27235925632434),(8, 3, -116253503362347),(7, 3, -18302678362347),(6, 3, -111994864234122),(5, 3, -68846442931542),(4, 1, -22959001484869),(3, 2, -45918002969738),(2, 1, -22965792934439),(1, 1, -22965792934439),(0, 1, -22969188659224)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,0,[]⟩,⟨31,13,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10598

namespace NOTTKernel.R10598
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10598
