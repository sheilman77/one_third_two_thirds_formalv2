import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨54000000000,540006922351206,[1,1,1,2,1,3,3,3,6,3,9,9,9,18,9,27],[[29316656477703600000,0,1,2],[1705929977034000000,0,7,8],[5371181203839750000000,11,1],[746344364951700000000,26,8,20,177],[7691501340000000,1,0],[7691501340000000,1,1],[7691501340000000,1,2],[7691501340000000,1,3],[7691501340000000,1,4],[7691501340000000,1,5],[7691501340000000,1,6],[7691501340000000,1,7],[7691501340000000,1,8],[1,33,1,1,5371181203839750000000],[1,34,1,1,209476066949750250000000],[1,33,3,1,5371181203839750000000],[1,34,3,0,2685590601919875000000],[1,33,5,1,5371181203839750000000],[1,34,5,0,5371181203839750000000],[1,33,7,1,10742362407679500000000],[1,34,7,0,3580787469226500000000],[1,33,15,1,10742362407679500000000],[1,34,15,0,3580787469226500000000],[1,33,23,1,10742362407679500000000],[1,34,23,0,3580787469226500000000],[1,33,31,1,21484724815359000000000],[1,34,31,0,3580787469226500000000],[1,33,47,1,10742362407679500000000],[1,34,47,0,3580787469226500000000],[1,33,63,1,32227087223038500000000],[1,34,63,0,3580787469226500000000],[1,33,127,1,32227087223038500000000],[1,34,127,0,3580787469226500000000],[1,33,191,1,32227087223038500000000],[1,34,191,0,3580787469226500000000],[1,33,255,1,64454174446077000000000],[1,34,255,0,3580787469226500000000],[1,33,383,1,32227087223038500000000],[1,34,383,0,3580787469226500000000],[1,33,511,1,96681261669115500000000],[1,34,511,0,3580787469226500000000]]⟩
def wire : List Int := ([9,1,-4364247227585,16,0,0,0,276552030560,0,0,1,1,1,276537787039,-3879186424996,1,0,14243521,2,1,1,276537787039,0,1,0,14243521,3,2,1,276523543518,49733159294,2,2,28487042,1,28487042,5,2,1,276523543518,99466318589,1,1,5429038945876,7,3,1,276509299997] ++ ([66310879059,2,5,42730563,3,42730563,15,4,1,276495056476,66310879059,1,7,56974084,23,4,1,276495056476,66310879059,1,7,56974084,31,5,1,276480812955,66310879059,2,23,71217605,15,71217605,47,5,1,276480812955,66310879059,1,15,71217605,63,6,1,276466569434,66310879059,2,47,85461126] ++ [31,85461126,127,7,1,276452325913,66310879059,1,63,99704647,191,7,1,276452325913,66310879059,1,63,99704647,255,8,1,276438082392,66310879059,2,191,113948168,127,113948168,383,8,1,14243521,66310879059,1,127,2527417617846,511,9,1,0,66310879059,2,383,128191689,255,2487942741528]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,383,511],16,511,-4364247227585,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,276552030560,0,2488455508284,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,383,511]⟩] (HAppend.hAppend [⟨1,276537787039,-3879186424996,2488441264763,[(0, 14243521)],[1,3,5,7,15,23,31,47,63,127,191,255,383,511]⟩] [⟨2,276537787039,0,2488441264763,[(0, 14243521)],[2,3,7,15,23,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,276523543518,49733159294,2488412777721,[(2, 28487042),(1, 28487042)],[3,7,15,23,31,47,63,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,276523543518,99466318589,2488412777721,[(1, 5429038945876)],[5,7,15,23,31,47,63,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,276509299997,66310879059,2488370047158,[(5, 42730563),(3, 42730563)],[7,15,23,31,47,63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,276495056476,66310879059,2488313073074,[(7, 56974084)],[15,31,47,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,276495056476,66310879059,2488313073074,[(7, 56974084)],[23,31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,276480812955,66310879059,2488241855469,[(23, 71217605),(15, 71217605)],[31,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,276480812955,66310879059,2488241855469,[(15, 71217605)],[47,63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,276466569434,66310879059,2488156394343,[(47, 85461126),(31, 85461126)],[63,127,191,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,276452325913,66310879059,2488056689696,[(63, 99704647)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,276452325913,66310879059,2488056689696,[(63, 99704647)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,276438082392,66310879059,2487942741528,[(191, 113948168),(127, 113948168)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨14,14243521,66310879059,128191689,[(127, 2527417617846)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,66310879059,0,[(383, 128191689),(255, 2487942741528)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,383]⟩
def initial : Sparse.Cells := [(15, 27, 360513521523),(14, 9, 355952167674),(13, 18, -44779561718856),(12, 9, -22390806392940),(11, 9, -22390806392940),(10, 9, -22391703734763),(9, 3, -7464157628299),(8, 6, -14928315256598),(7, 3, -7464371281114),(6, 3, -7464371281114),(5, 3, -7464542203366),(4, 1, 1164272280401),(3, 2, -8628942675456),(2, 1, -4364232984064),(1, 1, -8243419409060),(0, 1, -4364247227585)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[]⟩,⟨2,25,[]⟩,⟨3,10,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩]
def batchB009 : List Choice := [⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R07849

namespace NOTTKernel.R07849
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07849
