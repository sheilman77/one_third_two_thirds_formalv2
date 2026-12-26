import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052413060256,[],[[205729366931400000,4,3,4],[38865608198290000,7,4,5],[1761363235600000000,1,6],[21845561402360000000,1,7],[1708556312125000000000,5,5,7],[65516325320000000,1,0],[65516325320000000,1,1],[65516325320000000,1,2],[65516325320000000,1,3],[65516325320000000,1,4],[65516325320000000,1,5]]⟩
def wire : List Int := ((([8,2,-20016101507134,34,0,0,0,2400002258985,0,0,1,1,0,2543221605580,0,1,0,-143219346595,2,1,1,2393450626453,0,1,0,6551632532,3,2,1,5211230976942,0,2,2,-5635560700978,1,-5336018742724,5,2,1,2536669973048,0,1,1,13103265064,7,3,1,5354450323537] ++ [0,2,5,-8453341051467,3,-429658039785,9,2,1,329605324608,0,1,1,4427232561944,11,3,1,2997614695970,0,2,9,-8004028114086,3,6640848842916,13,3,1,323053692076,0,2,9,19654897596,5,6640848842916,15,4,1,3140834042565,0,3,13,-11271121401956,11,-572877386380,7,8854465123888,23,4]) ++ ([1,2402855869596,0,1,7,11806377815764,31,5,1,189239588624,0,2,23,11068081404860,15,14757972269705,35,3,1,5674127539989,0,1,3,-1388689689141,39,4,1,5817346886584,0,2,35,-572877386380,7,-1851586252188,43,4,1,3460511259017,0,2,35,8854465123888,11,-1851586252188,47,5,1,3603730605612] ++ [0,3,43,-716096732975,39,11068081404860,15,-2314482815235,55,5,1,2865752432643,0,2,39,14757972269705,23,-2314482815235,63,6,1,652136151671,0,3,55,13281697685832,47,17709566723646,31,-2777379378282,71,4,1,5178313999977,0,1,7,704545294240,79,5,1,2964697719005,0,2,71,11068081404860,15,880681617800])) ++ (([87,5,1,2226719546036,0,2,71,14757972269705,23,880681617800,95,6,1,13103265064,0,3,87,13281697685832,79,17709566723646,31,1056817941360,103,5,1,5641210563024,0,2,71,-2314482815235,39,880681617800,111,6,1,3427594282052,0,3,103,13281697685832,79,-2777379378282,47,1056817941360,119,6,1,2689616109083] ++ [0,3,103,17709566723646,87,-2777379378282,55,1056817941360,127,7,1,475999828111,0,4,119,15495313966804,111,20661161177587,95,-3240275941329,63,1232954264920,167,5,1,5341347058473,0,1,39,2379999140555,175,6,1,3127730777501,0,2,167,13281697685832,47,2855998968666,183,6,1,2389752604532,0,2,167,17709566723646]) ++ ([55,2855998968666,191,7,1,176136323560,0,3,183,15495313966804,175,20661161177587,63,3331998796777,231,6,1,5165210734913,0,2,167,1056817941360,103,2855998968666,239,7,1,2951594453941,0,3,231,15495313966804,175,1232954264920,111,3331998796777,247,7,1,2213616280972,0,3,231,20661161177587,183,1232954264920,119,3331998796777] ++ [255,8,1,0,0,4,247,17708930247776,239,23612755631528,191,1409090588480,127,3807998624888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255],34,255,-20016101507134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2400002258985,0,9415059605613,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨1,2543221605580,0,9558278952208,[(0, -143219346595)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend [⟨2,2393450626453,0,16814923650182,[(0, 6551632532)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩] [⟨3,5211230976942,0,22450484351160,[(2, -5635560700978),(1, -5336018742724)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2536669973048,0,11752240335584,[(1, 13103265064)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5354450323537,0,24498999845543,[(5, -8453341051467),(3, -429658039785)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,329605324608,0,5131046390264,[(1, 4427232561944)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2997614695970,0,15809635508244,[(9, -8004028114086),(3, 6640848842916)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,323053692076,0,5111391492668,[(9, 19654897596),(5, 6640848842916)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3140834042565,0,16382512894624,[(13, -11271121401956),(11, -572877386380),(7, 8854465123888)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2402855869596,0,12692622029779,[(7, 11806377815764)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,189239588624,0,1624540624919,[(23, 11068081404860),(15, 14757972269705)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5674127539989,0,30589024499816,[(3, -1388689689141)],[35,39,43,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5817346886584,0,32780759340794,[(35, -572877386380),(7, -1851586252188)],[39,47,55,63,103,111,119,127,167,175,183,191,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3460511259017,0,21734559375928,[(35, 8854465123888),(11, -1851586252188)],[43,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3603730605612,0,22450656108903,[(43, -716096732975),(39, 11068081404860),(15, -2314482815235)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2865752432643,0,18022787071089,[(39, 14757972269705),(23, -2314482815235)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,652136151671,0,4741089385257,[(55, 13281697685832),(47, 17709566723646),(31, -2777379378282)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5178313999977,0,28607392639096,[(7, 704545294240)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2964697719005,0,18277289407205,[(71, 11068081404860),(15, 880681617800)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2226719546036,0,13849420369391,[(71, 14757972269705),(23, 880681617800)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,13103265064,0,567722683559,[(87, 13281697685832),(79, 17709566723646),(31, 1056817941360)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5641210563024,0,37012879315338,[(71, -2314482815235),(39, 880681617800)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,3427594282052,0,24469159802475,[(103, 13281697685832),(79, -2777379378282),(47, 1056817941360)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2689616109083,0,19303312591692,[(103, 17709566723646),(87, -2777379378282),(55, 1056817941360)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,475999828111,0,3807998624888,[(119, 15495313966804),(111, 20661161177587),(95, -3240275941329),(63, 1232954264920)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨26,5341347058473,0,34613971278930,[(39, 2379999140555)],[167,175,183,191,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3127730777501,0,22070251766067,[(167, 13281697685832),(47, 2855998968666)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,2389752604532,0,16904404555284,[(167, 17709566723646),(55, 2855998968666)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,176136323560,0,1409090588480,[(183, 15495313966804),(175, 20661161177587),(63, 3331998796777)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨30,5165210734913,0,38370091425363,[(167, 1056817941360),(103, 2855998968666)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,2951594453941,0,23612755631528,[(231, 15495313966804),(175, 1232954264920),(111, 3331998796777)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,2213616280972,0,17708930247776,[(231, 20661161177587),(183, 1232954264920),(119, 3331998796777)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 17708930247776),(239, 23612755631528),(191, 1409090588480),(127, 3807998624888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,167,175,183,191,231,239,247]⟩
def initial : Sparse.Cells := [(33, 318, 1615471318884434),(32, 48, -388052768872596),(31, 73, -1077596158045157),(30, 13, -323428988149565),(29, 73, 101973547366768),(28, 13, -137473293414038),(27, 23, -391942812003588),(26, 5, -129317672268599),(25, 124, -169668557004525),(24, 22, -285077961590678),(23, 37, -715305343034365),(22, 8, -222243397337094),(21, 28, -60996613315409),(20, 6, -76749918790943),(19, 11, -207345467367168),(18, 3, -78485689009015),(17, 37, -168540091349308),(16, 8, -119551446512997),(15, 18, -380441609600137),(14, 5, -103358526951175),(13, 5, -141217667971374),(12, 2, -53917829550315),(11, 11, -63021644587356),(10, 3, -45180191444443),(9, 8, -169109475515133),(8, 2, -29217802139938),(7, 3, -61594868892072),(6, 1, -15732088291785),(5, 3, -80599324891735),(4, 1, -20146217588665),(3, 2, -51140450172033),(2, 1, -20009549874602),(1, 1, -20159320853729),(0, 1, -20016101507134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,31,[]⟩,⟨11,7,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,6,[]⟩,⟨31,10,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R04244

namespace NOTTKernel.R04244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04244
