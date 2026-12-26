import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004773924729,[],[[395253203853400000,0,7,8],[16725975168390000,7,6,7],[155909537363800000,4,7,8],[140788753549450000000,26,8,20,177],[5304360810000000,1,0],[5304360810000000,1,1],[5304360810000000,1,2],[5304360810000000,1,3],[5304360810000000,1,4],[5304360810000000,1,5],[5304360810000000,1,6],[5304360810000000,1,7],[5304360810000000,1,8]]⟩
def wire : List Int := (([9,4,-25105373437250,28,0,0,0,2820548995715,0,0,1,1,1,2820018559634,0,1,0,530436081,2,1,1,2820018559634,0,1,0,530436081,3,2,1,2819488123553,0,2,2,1060872162,1,1060872162,5,2,1,2819488123553,0,1,1,1060872162,7,3,1,2818957687472] ++ ([0,2,5,1591308243,3,1591308243,9,2,1,2819488123553,0,1,1,1060872162,11,3,1,2818957687472,0,2,9,1591308243,3,1591308243,13,3,1,2818957687472,0,2,9,1591308243,5,1591308243,15,4,1,2818427251391,0,3,13,2121744324,11,2121744324,7,2121744324,23,4] ++ [1,3347653507403,0,1,7,-2114783279724,31,5,1,3347123071322,0,2,23,2652180405,15,-2643479099655,39,4,1,2818427251391,0,1,7,2121744324,47,5,1,2817896815310,0,2,39,2652180405,15,2652180405,55,5,1,3347123071322,0,2,39,-2643479099655,23,2652180405,63,6,1,3460094778442])) ++ ([0,3,55,-677830242720,47,-3853187778792,31,-677830242720,95,6,1,1258271005592,0,1,31,12533112394380,127,7,1,1371242712712,0,2,95,-790801949840,63,14621964460110,151,5,1,3347123071323,0,1,23,2652180400,159,6,1,3346592635242,0,2,151,3182616486,31,3182616480,183,6,1,3346592635242] ++ ([0,2,151,3182616486,55,3182616480,191,7,1,3459564342362,0,3,183,-790801949840,159,-790801949840,63,3713052560,223,7,1,1257740569512,0,2,159,14621964460110,95,3713052560,255,8,1,1370712276632,0,3,223,-903773656960,191,16710816525840,127,4243488640,319,7,1,2089382501810,0,1,63,13547517974958] ++ [383,8,1,530436080,0,2,319,16710816525840,127,14918230251590,447,8,1,2088852065730,0,2,319,4243488640,191,10965698213056,511,9,1,0,0,3,447,18799668591570,383,4773924720,255,12336410489688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511],28,511,-25105373437250,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2820548995715,0,21331287540823,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩] (HAppend.hAppend [⟨1,2820018559634,0,21330757104742,[(0, 530436081)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩] [⟨2,2820018559634,0,21330757104742,[(0, 530436081)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,2819488123553,0,21329696232580,[(2, 1060872162),(1, 1060872162)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2819488123553,0,21329696232580,[(1, 1060872162)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2818957687472,0,21328104924337,[(5, 1591308243),(3, 1591308243)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2819488123553,0,21329696232580,[(1, 1060872162)],[9,11,13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2818957687472,0,21328104924337,[(9, 1591308243),(3, 1591308243)],[11,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2818957687472,0,21328104924337,[(9, 1591308243),(5, 1591308243)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2818427251391,0,21325983180013,[(13, 2121744324),(11, 2121744324),(7, 2121744324)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3347653507403,0,23972114460073,[(7, -2114783279724)],[23,31,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3347123071322,0,23969462279668,[(23, 2652180405),(15, -2643479099655)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2818427251391,0,23112082840051,[(7, 2121744324)],[39,47,55,63,127,183,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2817896815310,0,23109430659646,[(39, 2652180405),(15, 2652180405)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3347123071322,0,26284788195718,[(39, -2643479099655),(23, 2652180405)],[55,63,127,183,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3460094778442,0,26962618438438,[(55, -677830242720),(47, -3853187778792),(31, -677830242720)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨16,1258271005592,0,11436349885288,[(31, 12533112394380)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,1371242712712,0,12340653978328,[(95, -790801949840),(63, 14621964460110)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,3347123071323,0,26057783909324,[(23, 2652180400)],[151,159,183,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3346592635242,0,26054601292838,[(151, 3182616486),(31, 3182616480)],[159,191,223,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,3346592635242,0,28256425065688,[(151, 3182616486),(55, 3182616480)],[183,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3459564342362,0,29047227015528,[(183, -790801949840),(159, -790801949840),(63, 3713052560)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1257740569512,0,11432636832728,[(159, 14621964460110),(95, 3713052560)],[223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1370712276632,0,12336410489688,[(223, -903773656960),(191, 16710816525840),(127, 4243488640)],[255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2089382501810,0,16715590450560,[(63, 13547517974958)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,530436080,0,4773924720,[(319, 16710816525840),(127, 14918230251590)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,2088852065730,0,18799668591570,[(319, 4243488640),(191, 10965698213056)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 18799668591570),(383, 4773924720),(255, 12336410489688)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(27, 261, 135364852845952),(26, 79, -1307951696340795),(25, 67, 67143960424605),(24, 28, -419114223708056),(23, 115, -1528008289242248),(22, 25, -346168529109664),(21, 51, -1448206899180515),(20, 9, -246487932500460),(19, 14, -385189760298535),(18, 3, -81642965760264),(17, 39, -563455658402869),(16, 11, -165727114830829),(15, 28, -798444727006880),(14, 6, -164873610288534),(13, 11, -276071585856385),(12, 3, -75300207229320),(11, 11, -303591351169009),(10, 3, -81650922301464),(9, 8, -200800552611520),(8, 2, -50204381641528),(7, 3, -75306572462292),(6, 1, -25103782129007),(5, 3, -75306572462292),(4, 1, -25103782129007),(3, 2, -50207564258014),(2, 1, -25104843001169),(1, 1, -25104843001169),(0, 1, -25105373437250)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,5,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩]
def batchB019 : List Choice := [⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB019)⟩
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB019)
end NOTTKernel.R01187

namespace NOTTKernel.R01187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01187
