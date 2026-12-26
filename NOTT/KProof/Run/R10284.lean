import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008768175669,[],[[20988238330440000,7,5,6],[266090989994600000,4,6,7],[25824578011570000,7,7,8],[265780846585300000,6,8],[9742417410000000,1,0],[9742417410000000,1,1],[9742417410000000,1,2],[9742417410000000,1,3],[9742417410000000,1,4],[9742417410000000,1,5],[9742417410000000,1,6],[9742417410000000,1,7],[9742417410000000,1,8]]⟩
def wire : List Int := ((([9,7,-25404532804348,34,0,0,0,2666576641519,0,0,1,1,0,2665602399778,0,1,0,974241741,2,1,0,2665602399778,0,1,0,974241741,3,2,1,3553674231839,0,2,2,-1776143664122,1,-1776143664122,5,2,1,2664628158037,0,1,1,1948483482,7,3,1,3552699990098] ++ [0,2,5,-2664215496183,3,2922725223,15,4,1,4267102652777,0,1,7,-2857610650716,23,4,1,3551725748357,0,1,7,3896966964,31,5,1,4459842651753,0,2,23,-4540584516980,15,-963699994880,47,5,1,1645641914289,0,1,15,13107303692440,63,6,1,1838381913265,0,2,47,-1156439993856]) ++ ([31,15728764430928,79,5,1,3510328103418,0,1,15,3783872746795,95,6,1,3703068102394,0,2,79,-1156439993856,31,4540647296154,111,6,1,888867364930,0,2,79,15728764430928,47,4540647296154,127,7,1,1081607363906,0,3,111,-1349179992832,95,18350225169416,63,5297421845513,159,6,1,3701736381608,0,1] ++ [31,4548637620870,191,7,1,1080275643120,0,2,159,18350225169416,63,5306743891015,223,7,1,2944961832249,0,2,159,5297421845513,95,5306743891015,255,8,1,323501093761,0,3,223,20971685907904,191,6054196394872,127,6064850161160,259,3,1,3230173138078,0,1,3,970503281283,263,4,1,3229198896337,0,2])) ++ (([259,3896966964,7,1294004375044,271,5,1,3943601559016,0,2,263,-3572013313395,15,1617505468805,279,5,1,3228224654596,0,2,263,4871208705,23,1617505468805,287,6,1,4136341557992,0,3,279,-5448701420376,271,-1156439993856,31,1941006562566,303,6,1,1322140820528,0,2,271,15728764430928,47,1941006562566,319,7] ++ [1,1514880819504,0,3,303,-1349179992832,287,18350225169416,63,2264507656327,335,6,1,3186827009657,0,2,271,4540647296154,79,1941006562566,351,7,1,3379567008633,0,3,335,-1349179992832,287,5297421845513,95,2264507656327,367,7,1,565366271169,0,3,335,18350225169416,303,5297421845513,111,2264507656327,383,8,1,758106270145]) ++ ([0,4,367,-1541919991808,351,20971685907904,319,6054196394872,127,2588008750088,415,7,1,3378235287847,0,2,287,5306743891015,159,2264507656327,447,8,1,756774549359,0,3,415,20971685907904,319,6064850161160,191,2588008750088,479,8,1,2621460738488,0,3,415,6054196394872,351,6064850161160,223,2588008750088,511,9,1,0] ++ [0,4,479,23593146646392,447,6810970944231,383,6822956431305,255,2911509843849])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479,511],34,511,-25404532804348,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2666576641519,0,19674591662742,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨1,2665602399778,0,19673617421001,[(0, 974241741)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,2665602399778,0,20562663494803,[(0, 974241741)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨3,3553674231839,0,22338807158925,[(2, -1776143664122),(1, -1776143664122)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2664628158037,0,19671668937519,[(1, 1948483482)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3552699990098,0,22335884433702,[(5, -2664215496183),(3, 2922725223)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4267102652777,0,25193495084418,[(7, -2857610650716)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3551725748357,0,25460630043684,[(7, 3896966964)],[23,31,63,95,127,159,191,223,255,279,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4459842651753,0,30001214560664,[(23, -4540584516980),(15, -963699994880)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1645641914289,0,12086191391978,[(15, 13107303692440)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1838381913265,0,14272450129736,[(47, -1156439993856),(31, 15728764430928)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3510328103418,0,23274308526752,[(15, 3783872746795)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3703068102394,0,27326585174425,[(79, -1156439993856),(31, 4540647296154)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,888867364930,0,7545544095824,[(79, 15728764430928),(47, 4540647296154)],[111,127,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1081607363906,0,8976360005009,[(111, -1349179992832),(95, 18350225169416),(63, 5297421845513)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3701736381608,0,27315931408137,[(31, 4548637620870)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1080275643120,0,8965706238721,[(159, 18350225169416),(63, 5306743891015)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,2944961832249,0,23883195751753,[(159, 5297421845513),(95, 5306743891015)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,323501093761,0,2911509843849,[(223, 20971685907904),(191, 6054196394872),(127, 6064850161160)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3230173138078,0,22739106369507,[(3, 970503281283)],[259,263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3229198896337,0,22735209402543,[(259, 3896966964),(7, 1294004375044)],[263,271,279,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3943601559016,0,26307222715938,[(263, -3572013313395),(15, 1617505468805)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3228224654596,0,25777344854431,[(263, 4871208705),(23, 1617505468805)],[279,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4136341557992,0,31226046274807,[(279, -5448701420376),(271, -1156439993856),(31, 1941006562566)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1322140820528,0,10578458285010,[(271, 15728764430928),(47, 1941006562566)],[303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1514880819504,0,12875821105391,[(303, -1349179992832),(287, 18350225169416),(63, 2264507656327)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3186827009657,0,23631261608913,[(271, 4540647296154),(79, 1941006562566)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3379567008633,0,27794642339209,[(335, -1349179992832),(287, 5297421845513),(95, 2264507656327)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,565366271169,0,5281036439497,[(335, 18350225169416),(303, 5297421845513),(111, 2264507656327)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,758106270145,0,6822956431305,[(367, -1541919991808),(351, 20971685907904),(319, 6054196394872),(127, 2588008750088)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3378235287847,0,27782656852135,[(287, 5306743891015),(159, 2264507656327)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,756774549359,0,6810970944231,[(415, 20971685907904),(319, 6064850161160),(191, 2588008750088)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,2621460738488,0,23593146646392,[(415, 6054196394872),(351, 6064850161160),(223, 2588008750088)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 23593146646392),(447, 6810970944231),(383, 6822956431305),(255, 2911509843849)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,259,263,271,279,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(33, 360, 304188199131274),(32, 85, -1643283559392725),(31, 85, -552442138752260),(30, 28, -706819920898720),(29, 136, -974003611606564),(28, 28, -224196560213343),(27, 42, -1070670465406215),(26, 11, -272440142334333),(25, 42, -570934566719643),(24, 11, -154964912419206),(23, 22, -674534394420756),(22, 8, -208478796637640),(21, 8, -234947742101180),(20, 5, -130947975410152),(19, 2, -52418397890892),(18, 54, -195576092545458),(17, 15, -328854510164246),(16, 15, -155438694575249),(15, 6, -162620938018256),(14, 24, -262227526215443),(13, 6, -70502668561985),(12, 9, -245778798238203),(11, 3, -79640598290083),(10, 9, -150679802592624),(9, 3, -51670305453148),(8, 6, -189912763743476),(7, 3, -82407693677428),(6, 3, -90992216530468),(5, 3, -82419384578320),(4, 1, -25401610079125),(3, 2, -54359404453458),(2, 1, -25403558562607),(1, 1, -25403558562607),(0, 1, -25404532804348)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,22,[7,10,16,17]⟩,⟨63,5,[4]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,12,[1,4,8,9]⟩]
def batchB011 : List Choice := [⟨127,3,[2]⟩,⟨159,0,[]⟩,⟨191,3,[2]⟩,⟨223,0,[]⟩,⟨255,2,[1]⟩,⟨259,6,[]⟩,⟨263,5,[]⟩,⟨271,4,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,4,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,0,[]⟩,⟨367,2,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R10284

namespace NOTTKernel.R10284
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10284
