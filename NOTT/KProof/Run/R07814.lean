import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032985949500,[],[[250000000000000000,2,6,7],[250000000000000000000,26,8,20,177],[36651055000000000,1,0],[36651055000000000,1,1],[36651055000000000,1,2],[36651055000000000,1,3],[36651055000000000,1,4],[36651055000000000,1,5],[36651055000000000,1,6],[36651055000000000,1,7],[36651055000000000,1,8]]⟩
def wire : List Int := (([9,1,-41136540648853,17,0,0,0,5032985949500,0,0,1,1,1,5029320844000,0,1,0,3665105500,2,1,1,5029320844000,0,1,0,3665105500,3,2,1,5025655738500,0,2,2,7330211000,1,7330211000,5,2,1,5025655738500,0,1,1,7330211000,7,3,1,5021990633000] ++ [0,2,5,10995316500,3,10995316500,15,4,1,5018325527500,0,1,7,14660422000,23,4,1,5018325527500,0,1,7,14660422000,31,5,1,5014660422000,0,2,23,18325527500,15,18325527500,47,5,1,5014660422000,0,1,15,18325527500,63,6,1,5010995316500,0,2,47,21990633000]) ++ ([31,21990633000,95,6,1,10995316500,0,1,31,30021990633000,127,7,1,7330211000,0,2,95,25655738500,63,35025655738500,191,7,1,10007330211000,0,1,63,-34974344261500,255,8,1,5003665105500,0,2,191,40029320844000,127,-39970679156000,447,8,1,5003665105500,0,1,191,40029320844000,511,9] ++ [1,0,0,2,447,45032985949500,255,45032985949500]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,447,511],17,511,-41136540648853,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5032985949500,0,35164929747500,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5029320844000,0,35161264642000,[(0, 3665105500)],[1,3,5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] [⟨2,5029320844000,0,35161264642000,[(0, 3665105500)],[2,3,7,15,23,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5025655738500,0,35153934431000,[(2, 7330211000),(1, 7330211000)],[3,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5025655738500,0,35153934431000,[(1, 7330211000)],[5,7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5021990633000,0,35142939114500,[(5, 10995316500),(3, 10995316500)],[7,15,23,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5018325527500,0,35128278692500,[(7, 14660422000)],[15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5018325527500,0,35128278692500,[(7, 14660422000)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5014660422000,0,35109953165000,[(23, 18325527500),(15, 18325527500)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5014660422000,0,40109953165000,[(15, 18325527500)],[47,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5010995316500,0,40087962532000,[(47, 21990633000),(31, 21990633000)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,10995316500,0,5087962532000,[(31, 30021990633000)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,7330211000,0,5062306793500,[(95, 25655738500),(63, 35025655738500)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,10007330211000,0,85062306793500,[(63, -34974344261500)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5003665105500,0,45032985949500,[(191, 40029320844000),(127, -39970679156000)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨15,5003665105500,0,45032985949500,[(191, 40029320844000)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 45032985949500),(255, 45032985949500)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(16, 33, 117936840255351),(15, 9, -324041371657677),(14, 24, -1044110324420472),(13, 9, -684305259253677),(12, 15, -120508765422795),(11, 6, -66357440600118),(10, 9, -369536160900177),(9, 3, -123244692199059),(8, 6, -246489384398118),(7, 3, -123299668781559),(6, 3, -123299668781559),(5, 3, -123343650047559),(4, 1, -41125545332353),(3, 2, -82251090664706),(2, 1, -41132875543353),(1, 1, -41132875543353),(0, 1, -41136540648853)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07814

namespace NOTTKernel.R07814
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07814
