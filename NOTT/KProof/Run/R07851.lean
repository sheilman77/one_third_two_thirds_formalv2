import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039008180907,[],[[50000000000000000,7,6,7],[250000000000000000000,26,8,20,177],[43342423230000000,1,0],[43342423230000000,1,1],[43342423230000000,1,2],[43342423230000000,1,3],[43342423230000000,1,4],[43342423230000000,1,5],[43342423230000000,1,6],[43342423230000000,1,7],[43342423230000000,1,8]]⟩
def wire : List Int := ([9,1,-42832342040608,15,0,0,0,5039008180907,0,0,1,1,1,5034673938584,0,1,0,4334242323,2,1,1,5034673938584,0,1,0,4334242323,3,2,1,5030339696261,0,2,2,8668484646,1,8668484646,5,2,1,5030339696261,0,1,1,8668484646,7,3,1,5026005453938] ++ ([0,2,5,13002726969,3,13002726969,15,4,1,5021671211615,0,1,7,17336969292,23,4,1,5021671211615,0,1,7,17336969292,31,5,1,5017336969292,0,2,23,21671211615,15,21671211615,47,5,1,5017336969292,0,1,15,21671211615,63,6,1,6255752726969,0,2,47,-7430494546062] ++ [31,-7430494546062,127,7,1,8668484646,0,1,63,43729589696261,191,7,1,11251418484646,0,1,63,-34969660303739,255,8,1,5004334242323,0,2,191,49976673938584,127,-39965326061416,511,9,1,0,0,1,255,45039008180907]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,511],15,511,-42832342040608,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5039008180907,0,41437790904535,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,511]⟩] (HAppend.hAppend [⟨1,5034673938584,0,41433456662212,[(0, 4334242323)],[1,3,5,7,15,23,31,47,63,127,191,255,511]⟩] [⟨2,5034673938584,0,41433456662212,[(0, 4334242323)],[2,3,7,15,23,31,47,63,127,191,255,511]⟩])) (HAppend.hAppend [⟨3,5030339696261,0,41424788177566,[(2, 8668484646),(1, 8668484646)],[3,7,15,23,31,47,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5030339696261,0,41424788177566,[(1, 8668484646)],[5,7,15,23,31,47,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5026005453938,0,41411785450597,[(5, 13002726969),(3, 13002726969)],[7,15,23,31,47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5021671211615,0,41394448481305,[(7, 17336969292)],[15,31,47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5021671211615,0,41394448481305,[(7, 17336969292)],[23,31,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5017336969292,0,41372777269690,[(23, 21671211615),(15, 21671211615)],[31,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5017336969292,0,41372777269690,[(15, 21671211615)],[47,63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6255752726969,0,48803271815752,[(47, -7430494546062),(31, -7430494546062)],[63,127,191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,8668484646,0,5073682119491,[(63, 43729589696261)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,11251418484646,0,95015682119491,[(63, -34969660303739)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5004334242323,0,45039008180907,[(191, 49976673938584),(127, -39965326061416)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨14,0,0,0,[(255, 45039008180907)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255]⟩
def initial : Sparse.Cells := [(14, 18, 76082829550686),(13, 18, -734619317705640),(12, 9, -766507349300076),(11, 9, -58214099300076),(10, 9, -451780406566425),(9, 3, -128301985217289),(8, 6, -256603970434578),(7, 3, -128366998852134),(6, 3, -128366998852134),(5, 3, -128419009760010),(4, 1, -42819339313639),(3, 2, -85638678627278),(2, 1, -42828007798285),(1, 1, -42828007798285),(0, 1, -42832342040608)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07851

namespace NOTTKernel.R07851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07851
