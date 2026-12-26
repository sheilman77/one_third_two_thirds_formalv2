import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,511],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015042193750,[],[[121731306428100000,4,5,6],[198676240193300000,4,6,7],[33979622668930000,7,7,8],[19882666213080000000,1,9],[1411199864960000000000,5,8,9],[15042193750000000,1,0],[15042193750000000,1,1],[15042193750000000,1,2],[15042193750000000,1,3],[15042193750000000,1,4],[15042193750000000,1,5],[15042193750000000,1,6],[15042193750000000,1,7],[15042193750000000,1,8]]⟩
def wire : List Int := ((([10,5,-20294714267073,40,0,0,0,2001804595679,0,0,1,1,0,2000300376304,0,1,0,1504219375,2,1,0,2000300376304,0,1,0,1504219375,3,2,0,1998796156929,0,2,2,3008438750,1,3008438750,5,2,1,1998796156929,0,1,1,3008438750,7,3,1,2085912328634] ++ [0,2,5,-261348515115,3,-261348515115,9,2,1,1998796156929,0,1,1,3008438750,11,3,1,2230548631495,0,2,9,-695257423698,3,-695257423698,13,3,1,1997291937554,0,2,9,4512658125,5,4512658125,15,4,1,2317664803200,0,3,13,-1281491462584,11,-348464686820,7,-927009898264,23,4]) ++ ([1,4484807798517,0,1,7,-9595581879532,31,5,1,4716560273083,0,2,23,-1158762372830,15,-11994477349415,39,4,1,778474653899,0,1,7,5229750698940,47,5,1,1010227128465,0,2,39,-1158762372830,15,6537188373675,55,5,1,3177370123782,0,2,39,-11994477349415,23,6537188373675,63,6,1,3409122598348] ++ [0,3,55,-1390514847396,47,-14393372819298,31,7844626048410,75,4,1,1226338380528,0,1,11,4016841003868,79,5,1,1313454552233,0,2,75,-435580858525,15,5021051254835,95,6,1,3712350022116,0,2,79,-14393372819298,31,6025261505802,111,6,1,6016877498,0,2,79,7844626048410,47,6025261505802,127,7])) ++ (([1,2404912347381,0,3,111,-16792268289181,95,9152063723145,63,7029471756769,151,5,1,2082903889886,0,1,23,12009519543155,159,6,1,2314656364452,0,2,151,-1390514847396,31,14411423451786,183,6,1,775466215151,0,2,151,7844626048410,55,14411423451786,191,7,1,1007218689717,0,3,183,-1622267321962,159,9152063723145] ++ [63,16813327360417,223,7,1,1310446113485,0,2,159,7029471756769,95,16813327360417,255,8,1,3008438750,0,3,223,10459501397880,191,8033682007736,127,19215231269048,279,5,1,5058866116115,0,1,23,-2870291587990,287,6,1,5290618590681,0,2,279,-1390514847396,31,-3444349905588,311,6,1,3751428441380,0,2]) ++ ([279,7844626048410,55,-3444349905588,319,7,1,3983180915946,0,3,311,-1622267321962,287,9152063723145,63,-4018408223186,351,7,1,4286408339714,0,2,287,7029471756769,95,-4018408223186,383,8,1,2978970664979,0,3,351,10459501397880,319,8033682007736,127,-4592466540784,407,6,1,2656962207484,0,2,279,14411423451786,151,-3444349905588] ++ ([415,7,1,2888714682050,0,3,407,-1622267321962,287,16813327360417,159,-4018408223186,439,7,1,1349524532749,0,3,407,9152063723145,311,16813327360417,183,-4018408223186,447,8,1,1581277007315,0,4,439,-1854019796528,415,10459501397880,319,19215231269048,191,-4592466540784,479,8,1,1884504431083,0,3,415,8033682007736,351,19215231269048] ++ [223,-4592466540784,511,9,1,577066756348,0,4,479,11766939072615,447,9037892258703,383,21617135177679,255,-5166524858382,1023,10,1,0,0,1,511,5770667563480]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023],40,1023,-20294714267073,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2001804595679,0,12866519659887,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] [⟨1,2000300376304,0,12865015440512,[(0, 1504219375)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2000300376304,0,12865015440512,[(0, 1504219375)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] [⟨3,1998796156929,0,12862007001762,[(2, 3008438750),(1, 3008438750)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1998796156929,0,12862007001762,[(1, 3008438750)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2085912328634,0,13123355516877,[(5, -261348515115),(3, -261348515115)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1998796156929,0,13757734455020,[(1, 3008438750)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2230548631495,0,14452991878718,[(9, -695257423698),(3, -695257423698)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1997291937554,0,14308064101858,[(9, 4512658125),(5, 4512658125)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2317664803200,0,15589555564442,[(13, -1281491462584),(11, -348464686820),(7, -927009898264)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4484807798517,0,26869702982437,[(7, -9595581879532)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4716560273083,0,32201311887765,[(23, -1158762372830),(15, -11994477349415)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,778474653899,0,7893604817937,[(7, 5229750698940)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1010227128465,0,9052367190767,[(39, -1158762372830),(15, 6537188373675)],[47,63,111,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3177370123782,0,21426980842658,[(39, -11994477349415),(23, 6537188373675)],[55,63,127,183,191,255,311,319,383,439,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3409122598348,0,25451152073251,[(55, -1390514847396),(47, -14393372819298),(31, 7844626048410)],[63,127,191,255,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,1226338380528,0,10436150874850,[(11, 4016841003868)],[75,79,95,111,127,223,255,351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,1313454552233,0,10871731733375,[(75, -435580858525),(15, 5021051254835)],[79,95,111,127,223,255,351,383,479,511,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3712350022116,0,27876971463395,[(79, -14393372819298),(31, 6025261505802)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6016877498,0,3027105684965,[(79, 7844626048410),(47, 6025261505802)],[111,127,255,383,511,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2404912347381,0,19819373974146,[(111, -16792268289181),(95, 9152063723145),(63, 7029471756769)],[127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2082903889886,0,14860183439282,[(23, 12009519543155)],[151,159,183,191,223,255,407,415,439,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2314656364452,0,17789888435979,[(151, -1390514847396),(31, 14411423451786)],[159,191,223,255,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨23,775466215151,0,7015557390872,[(151, 7844626048410),(55, 14411423451786)],[183,191,255,439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨24,1007218689717,0,8637824712834,[(183, -1622267321962),(159, 9152063723145),(63, 16813327360417)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,1310446113485,0,11063644102978,[(159, 7029471756769),(95, 16813327360417)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,3008438750,0,604142705098,[(223, 10459501397880),(191, 8033682007736),(127, 19215231269048)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,5058866116115,0,36518027200586,[(23, -2870291587990)],[279,287,311,319,351,383,407,415,439,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5290618590681,0,42081388580480,[(279, -1390514847396),(31, -3444349905588)],[287,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨29,3751428441380,0,29767867386072,[(279, 7844626048410),(55, -3444349905588)],[311,319,383,439,447,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3983180915946,0,34023791091231,[(311, -1622267321962),(287, 9152063723145),(63, -4018408223186)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,4286408339714,0,36752837905143,[(287, 7029471756769),(95, -4018408223186)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,2978970664979,0,27387802741159,[(351, 10459501397880),(319, 8033682007736),(127, -4592466540784)],[383,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨33,2656962207484,0,22106603748800,[(279, 14411423451786),(151, -3444349905588)],[407,415,439,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,2888714682050,0,25268061220063,[(407, -1622267321962),(287, 16813327360417),(159, -4018408223186)],[415,447,479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,1349524532749,0,12954540025655,[(407, 9152063723145),(311, 16813327360417),(183, -4018408223186)],[439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨36,1581277007315,0,14808559822183,[(439, -1854019796528),(415, 10459501397880),(319, 19215231269048),(191, -4592466540784)],[447,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,1884504431083,0,17537606636095,[(415, 8033682007736),(351, 19215231269048),(223, -4592466540784)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,577066756348,0,5770667563480,[(479, 11766939072615),(447, 9037892258703),(383, 21617135177679),(255, -5166524858382)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨39,0,0,0,[(511, 5770667563480)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511]⟩
def initial : Sparse.Cells := [(39, 584, 1067861347214608),(38, 584, -2302208509857712),(37, 106, -1475633581411907),(36, 160, -2006528611447591),(35, 24, -296649465958707),(34, 34, -715229639713868),(33, 6, -120563887517481),(32, 159, -3759336318265469),(31, 36, -1129659891671191),(30, 51, -1513826344765420),(29, 9, -248963153276427),(28, 14, -502556978255199),(27, 3, -99052270774755),(26, 159, -369715342590638),(25, 36, -430308768507376),(24, 51, -537710734562308),(23, 9, -97189079738748),(22, 14, -261504037930650),(21, 3, -54412837381320),(20, 72, -1571452323610626),(19, 22, -199763226035742),(18, 22, -637110537100666),(17, 11, -183615998675422),(16, 3, -50905854086334),(15, 28, -763319269210958),(14, 6, -152778661213374),(13, 11, -168715990456652),(12, 3, -45965398275369),(11, 11, -361445313976788),(10, 3, -90441396010785),(9, 8, -171571812052193),(8, 2, -40571377901646),(7, 3, -62956377097938),(6, 1, -20290201608948),(5, 3, -61654650372189),(4, 1, -20290201608948),(3, 2, -40580403217896),(2, 1, -20293210047698),(1, 1, -20293210047698),(0, 1, -20294714267073)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,52,[]⟩,⟨7,32,[]⟩]
def batchB002 : List Choice := [⟨9,38,[]⟩,⟨11,23,[]⟩,⟨13,18,[]⟩,⟨15,12,[]⟩]
def batchB006 : List Choice := [⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,19,[]⟩,⟨47,8,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩,⟨75,12,[]⟩,⟨79,8,[]⟩,⟨95,4,[]⟩,⟨111,6,[]⟩,⟨127,2,[]⟩,⟨151,6,[]⟩,⟨159,4,[]⟩]
def batchB019 : List Choice := [⟨183,8,[]⟩,⟨191,2,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB019))⟩
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB019))
end NOTTKernel.R01427

namespace NOTTKernel.R01427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,511],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01427
