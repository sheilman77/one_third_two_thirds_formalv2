import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37801675808360100,[1,1,1,2,1,3,2,5,1,4,9,5,14,14,14,28,14,42],[[406615577017734000000,0,4,5],[211079172236436000000,0,7,8],[1006748636280786000000,15],[14205934190347200000000,32,8,100,953,9530,5],[1862009289000000000,1,0],[1862009289000000000,1,1],[1862009289000000000,1,2],[1862009289000000000,1,3],[1862009289000000000,1,4],[1862009289000000000,1,5],[1862009289000000000,1,6],[1862009289000000000,1,7],[1862009289000000000,1,8],[1,33,5,0,30202459088423580000000000],[1,34,5,1,30202459088423580000000000],[1,33,7,0,30202459088423580000000000],[1,34,7,1,10067486362807860000000000],[1,33,15,0,30202459088423580000000000],[1,34,15,1,6040491817684716000000000],[1,33,21,0,30202459088423580000000000],[1,34,21,1,30202459088423580000000000],[1,33,23,0,60404918176847160000000000],[1,34,23,1,15101229544211790000000000],[1,33,31,0,90607377265270740000000000],[1,34,31,1,10067486362807860000000000],[1,33,47,0,30202459088423580000000000],[1,34,47,1,6040491817684716000000000],[1,33,63,0,120809836353694320000000000],[1,34,63,1,8629274025263880000000000],[1,33,127,0,120809836353694320000000000],[1,34,127,1,8629274025263880000000000],[1,33,191,0,120809836353694320000000000],[1,34,191,1,8629274025263880000000000],[1,33,255,0,241619672707388640000000000],[1,34,255,1,8629274025263880000000000],[1,33,383,0,120809836353694320000000000],[1,34,383,1,8629274025263880000000000],[1,33,511,0,362429509061082960000000000],[1,34,511,1,8629274025263880000000000]]⟩
def wire : List Int := (([9,7,-1472175383023,18,0,0,0,376261700369,0,0,1,1,0,376212440864,0,1,0,49259505,2,1,0,376212440864,0,1,0,49259505,3,2,1,376163181359,0,2,2,98519010,1,98519010,5,2,1,376163181359,-7990068541911,1,1,98519010,7,3,1,376113921854] ++ [-2663356180637,2,5,147778515,3,147778515,11,3,1,376113921854,0,1,3,147778515,15,4,1,376064662349,-1598013708383,2,11,197038020,7,197038020,21,3,1,376113921854,-7990068541911,1,5,147778515,23,4,1,376064662349,-3995034270956,2,21,197038020,7,197038020,31,5,1,376015402844,-2663356180637,2]) ++ ([23,246297525,15,246297525,47,5,1,376015402844,-1598013708383,1,15,1075948882228,63,6,1,375966143339,-2282876726261,2,47,295557030,31,295557030,127,7,1,375916883834,-2282876726261,1,63,344816535,191,7,1,375916883834,-2282876726261,1,63,344816535,255,8,1,375867624329,-2282876726261,2,191,394076040,127,394076040] ++ [383,8,1,49259505,-2282876726261,1,127,3565351503194,511,9,1,0,-2282876726261,2,383,443335545,255,3382808618961]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,383,511],18,511,-1472175383023,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,376261700369,0,3384581961141,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,383,511]⟩] [⟨1,376212440864,0,3384532701636,[(0, 49259505)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,376212440864,0,3384532701636,[(0, 49259505)],[2,3,7,11,15,23,31,47,63,127,191,255,383,511]⟩] [⟨3,376163181359,0,3384434182626,[(2, 98519010),(1, 98519010)],[3,7,11,15,23,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,376163181359,-7990068541911,3384434182626,[(1, 98519010)],[5,7,15,21,23,31,47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,376113921854,-2663356180637,3384286404111,[(5, 147778515),(3, 147778515)],[7,15,23,31,47,63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,376113921854,0,3384286404111,[(3, 147778515)],[11,15,31,47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,376064662349,-1598013708383,3384089366091,[(11, 197038020),(7, 197038020)],[15,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,376113921854,-7990068541911,3384286404111,[(5, 147778515)],[21,23,31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,376064662349,-3995034270956,3384089366091,[(21, 197038020),(7, 197038020)],[23,31,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,376015402844,-2663356180637,3383843068566,[(23, 246297525),(15, 246297525)],[31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,376015402844,-1598013708383,3383843068566,[(15, 1075948882228)],[47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,375966143339,-2282876726261,3383547511536,[(47, 295557030),(31, 295557030)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,375916883834,-2282876726261,3383202695001,[(63, 344816535)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,375916883834,-2282876726261,3383202695001,[(63, 344816535)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,375867624329,-2282876726261,3382808618961,[(191, 394076040),(127, 394076040)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,49259505,-2282876726261,443335545,[(127, 3565351503194)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-2282876726261,0,[(383, 443335545),(255, 3382808618961)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255,383]⟩
def initial : Sparse.Cells := [(17, 42, 3132082560871),(16, 14, 2742014164215),(15, 28, -94334779631882),(14, 14, -47172906880501),(13, 14, -47172906880501),(12, 14, -47177734311991),(11, 5, -9968738070640),(10, 9, -37213134039765),(9, 4, -21866868235716),(8, 1, -9461948367904),(7, 5, -15348482481780),(6, 2, -2943759651986),(5, 3, -12405708019890),(4, 1, -9462096146419),(3, 2, -2944055209016),(2, 1, -1472126123518),(1, 1, -1472126123518),(0, 1, -1472175383023)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,84,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,32,[]⟩,⟨23,6,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09673

namespace NOTTKernel.R09673
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09673
