import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031774847580,[],[[50000000000000000,7,7,8],[25000000000000000000,32,8,200,1849,9245,3],[35305386200000000,1,0],[35305386200000000,1,1],[35305386200000000,1,2],[35305386200000000,1,3],[35305386200000000,1,4],[35305386200000000,1,5],[35305386200000000,1,6],[35305386200000000,1,7],[35305386200000000,1,8]]⟩
def wire : List Int := (([9,7,-43719838040641,18,0,0,0,5031774847580,0,0,1,1,0,5028244308960,0,1,0,3530538620,2,1,0,5028244308960,0,1,0,3530538620,3,2,1,5024713770340,0,2,2,7061077240,1,7061077240,5,2,1,5024713770340,0,1,1,7061077240,7,3,1,5021183231720] ++ [0,2,5,10591615860,3,10591615860,15,4,1,5017652693100,0,1,7,14122154480,23,4,1,6260402693100,0,1,7,-4956877845520,31,5,1,6256872154480,0,2,23,17652693100,15,-6196097306900,47,5,1,5014122154480,0,1,15,17652693100,63,6,1,6253341615860,0,2,47,-7435316768280]) ++ ([31,21183231720,127,7,1,6249811077240,0,1,63,24713770340,255,8,1,3530538620,0,1,127,49970244308960,279,5,1,6256872154480,0,1,23,17652693100,287,6,1,6253341615860,0,2,279,21183231720,31,21183231720,319,7,1,6249811077240,0,2,287,24713770340,63,24713770340,383,8] ++ [1,6246280538620,0,2,319,28244308960,127,28244308960,511,9,1,0,0,2,383,56216524847580,255,31774847580]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511],18,511,-43719838040641,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5031774847580,0,42644374237900,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩] [⟨1,5028244308960,0,42640843699280,[(0, 3530538620)],[1,3,5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,5028244308960,0,42640843699280,[(0, 3530538620)],[2,3,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩] [⟨3,5024713770340,0,42633782622040,[(2, 7061077240),(1, 7061077240)],[3,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5024713770340,0,42633782622040,[(1, 7061077240)],[5,7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5021183231720,0,42623191006180,[(5, 10591615860),(3, 10591615860)],[7,15,23,31,47,63,127,255,279,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5017652693100,0,42609068851700,[(7, 14122154480)],[15,31,47,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6260402693100,0,50065568851700,[(7, -4956877845520)],[23,31,63,127,255,279,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6256872154480,0,50047916158600,[(23, 17652693100),(15, -6196097306900)],[31,63,127,255,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5014122154480,0,42591416158600,[(15, 17652693100)],[47,63,127,255,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6253341615860,0,50026732926880,[(47, -7435316768280),(31, 21183231720)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,6249811077240,0,50002019156540,[(63, 24713770340)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,3530538620,0,31774847580,[(127, 49970244308960)],[255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,6256872154480,0,56290666158600,[(23, 17652693100)],[279,287,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6253341615860,0,56269482926880,[(279, 21183231720),(31, 21183231720)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6249811077240,0,56244769156540,[(287, 24713770340),(63, 24713770340)],[319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,6246280538620,0,56216524847580,[(319, 28244308960),(127, 28244308960)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 56216524847580),(255, 31774847580)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,127,255,279,287,319,383]⟩
def initial : Sparse.Cells := [(17, 36, 182033053101324),(16, 27, -1337318693558667),(15, 18, -889568693267058),(14, 9, -441278520566589),(13, 3, -145913639884023),(12, 9, 1219602147111),(11, 9, -448512596633529),(10, 9, -448735020566589),(9, 3, -131000639884023),(8, 6, -295555529768046),(7, 3, -145966597963323),(6, 3, -131053597963323),(5, 3, -131095964426763),(4, 1, -43709246424781),(3, 2, -87418492849562),(2, 1, -43716307502021),(1, 1, -43716307502021),(0, 1, -43719838040641)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10496

namespace NOTTKernel.R10496
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10496
