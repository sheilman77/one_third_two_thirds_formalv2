import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028477339785,[],[[50000000000000000,7,4,5],[2364141304348000000000,5,5,8],[13179293478260000000,32,8,200,1849,9245,3],[31641488650000000,1,0],[31641488650000000,1,1],[31641488650000000,1,2],[31641488650000000,1,3],[31641488650000000,1,4],[31641488650000000,1,5],[31641488650000000,1,6],[31641488650000000,1,7],[31641488650000000,1,8]]⟩
def wire : List Int := (([9,7,-21842379532364,23,0,0,0,2664336035437,0,0,1,1,0,2661171886572,0,1,0,3164148865,2,1,0,2661171886572,0,1,0,3164148865,3,2,1,2658007737707,0,2,2,6328297730,1,6328297730,5,2,1,2658007737707,0,1,1,6328297730,7,3,1,6261734893190] ++ [0,2,5,-10811181466449,3,-10811181466449,15,4,1,6258570744325,0,1,7,12656595460,31,5,1,12656595460,0,1,15,31229570744325,39,4,1,6530288135629,0,1,7,-1074212969756,47,5,1,6527123986764,0,2,39,15820744325,15,-1342766212195,63,6,1,281209837899,0,2,47,37475484893190]) ++ ([31,-1611319454634,95,6,1,9492446595,0,1,31,18984893190,127,7,1,278045689034,0,2,95,-1879872697073,63,22149042055,159,6,1,9492446595,0,1,31,18984893190,191,7,1,278045689034,0,2,159,-1879872697073,63,22149042055,223,7,1,6328297730,0,2,159,22149042055,95,22149042055] ++ ([255,8,1,274881540169,0,3,223,-2148425939512,191,25313190920,127,25313190920,295,5,1,6255406595460,0,1,39,1374407700845,303,6,1,6252242446595,0,2,295,18984893190,47,1649289241014,319,7,1,6328297730,0,2,303,43721399042055,63,1924170781183,383,8,1,3164148865,0,2,319,25313190920] ++ [127,2199052321352,447,8,1,3164148865,0,2,319,25313190920,191,2199052321352,511,9,1,0,0,3,447,28477339785,383,28477339785,255,2473933861521])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511],23,511,-21842379532364,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2664336035437,0,20807180177185,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩] [⟨1,2661171886572,0,20804016028320,[(0, 3164148865)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2661171886572,0,20804016028320,[(0, 3164148865)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,2658007737707,0,20797687730590,[(2, 6328297730),(1, 6328297730)],[3,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2658007737707,0,20797687730590,[(1, 6328297730)],[5,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6261734893190,0,31608869197039,[(5, -10811181466449),(3, -10811181466449)],[7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6258570744325,0,31596212601579,[(7, 12656595460)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,12656595460,0,366641857254,[(15, 31229570744325)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6530288135629,0,39469266949403,[(7, -1074212969756)],[39,47,63,127,191,255,295,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6527123986764,0,39453446205078,[(39, 15820744325),(15, -1342766212195)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,281209837899,0,1977961311888,[(47, 37475484893190),(31, -1611319454634)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,9492446595,0,347656964064,[(31, 18984893190)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,278045689034,0,2227529661137,[(95, -1879872697073),(63, 22149042055)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,9492446595,0,347656964064,[(31, 18984893190)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,278045689034,0,2227529661137,[(159, -1879872697073),(63, 22149042055)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6328297730,0,325507922009,[(159, 22149042055),(95, 22149042055)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,274881540169,0,2473933861521,[(223, -2148425939512),(191, 25313190920),(127, 25313190920)],[255,511]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6255406595460,0,43794174465950,[(39, 1374407700845)],[295,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6252242446595,0,43775189572760,[(295, 18984893190),(47, 1649289241014)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6328297730,0,53790530705,[(303, 43721399042055),(63, 1924170781183)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,3164148865,0,28477339785,[(319, 25313190920),(127, 2199052321352)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,3164148865,0,28477339785,[(319, 25313190920),(191, 2199052321352)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 28477339785),(383, 28477339785),(255, 2473933861521)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,295,303,319,383,447]⟩
def initial : Sparse.Cells := [(22, 90, 388916144990370),(21, 30, 163523720890200),(20, 30, 163523720890200),(19, 18, 133484790749736),(18, 9, -290108848177539),(17, 3, -97031621463387),(16, 30, -14057953022760),(15, 6, -8164243663128),(14, 12, 3194664847680),(13, 3, -4148568957729),(12, 12, 3194664847680),(11, 3, -4148568957729),(10, 9, 12783510518133),(9, 6, -203029916839806),(8, 3, -101154844565922),(7, 3, -4205523637299),(6, 3, -97894235870274),(5, 3, -97932205656654),(4, 1, -21832887085769),(3, 2, -43665774171538),(2, 1, -21839215383499),(1, 1, -21839215383499),(0, 1, -21842379532364)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,20,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10535

namespace NOTTKernel.R10535
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10535
