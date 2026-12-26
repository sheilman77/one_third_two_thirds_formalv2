import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024166376414,[],[[245993109152800000,4,5,6],[25654639264680000,7,6,7],[251467389047500000,4,7,8],[2459931091528000000,27,9418],[26851529350000000,1,0],[26851529350000000,1,1],[26851529350000000,1,2],[26851529350000000,1,3],[26851529350000000,1,4],[26851529350000000,1,5],[26851529350000000,1,6],[26851529350000000,1,7],[26851529350000000,1,8]]⟩
def wire : List Int := (([9,6,-20532020999431,32,0,0,0,2484097467938,-14759586549168,0,1,1,0,2481412315003,-14759586549168,1,0,2685152935,2,1,1,2481412315003,0,1,0,2685152935,3,2,1,2478727162068,0,2,2,5370305870,1,5370305870,5,2,1,2478727162068,-14759586549168,1,1,5370305870,7,3,1,2476042009133] ++ ([0,2,5,8055458805,3,8055458805,9,2,1,2478727162068,-14759586549168,1,1,5370305870,11,3,1,2476042009133,0,2,9,8055458805,3,8055458805,13,3,1,3296756327284,-14759586549168,2,9,-2454087495648,5,-2454087495648,15,4,1,3477139433576,0,3,13,-721532425168,11,-4004389697772,7,-4004389697772,23,4] ++ [1,2652439839662,0,1,7,-705591322116,31,5,1,3832620247569,0,2,23,-5900902039535,15,-1777404069965,55,5,1,10740611736,0,1,23,13208496139630,63,6,1,1190921019643,0,2,55,-7081082447442,31,15850195367556,95,6,1,2907673217308,0,1,31,5549682181566,127,7,1,265973989382,0,2])) ++ (([95,18491894595482,63,6474629211827,141,4,1,3161792951116,-14759586549168,1,13,539853504672,143,5,1,3342176057408,0,2,141,-901915531460,15,674816880840,159,6,1,3697656871401,0,2,143,-2132884883958,31,809780257008,191,7,1,1055957643475,0,2,159,18491894595482,63,944743633176,223,7,1,2772709841140,0,2] ++ [159,6474629211827,95,944743633176,255,8,1,131010613214,0,3,223,21133593823408,191,7399576242088,127,1079707009344,271,5,1,3346128820362,0,1,15,655053066070,287,6,1,3701609634355,0,2,271,-2132884883958,31,786063679284,319,7,1,1059910406429,0,2,287,18491894595482,63,917074292498,351,7,1,2776662604094]) ++ ([0,2,287,6474629211827,95,917074292498,383,8,1,134963376168,0,3,351,21133593823408,319,7399576242088,127,1048084905712,399,6,1,3211165444194,0,2,271,809780257008,143,786063679284,415,7,1,3566646258187,0,3,399,-2488365697951,287,944743633176,159,917074292498,447,8,1,924947030261,0,3,415,21133593823408] ++ [319,1079707009344,191,1048084905712,479,8,1,2641699227926,0,3,415,7399576242088,351,1079707009344,223,1048084905712,511,9,1,0,0,4,479,23775293051334,447,8324523272349,383,1214670385512,255,1179095518926])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511],32,511,-20532020999431,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2484097467938,-14759586549168,14171365027779,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2481412315003,-14759586549168,14168679874844,[(0, 2685152935)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] [⟨2,2481412315003,0,14168679874844,[(0, 2685152935)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2478727162068,0,14163309568974,[(2, 5370305870),(1, 5370305870)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2478727162068,-14759586549168,14163309568974,[(1, 5370305870)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2476042009133,0,14155254110169,[(5, 8055458805),(3, 8055458805)],[7,15,23,31,55,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2478727162068,-14759586549168,18809888798721,[(1, 5370305870)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2476042009133,0,18801833339916,[(9, 8055458805),(3, 8055458805)],[11,15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3296756327284,-14759586549168,22084690612520,[(9, -2454087495648),(5, -2454087495648)],[13,15,31,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3477139433576,0,22806223037688,[(13, -721532425168),(11, -4004389697772),(7, -4004389697772)],[15,31,63,95,127,143,159,191,223,255,271,287,319,351,383,399,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2652439839662,0,14860845432285,[(7, -705591322116)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3832620247569,0,24583627107653,[(23, -5900902039535),(15, -1777404069965)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,10740611736,0,1652349292655,[(23, 13208496139630)],[55,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1190921019643,0,8733431740097,[(55, -7081082447442),(31, 15850195367556)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2907673217308,0,20750697123752,[(31, 5549682181566)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,265973989382,0,2258802528270,[(95, 18491894595482),(63, 6474629211827)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,3161792951116,-14759586549168,24035765941078,[(13, 539853504672)],[141,143,159,191,223,255,399,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3342176057408,0,24937681472538,[(141, -901915531460),(15, 674816880840)],[143,159,191,223,255,399,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3697656871401,0,27070566356496,[(143, -2132884883958),(31, 809780257008)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1055957643475,0,8578671761014,[(159, 18491894595482),(63, 944743633176)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2772709841140,0,22312689342334,[(159, 6474629211827),(95, 944743633176)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,131010613214,0,1179095518926,[(223, 21133593823408),(191, 7399576242088),(127, 1079707009344)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3346128820362,0,24973256339124,[(15, 655053066070)],[271,287,319,351,383,399,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,3701609634355,0,27106141223082,[(271, -2132884883958),(31, 786063679284)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1059910406429,0,8614246627600,[(287, 18491894595482),(63, 917074292498)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2776662604094,0,22348264208920,[(287, 6474629211827),(95, 917074292498)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,134963376168,0,1214670385512,[(351, 21133593823408),(319, 7399576242088),(127, 1048084905712)],[383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3211165444194,0,26969751397806,[(271, 809780257008),(143, 786063679284)],[399,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3566646258187,0,29458117095757,[(399, -2488365697951),(287, 944743633176),(159, 917074292498)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,924947030261,0,8324523272349,[(415, 21133593823408),(319, 1079707009344),(191, 1048084905712)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,2641699227926,0,23775293051334,[(415, 7399576242088),(351, 1079707009344),(223, 1048084905712)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 23775293051334),(447, 8324523272349),(383, 1214670385512),(255, 1179095518926)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,271,287,319,351,383,399,415,447,479]⟩
def initial : Sparse.Cells := [(31, 426, 1121575738390164),(30, 120, -2154148885009974),(29, 126, -728869656603738),(28, 58, -1444461903638056),(27, 18, -410744330902824),(26, 88, -60063129974977),(25, 30, -583759472413161),(24, 33, -284656825335579),(23, 19, -487804336162000),(22, 8, -189280545071882),(21, 92, -52635470163449),(20, 32, -621032858262965),(19, 35, -297812672396039),(18, 21, -538331343182916),(17, 10, -235802664679846),(16, 2, -74395572161540),(15, 25, -96042785560181),(14, 11, -229060908493352),(13, 14, -161037526582709),(12, 3, -24039015792921),(11, 11, -290107412490578),(10, 3, -63664504211811),(9, 8, -194520969600442),(8, 2, -75475279170884),(7, 3, -61547730245463),(6, 1, -35283552089794),(5, 3, -61547730245463),(4, 1, -35283552089794),(3, 2, -41047931081252),(2, 1, -20529335846496),(1, 1, -35288922395664),(0, 1, -35291607548599)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,17,[]⟩,⟨5,38,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,15,[]⟩,⟨11,0,[]⟩,⟨13,7,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨55,67,[1,7,8,9,10,11,16,18,20,22,24,26,28,33,42,43,44,45,46,50,52,54,56,58,60,62,64]⟩,⟨63,4,[2,3]⟩,⟨95,2,[]⟩,⟨127,5,[1]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩]
def batchB027 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB010 batchB027))⟩
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB027 : batchB027.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB010 passB027))
end NOTTKernel.R06452

namespace NOTTKernel.R06452
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06452
