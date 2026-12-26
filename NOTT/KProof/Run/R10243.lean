import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057921303392,[],[[99837120475200000,3,4,5,4],[45008143976240000,7,5,6],[22576473617360000000,1,7],[2250407198812000000000,5,6,7],[72401629240000000,1,0],[72401629240000000,1,1],[72401629240000000,1,2],[72401629240000000,1,3],[72401629240000000,1,4],[72401629240000000,1,5],[72401629240000000,1,6]]⟩
def wire : List Int := (([8,7,-18525383549204,18,0,0,0,2308328502202,0,0,1,1,0,2301088339278,0,1,0,7240162924,2,1,0,2301088339278,0,1,0,7240162924,3,2,1,2293848176354,0,2,2,14480325848,1,14480325848,5,2,1,2293848176354,0,1,1,14480325848,7,3,1,5748541152814] ++ [0,2,5,-10364078929380,3,-10364078929380,15,4,1,5741300989890,0,1,7,28960651696,23,4,1,4650081263097,0,1,7,4393839558868,31,5,1,4642841100173,0,2,23,36200814620,15,5492299448585,47,5,1,1112940215565,0,1,15,23141803871625,63,6,1,14480325848,0,2,47,6590759338302]) ++ ([31,27770164645950,71,4,1,5741300989890,0,1,7,28960651696,79,5,1,5734060826966,0,2,71,36200814620,15,36200814620,87,5,1,4642841100173,0,2,71,5492299448585,23,36200814620,95,6,1,4635600937249,0,3,87,43440977544,79,6590759338302,31,43440977544,111,6,1,1105700052641,0,2] ++ [79,27770164645950,47,43440977544,127,7,1,7240162924,0,3,111,7689219228019,95,32398525420275,63,50681140468,255,8,1,0,0,1,127,57921303392]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255],18,255,-18525383549204,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2308328502202,0,19527767864875,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨1,2301088339278,0,19520527701951,[(0, 7240162924)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2301088339278,0,19520527701951,[(0, 7240162924)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨3,2293848176354,0,19506047376103,[(2, 14480325848),(1, 14480325848)],[3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2293848176354,0,19506047376103,[(1, 14480325848)],[5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5748541152814,0,29870126305483,[(5, -10364078929380),(3, -10364078929380)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5741300989890,0,29841165653787,[(7, 28960651696)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4650081263097,0,27914967904430,[(7, 4393839558868)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4642841100173,0,27878767089810,[(23, 36200814620),(15, 5492299448585)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1112940215565,0,6699361782162,[(15, 23141803871625)],[47,63,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,14480325848,0,108602443860,[(47, 6590759338302),(31, 27770164645950)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5741300989890,0,35553505991981,[(7, 28960651696)],[71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5734060826966,0,35517305177361,[(71, 36200814620),(15, 36200814620)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4642841100173,0,32499887701211,[(71, 5492299448585),(23, 36200814620)],[87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4635600937249,0,32456446723667,[(87, 43440977544),(79, 6590759338302),(31, 43440977544)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1105700052641,0,7747140531411,[(79, 27770164645950),(47, 43440977544)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,7240162924,0,57921303392,[(111, 7689219228019),(95, 32398525420275),(63, 50681140468)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 57921303392)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(17, 36, 238257669629130),(16, 36, 236172502707018),(15, 9, -23155104732117),(14, 18, -419454736415766),(13, 6, -143352550517565),(12, 6, -172815483140976),(11, 3, -86516344014348),(10, 9, 25949782973568),(9, 3, -17090932399473),(8, 6, -143352550517565),(7, 3, -73421707292832),(6, 3, -86516344014348),(5, 3, -86603225969436),(4, 1, -18503663060432),(3, 2, -37007326120864),(2, 1, -18518143386280),(1, 1, -18518143386280),(0, 1, -18525383549204)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10243

namespace NOTTKernel.R10243
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10243
