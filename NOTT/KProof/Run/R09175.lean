import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027269307828,[],[[48453644641890000,7,5,6],[51546355358110000000,32,8,100,997,9970,5],[30299230920000000,1,0],[30299230920000000,1,1],[30299230920000000,1,2],[30299230920000000,1,3],[30299230920000000,1,4],[30299230920000000,1,5],[30299230920000000,1,6],[30299230920000000,1,7],[30299230920000000,1,8]]⟩
def wire : List Int := (([9,7,-49950915928605,26,0,0,0,5181904843638,0,0,1,1,0,5178874920546,0,1,0,3029923092,2,1,0,5178874920546,0,1,0,3029923092,3,2,1,5175844997454,0,2,2,6059846184,1,6059846184,5,2,1,5175844997454,0,1,1,6059846184,7,3,1,5172815074362] ++ ([0,2,5,9089769276,3,9089769276,11,3,1,6377130411937,0,1,3,-3603856243449,15,4,1,6374100488845,0,2,11,12119692368,7,-4805141657932,21,3,1,5172815074362,0,1,5,9089769276,23,4,1,5169785151270,0,2,21,12119692368,7,12119692368,31,5,1,6371070565753,0,2] ++ [23,-6006427072415,15,15149615460,47,5,1,321390763990,0,1,15,30263548624275,63,6,1,318360840898,0,2,47,18179538552,31,36316258349130,75,4,1,11219464953034,0,1,11,-19369338164388,79,5,1,11216435029942,0,2,75,15149615460,15,-24211672705485,95,6,1,11213405106850,0,2,79,18179538552])) ++ ([31,-29054007246582,111,6,1,5163725305087,0,2,79,36316258349130,47,-29054007246582,127,7,1,5160695381995,0,3,111,21209461644,95,42368968073985,63,-33896341787679,149,4,1,5169785151270,0,1,21,12119692368,151,5,1,5166755228178,0,2,149,15149615460,23,15149615460,159,6,1,6368040642661,0,2] ++ ([151,-7207712486898,31,18179538552,191,7,1,315330917806,0,2,159,42368968073985,63,21209461644,223,7,1,11210375183758,0,2,159,-33896341787679,95,21209461644,255,8,1,5157665458903,0,3,223,48421677798840,191,-38738676328776,127,24239384736,479,8,1,6052709724855,0,1,223,41261323671224,511,9,1,0] ++ [0,2,479,54474387523695,255,46418989130127])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,479,511],26,511,-49950915928605,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5181904843638,0,33196288306442,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨1,5178874920546,0,33193258383350,[(0, 3029923092)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,479,511]⟩] [⟨2,5178874920546,0,33193258383350,[(0, 3029923092)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend [⟨3,5175844997454,0,33187198537166,[(2, 6059846184),(1, 6059846184)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5175844997454,0,33187198537166,[(1, 6059846184)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5172815074362,0,33178108767890,[(5, 9089769276),(3, 9089769276)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6377130411937,0,37995370118190,[(3, -3603856243449)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6374100488845,0,37983250425822,[(11, 12119692368),(7, -4805141657932)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5172815074362,0,38023473232078,[(5, 9089769276)],[21,23,31,63,95,127,149,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5169785151270,0,38011353539710,[(21, 12119692368),(7, 12119692368)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6371070565753,0,44017780612125,[(23, -6006427072415),(15, 15149615460)],[31,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,321390763990,0,7719701801547,[(15, 30263548624275)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,318360840898,0,7701522262995,[(47, 18179538552),(31, 36316258349130)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,11219464953034,0,82795845941097,[(11, -19369338164388)],[75,79,95,111,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,11216435029942,0,82780696325637,[(75, 15149615460),(15, -24211672705485)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨15,11213405106850,0,88812196588848,[(79, 18179538552),(31, -29054007246582)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5163725305087,0,46464437976507,[(79, 36316258349130),(47, -29054007246582)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5160695381995,0,46443228514863,[(111, 21209461644),(95, 42368968073985),(63, -33896341787679)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,5169785151270,0,42856718003898,[(21, 12119692368)],[149,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5166755228178,0,42841568388438,[(149, 15149615460),(23, 15149615460)],[151,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6368040642661,0,50049280875336,[(151, -7207712486898),(31, 18179538552)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,315330917806,0,7680312801351,[(159, 42368968073985),(63, 21209461644)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,11210375183758,0,94840666928967,[(159, -33896341787679),(95, 21209461644)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5157665458903,0,46418989130127,[(223, 48421677798840),(191, -38738676328776),(127, 24239384736)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨24,6052709724855,0,54474387523695,[(223, 41261323671224)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 54474387523695),(255, 46418989130127)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(25, 130, 382393480372187),(24, 30, -1311096052083865),(23, 100, -4582641006267498),(22, 30, -2548935762220585),(21, 28, -474791963244061),(20, 14, -780315468566522),(19, 5, -249527335411125),(18, 1, -49920616697685),(17, 42, -1927898731721236),(16, 12, -549158109228012),(15, 16, -1294410860012861),(14, 7, -538138864995612),(13, 2, -145830041134332),(12, 14, -287938980176345),(11, 5, -119963016443400),(10, 9, -494913186567875),(9, 4, -199682466790740),(8, 1, -49932736390053),(7, 5, -271280759564775),(6, 2, -107091364805556),(5, 3, -149798209170159),(4, 1, -49941826159329),(3, 2, -99883652318658),(2, 1, -49947886005513),(1, 1, -49947886005513),(0, 1, -49950915928605)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,69,[]⟩]
def batchB001 : List Choice := [⟨5,55,[]⟩,⟨7,39,[]⟩]
def batchB003 : List Choice := [⟨11,40,[]⟩,⟨15,27,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,13,[]⟩,⟨63,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,4,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R09175

namespace NOTTKernel.R09175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09175
