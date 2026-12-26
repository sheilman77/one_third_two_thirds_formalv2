import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037110686563,[],[[30611045348790000,7,6,7],[34694477325610000,7,7,8],[17347238662805000000,32,8,200,1849,9245,3],[41234096180000000,1,0],[41234096180000000,1,1],[41234096180000000,1,2],[41234096180000000,1,3],[41234096180000000,1,4],[41234096180000000,1,5],[41234096180000000,1,6],[41234096180000000,1,7],[41234096180000000,1,8]]⟩
def wire : List Int := (([9,7,-28690042850816,18,0,0,0,3506558419121,0,0,1,1,0,3502435009503,0,1,0,4123409618,2,1,0,3502435009503,0,1,0,4123409618,3,2,1,3498311599885,0,2,2,8246819236,1,8246819236,5,2,1,3498311599885,0,1,1,8246819236,7,3,1,3494188190267] ++ [0,2,5,12370228854,3,12370228854,15,4,1,4352396014578,0,1,7,-3432831297244,31,5,1,4348272604960,0,1,15,20617048090,63,6,1,5104986727487,0,1,31,-4540284735162,127,7,1,1278921250846,0,1,63,26782458336487,191,7,1,3830188886259,0,1,63,8923584888596,255,8]) ++ ([1,4123409618,0,2,191,30608523813128,127,10198382729824,271,5,1,4348272604960,0,1,15,20617048090,287,6,1,4344149195342,0,2,271,24740457708,31,24740457708,319,7,1,5100863317869,0,2,287,-5296998857689,63,28863867326,383,8,1,1274797841228,0,2,319,30608523813128,127,32987276944,447,8] ++ [1,3826065476641,0,2,319,10198382729824,191,32987276944,511,9,1,0,0,3,447,34434589289769,383,11473180571052,255,37110686562]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511],18,511,-28690042850816,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3506558419121,0,29090193226265,[],[0,1,2,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩] [⟨1,3502435009503,0,29086069816647,[(0, 4123409618)],[1,3,5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3502435009503,0,29086069816647,[(0, 4123409618)],[2,3,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩] [⟨3,3498311599885,0,29077822997411,[(2, 8246819236),(1, 8246819236)],[3,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3498311599885,0,29077822997411,[(1, 8246819236)],[5,7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3494188190267,0,29065452768557,[(5, 12370228854),(3, 12370228854)],[7,15,31,63,127,191,255,271,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4352396014578,0,32498284065801,[(7, -3432831297244)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4348272604960,0,32477667017711,[(15, 20617048090)],[31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5104986727487,0,37017951752873,[(31, -4540284735162)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨9,1278921250846,0,10235493416386,[(63, 26782458336487)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,3830188886259,0,30645634499690,[(63, 8923584888596)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,4123409618,0,37110686562,[(191, 30608523813128),(127, 10198382729824)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4348272604960,0,36809445984199,[(15, 20617048090)],[271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4344149195342,0,36784705526491,[(271, 24740457708),(31, 24740457708)],[287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5100863317869,0,42081704384180,[(287, -5296998857689),(63, 28863867326)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1274797841228,0,11473180571052,[(319, 30608523813128),(127, 32987276944)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,3826065476641,0,34434589289769,[(319, 10198382729824),(191, 32987276944)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 34434589289769),(383, 11473180571052),(255, 37110686562)],[511]⟩])))))).toArray,[3,5,7,15,31,63,127,191,255,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(17, 30, 148088421880218),(16, 12, -325063705850988),(15, 12, -87795815757579),(14, 9, -333865462783752),(13, 6, -192316657107324),(12, 3, -96232549926786),(11, 6, 9832041039561),(10, 3, -83082649466484),(9, 3, -29506029122811),(8, 3, -109853404132272),(7, 3, -96232549926786),(6, 3, -96294401071056),(5, 3, -85995907179324),(4, 1, -28677672621962),(3, 2, -57355345243924),(2, 1, -28685919441198),(1, 1, -28685919441198),(0, 1, -28690042850816)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10768

namespace NOTTKernel.R10768
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10768
