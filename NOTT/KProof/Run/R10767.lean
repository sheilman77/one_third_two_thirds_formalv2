import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048478263724,[],[[30611045348790000,7,6,7],[34694477325610000,7,7,8],[6938895465122000000,32,8,500,4721,9442,3],[53864737470000000,1,0],[53864737470000000,1,1],[53864737470000000,1,2],[53864737470000000,1,3],[53864737470000000,1,4],[53864737470000000,1,5],[53864737470000000,1,6],[53864737470000000,1,7],[53864737470000000,1,8]]⟩
def wire : List Int := (([9,7,-28723135882193,19,0,0,0,3517925996282,0,0,1,1,0,3512539522535,0,1,0,5386473747,2,1,0,3512539522535,0,1,0,5386473747,3,2,1,3507153048788,0,2,2,10772947494,1,10772947494,5,2,1,3507153048788,0,1,1,10772947494,7,3,1,4364097808970] ++ [0,2,5,-2570834280546,3,-2570834280546,15,4,1,4358711335223,0,1,7,21545894988,31,5,1,4353324861476,0,1,15,26932368735,63,6,1,5108775919874,0,1,31,-4532706350388,127,7,1,1281447379104,0,1,63,26791299785390,191,7,1,3832715014517,0,1,63,8932426337499,255,8]) ++ ([1,5386473747,0,2,191,30618628326160,127,10208487242856,263,4,1,4358711335223,0,1,7,21545894988,271,5,1,4353324861476,0,2,263,26932368735,15,26932368735,287,6,1,4347938387729,0,2,271,32318842482,31,32318842482,319,7,1,5103389446127,0,2,287,-5288157408786,63,37705316229,383,8] ++ [1,1276060905357,0,2,319,30618628326160,127,43091789976,447,8,1,3827328540770,0,2,319,10208487242856,191,43091789976,511,9,1,0,0,3,447,34445956866930,383,11484548148213,255,48478263723]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,263,271,287,319,383,447,511],19,511,-28723135882193,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3517925996282,0,30009362345999,[],[0,1,2,3,5,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] [⟨1,3512539522535,0,30003975872252,[(0, 5386473747)],[1,3,5,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3512539522535,0,30003975872252,[(0, 5386473747)],[2,3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] [⟨3,3507153048788,0,29993202924758,[(2, 10772947494),(1, 10772947494)],[3,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3507153048788,0,29993202924758,[(1, 10772947494)],[5,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4364097808970,0,32564037205304,[(5, -2570834280546),(3, -2570834280546)],[7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4358711335223,0,32542491310316,[(7, 21545894988)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4353324861476,0,32515558941581,[(15, 26932368735)],[31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5108775919874,0,37048265291969,[(31, -4532706350388)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,1281447379104,0,10256965506579,[(63, 26791299785390)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3832715014517,0,30667106589883,[(63, 8932426337499)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,5386473747,0,48478263723,[(191, 30618628326160),(127, 10208487242856)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4358711335223,0,36874270276804,[(7, 21545894988)],[263,271,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4353324861476,0,36847337908069,[(263, 26932368735),(15, 26932368735)],[271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4347938387729,0,36815019065587,[(271, 32318842482),(31, 32318842482)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,5103389446127,0,42103176474373,[(287, -5288157408786),(63, 37705316229)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1276060905357,0,11484548148213,[(319, 30618628326160),(127, 43091789976)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,3827328540770,0,34445956866930,[(319, 10208487242856),(191, 43091789976)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 34445956866930),(383, 11484548148213),(255, 48478263723)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,191,255,263,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(18, 36, 216032540018931),(17, 15, -393397255120305),(16, 15, -94898941776984),(15, 12, -435539539932513),(14, 9, -280773122717637),(13, 6, -187375994866650),(12, 3, -93768794539530),(11, 6, 15080292106737),(10, 3, -80488837471992),(9, 3, -26912217128319),(8, 3, -107286116484489),(7, 3, -93687997433325),(6, 3, -93768794539530),(5, 3, -93833432224494),(4, 1, -28706976460952),(3, 2, -57413952921904),(2, 1, -28717749408446),(1, 1, -28717749408446),(0, 1, -28723135882193)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10767

namespace NOTTKernel.R10767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10767
