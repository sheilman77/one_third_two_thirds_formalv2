import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002802726964,[],[[727105269142400000,0,3,4],[148851671376900000,0,7,8],[6202152974040000,7,3,4],[3101076487020000000,32,8,200,1849,9245,3],[3114141070000000,1,0],[3114141070000000,1,1],[3114141070000000,1,2],[3114141070000000,1,3],[3114141070000000,1,4],[3114141070000000,1,5],[3114141070000000,1,6],[3114141070000000,1,7],[3114141070000000,1,8]]⟩
def wire : List Int := (([9,7,-8468159362171,18,0,0,0,623018024366,0,0,1,1,0,622706610259,0,1,0,311414107,2,1,0,622706610259,0,1,0,311414107,3,2,1,622395196152,0,2,2,622828214,1,622828214,5,2,1,622395196152,0,1,1,622828214,7,3,1,776238294215] ++ [0,2,5,-461529294189,3,-461529294189,15,4,1,1557070535,0,1,7,3098724894720,23,4,1,1396142177512,0,1,7,4791437158236,31,5,1,621460953832,0,2,23,3873406118400,15,-3099519416485,47,5,1,1245656428,0,1,15,1557070535,63,6,1,621149539725,0,2,47,-3719423299782]) ++ ([31,1868484642,95,6,1,621149539725,0,1,31,1868484642,127,7,1,620838125618,0,2,95,2179898749,63,2179898749,191,7,1,620838125618,0,1,63,2179898749,255,8,1,620526711511,0,2,191,2491312856,127,2491312856,351,7,1,622828214,0,1,95,5832203694346,383,8] ++ [1,311414107,0,2,351,2491312856,127,6452730405857,511,9,1,0,0,2,383,2802726963,255,5584740403599]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511],18,511,-8468159362171,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,623018024366,0,4509675228809,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨1,622706610259,0,4509363814702,[(0, 311414107)],[1,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,622706610259,0,4509363814702,[(0, 311414107)],[2,3,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨3,622395196152,0,4508740986488,[(2, 622828214),(1, 622828214)],[3,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,622395196152,0,4508740986488,[(1, 622828214)],[5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,776238294215,0,4970270280677,[(5, -461529294189),(3, -461529294189)],[7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1557070535,0,1871545385957,[(7, 3098724894720)],[15,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1396142177512,0,9464686218246,[(7, 4791437158236)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,621460953832,0,5591280099846,[(23, 3873406118400),(15, -3099519416485)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1245656428,0,1869988315422,[(15, 1557070535)],[47,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,621149539725,0,5589411615204,[(47, -3719423299782),(31, 1868484642)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,621149539725,0,5589411615204,[(31, 1868484642)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,620838125618,0,5587231716455,[(95, 2179898749),(63, 2179898749)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,620838125618,0,5587231716455,[(63, 2179898749)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,620526711511,0,5584740403599,[(191, 2491312856),(127, 2491312856)],[255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,622828214,0,5294039819,[(95, 5832203694346)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,311414107,0,2802726963,[(351, 2491312856),(127, 6452730405857)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 2802726963),(255, 5584740403599)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(17, 45, 14690483035713),(16, 21, 20480629431297),(15, 6, 7424052854307),(14, 24, -139882773348183),(13, 9, -56193237468726),(12, 15, -83749327388001),(11, 6, -27569169311769),(10, 9, -56212856557467),(9, 3, -17485417346352),(8, 6, -27580380219621),(7, 3, -12411951767409),(6, 3, -17490088557957),(5, 3, -26786263242117),(4, 1, -8467225119850),(3, 2, -16934450239700),(2, 1, -8467847948064),(1, 1, -8467847948064),(0, 1, -8468159362171)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,39,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨15,22,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10400

namespace NOTTKernel.R10400
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10400
