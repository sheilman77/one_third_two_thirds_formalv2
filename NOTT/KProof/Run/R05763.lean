import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,31,7],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003904640243,[],[[104303652426600000,0,4,5],[445475489741900000,0,5,6],[328968869230100000,0,6,7],[5945019903400000,4,6,7],[5456387976450000,7,7,8],[607430889334000000,27,9418],[4338489160000000,1,0],[4338489160000000,1,1],[4338489160000000,1,2],[4338489160000000,1,3],[4338489160000000,1,4],[4338489160000000,1,5],[4338489160000000,1,6],[4338489160000000,1,7],[4338489160000000,1,8]]⟩
def wire : List Int := ((([9,6,-8359443442352,40,0,0,0,611335529576,-3644585336004,0,1,1,0,610901680660,-3644585336004,1,0,433848916,2,1,1,610901680660,0,1,0,433848916,3,2,1,610467831744,0,2,2,867697832,1,867697832,5,2,1,610467831744,-3644585336004,1,1,867697832,7,3,1,745652505983] ++ [0,2,5,-405554022717,3,-405554022717,9,2,1,610467831744,-3644585336004,1,1,867697832,11,3,1,610033982828,0,2,9,1301546748,3,1301546748,13,3,1,610033982828,-3644585336004,2,9,1301546748,5,1301546748,15,4,1,749546631557,0,3,13,-558050594916,11,-558050594916,7,-15576502296,23,4]) ++ ([1,745218657067,0,1,7,1735395664,31,5,1,753440757131,0,2,23,-41110500320,15,-19470627870,39,4,1,745218657067,0,1,7,1044771919930,47,5,1,749112782641,0,2,39,-19470627870,15,1045205768846,55,5,1,744784808151,0,2,39,2169244580,23,2169244580,63,6,1,753006908215] ++ [0,3,55,-49332600384,47,-23364753444,31,2603093496,79,5,1,685334609118,0,1,15,4775815009614,95,6,1,689228734692,0,2,79,-23364753444,31,4840027032053,111,6,1,684900760202,0,2,79,1045639617762,47,385272134634,127,7,1,688794885776,0,3,111,-27258879018,95,3036942412,63,449484157073])) ++ (([159,6,1,126871811960,0,1,31,7049102363327,191,7,1,126437963044,0,2,159,3036942412,63,7675671308498,223,7,1,62659789521,0,2,159,4904239054492,95,4385982616197,255,8,1,62225940605,0,3,223,3470791328,191,513696179512,127,5012551561368,263,4,1,683426565378,0,1,7,248903762420] ++ [271,5,1,687320690952,0,2,263,-19470627870,15,311129703025,279,5,1,682992716462,0,2,263,2169244580,23,311129703025,287,6,1,691214816526,0,3,279,-49332600384,271,-23364753444,31,373355643630,295,5,1,682992716462,0,2,263,1045205768846,39,311129703025,303,6,1,686886842036,0,3]) ++ ([295,-23364753444,271,1045639617762,47,373355643630,311,6,1,682558867546,0,3,295,2603093496,279,2603093496,55,373355643630,319,7,1,690780967610,0,4,311,-57554700448,303,-27258879018,287,3036942412,63,435581584235,335,6,1,623108668513,0,2,271,4840027032053,79,373355643630,351,7,1,627002794087,0,3] ++ ([335,-27258879018,287,4904239054492,95,435581584235,367,7,1,622674819597,0,3,335,1046073466678,303,449484157073,111,435581584235,383,8,1,626568945171,0,4,367,-31153004592,351,3470791328,319,513696179512,127,497807524840,415,7,1,64645871355,0,2,287,7675671308498,159,435581584235,447,8,1,64212022439,0,3] ++ [415,3470791328,319,8302240253669,191,497807524840,479,8,1,433848916,0,3,415,4968451076931,351,5012551561368,223,497807524840,511,9,1,0,0,4,479,3904640244,447,577908201951,383,5639120506539,255,560033465445]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511],40,511,-8359443442352,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,611335529576,-3644585336004,5449754148092,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩] [⟨1,610901680660,-3644585336004,5449320299176,[(0, 433848916)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,610901680660,0,5449320299176,[(0, 433848916)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩] [⟨3,610467831744,0,5448452601344,[(2, 867697832),(1, 867697832)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,610467831744,-3644585336004,5448452601344,[(1, 867697832)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,745652505983,0,5976641223746,[(5, -405554022717),(3, -405554022717)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,610467831744,-3644585336004,5448452601344,[(1, 867697832)],[9,11,13,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,610033982828,0,5447151054596,[(9, 1301546748),(3, 1301546748)],[11,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,610033982828,-3644585336004,5447151054596,[(9, 1301546748),(5, 1301546748)],[13,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,749546631557,0,6005201649512,[(13, -558050594916),(11, -558050594916),(7, -15576502296)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,745218657067,0,5974905828082,[(7, 1735395664)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,753440757131,0,6024672277382,[(23, -41110500320),(15, -19470627870)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,745218657067,0,5911127654559,[(7, 1044771919930)],[39,47,55,63,111,127,191,255,295,303,311,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,749112782641,0,5930598282429,[(39, -19470627870),(15, 1045205768846)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,744784808151,0,5972736583502,[(39, 2169244580),(23, 2169244580)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,753006908215,0,6022069183886,[(55, -49332600384),(47, -23364753444),(31, 2603093496)],[63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,685334609118,0,4864330027837,[(15, 4775815009614)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,689228734692,0,4887694781281,[(79, -23364753444),(31, 4840027032053)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,684900760202,0,5545326147795,[(79, 1045639617762),(47, 385272134634)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,688794885776,0,5572585026813,[(111, -27258879018),(95, 3036942412),(63, 449484157073)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,126871811960,0,1016960577514,[(31, 7049102363327)],[159,191,223,255,415,447,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,126437963044,0,1073729644957,[(159, 3036942412),(63, 7675671308498)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,62659789521,0,501712165084,[(159, 4904239054492),(95, 4385982616197)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,62225940605,0,560033465445,[(223, 3470791328),(191, 513696179512),(127, 5012551561368)],[255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨24,683426565378,0,6100034323679,[(7, 248903762420)],[263,271,279,287,295,303,311,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,687320690952,0,6132488875019,[(263, -19470627870),(15, 311129703025)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,682992716462,0,6097865079099,[(263, 2169244580),(23, 311129703025)],[279,287,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,691214816526,0,6155853628463,[(279, -49332600384),(271, -23364753444),(31, 373355643630)],[287,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,682992716462,0,6034086905576,[(263, 1045205768846),(39, 311129703025)],[295,303,311,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨29,686886842036,0,6057451659020,[(295, -23364753444),(271, 1045639617762),(47, 373355643630)],[303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,682558867546,0,6095261985603,[(295, 2603093496),(279, 2603093496),(55, 373355643630)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,690780967610,0,6152816686051,[(311, -57554700448),(303, -27258879018),(287, 3036942412),(63, 435581584235)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,623108668513,0,4989197322594,[(271, 4840027032053),(79, 373355643630)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨33,627002794087,0,5016456201612,[(335, -27258879018),(287, 4904239054492),(95, 435581584235)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,622674819597,0,5607967501947,[(335, 1046073466678),(303, 449484157073),(111, 435581584235)],[367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,626568945171,0,5639120506539,[(367, -31153004592),(351, 3470791328),(319, 513696179512),(127, 497807524840)],[383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,64645871355,0,581378993279,[(287, 7675671308498),(159, 435581584235)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,64212022439,0,577908201951,[(415, 3470791328),(319, 8302240253669),(191, 497807524840)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,433848916,0,3904640244,[(415, 4968451076931),(351, 5012551561368),(223, 497807524840)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(479, 3904640244),(447, 577908201951),(383, 5639120506539),(255, 560033465445)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,263,271,279,287,295,303,311,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(39, 750, 376216982042663),(38, 135, 299281953960544),(37, 180, -24060993858420),(36, 39, -39066659795019),(35, 300, -1719823682223960),(34, 66, -344591296043229),(33, 66, -241397159620014),(32, 19, -70504632110000),(31, 102, -813190701457938),(30, 18, -142680770352054),(29, 28, -208955215109165),(28, 6, -44632142047263),(27, 28, -238839729783543),(26, 6, -50890361192859),(25, 11, -94026022707824),(24, 3, -25544376467703),(23, 135, -51071568416396),(22, 30, 40213552579780),(21, 39, -38181992810253),(20, 11, -19937124076005),(19, 66, -404069805977019),(18, 19, -105868451189455),(17, 19, -77129622651370),(16, 8, -32705751903799),(15, 28, -233197071738724),(14, 6, -49429638095664),(13, 11, -85765809708726),(12, 3, -23156771995173),(11, 11, -97477250072602),(10, 3, -26285881567971),(9, 8, -70912271980711),(8, 2, -24002851369720),(7, 3, -25070521046568),(6, 1, -12002727231608),(5, 3, -26291087754963),(4, 1, -12002727231608),(3, 2, -16716283791208),(2, 1, -8359009593436),(1, 1, -12003594929440),(0, 1, -12004028778356)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,95,[]⟩]
def batchB003 : List Choice := [⟨7,29,[]⟩]
def batchB004 : List Choice := [⟨9,88,[]⟩]
def batchB005 : List Choice := [⟨11,23,[]⟩,⟨13,30,[]⟩,⟨15,13,[]⟩,⟨23,11,[]⟩,⟨31,6,[]⟩]
def batchB010 : List Choice := [⟨39,10,[]⟩,⟨47,6,[]⟩,⟨55,6,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,8,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨263,8,[]⟩,⟨271,4,[]⟩,⟨279,4,[]⟩,⟨287,3,[]⟩,⟨295,4,[]⟩,⟨303,2,[]⟩,⟨311,2,[]⟩,⟨319,1,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,1,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB010)))⟩
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB010)))
end NOTTKernel.R05763

namespace NOTTKernel.R05763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,31,7],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05763
