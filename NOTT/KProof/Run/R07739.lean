import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048474090000,[],[[50000000000000000,7,5,6],[250000000000000000000,26,8,20,177],[53860100000000000,1,0],[53860100000000000,1,1],[53860100000000000,1,2],[53860100000000000,1,3],[53860100000000000,1,4],[53860100000000000,1,5],[53860100000000000,1,6],[53860100000000000,1,7],[53860100000000000,1,8]]⟩
def wire : List Int := (([9,1,-42892545222449,20,0,0,0,5048474090000,0,0,1,1,1,5043088080000,0,1,0,5386010000,2,1,1,5043088080000,0,1,0,5386010000,3,2,1,5037702070000,0,2,2,10772020000,1,10772020000,5,2,1,5037702070000,0,1,1,10772020000,7,3,1,5032316060000] ++ [0,2,5,16158030000,3,16158030000,15,4,1,6269680050000,0,1,7,-4949455960000,23,4,1,5026930050000,0,1,7,21544040000,31,5,1,6264294040000,0,2,23,-6186819950000,15,26930050000,47,5,1,21544040000,0,1,15,31240680050000,63,6,1,16158030000,0,2,47,32316060000]) ++ ([31,37488816060000,79,5,1,11264294040000,0,1,15,-24973069950000,95,6,1,11258908030000,0,2,79,32316060000,31,-29967683940000,111,6,1,5016158030000,0,2,79,37488816060000,47,-29967683940000,127,7,1,5010772020000,0,3,111,37702070000,95,43736952070000,63,-34962297930000,159,6,1,6258908030000,0,1] ++ [31,32316060000,191,7,1,10772020000,0,2,159,43736952070000,63,37702070000,223,7,1,11253522020000,0,2,159,-34962297930000,95,37702070000,255,8,1,5005386010000,0,3,223,49985088080000,191,-39956911920000,127,43088080000,511,9,1,0,0,1,255,45048474090000]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511],20,511,-42892545222449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5048474090000,0,31485120450000,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨1,5043088080000,0,31479734440000,[(0, 5386010000)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5043088080000,0,31479734440000,[(0, 5386010000)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨3,5037702070000,0,31468962420000,[(2, 10772020000),(1, 10772020000)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5037702070000,0,31468962420000,[(1, 10772020000)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5032316060000,0,31452804390000,[(5, 16158030000),(3, 16158030000)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6269680050000,0,36402260350000,[(7, -4949455960000)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5026930050000,0,36431260350000,[(7, 21544040000)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6264294040000,0,42618080300000,[(23, -6186819950000),(15, 26930050000)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,21544040000,0,5161580300000,[(15, 31240680050000)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,16158030000,0,5129264240000,[(47, 32316060000),(31, 37488816060000)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,11264294040000,0,82618080300000,[(15, -24973069950000)],[79,95,111,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,11258908030000,0,88828514240000,[(79, 32316060000),(31, -29967683940000)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5016158030000,0,45129264240000,[(79, 37488816060000),(47, -29967683940000)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5010772020000,0,45091562170000,[(111, 37702070000),(95, 43736952070000),(63, -34962297930000)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6258908030000,0,48828514240000,[(31, 32316060000)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,10772020000,0,5091562170000,[(159, 43736952070000),(63, 37702070000)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,11253522020000,0,95033562170000,[(159, -34962297930000),(95, 37702070000)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5005386010000,0,45048474090000,[(223, 49985088080000),(191, -39956911920000),(127, 43088080000)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 45048474090000)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(19, 54, 283477062287754),(18, 54, -2149140538572246),(17, 15, -1188147554136735),(16, 15, -142571804136735),(15, 6, -290230884074694),(14, 24, -969877936618776),(13, 6, -245491884074694),(12, 9, -688482201112041),(11, 3, -218348265217347),(10, 9, -115101951112041),(9, 3, -49707015217347),(8, 6, -290424780434694),(7, 3, -128516055367347),(6, 3, -143429055367347),(5, 3, -128580687487347),(4, 1, -42876387192449),(3, 2, -85752774384898),(2, 1, -42887159212449),(1, 1, -42887159212449),(0, 1, -42892545222449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,53,[]⟩,⟨3,40,[]⟩]
def batchB003 : List Choice := [⟨5,35,[]⟩,⟨7,21,[]⟩,⟨15,16,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R07739

namespace NOTTKernel.R07739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07739
