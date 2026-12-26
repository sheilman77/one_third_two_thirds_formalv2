import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007505816390,[],[[226023515093800000,4,5,6],[63619697453800000,4,7,8],[31577187930410000,7,8,9],[3945849081483000000,27,10450],[7505816390000000,1,0],[7505816390000000,1,1],[7505816390000000,1,2],[7505816390000000,1,3],[7505816390000000,1,4],[7505816390000000,1,5],[7505816390000000,1,6],[7505816390000000,1,7],[7505816390000000,1,8],[7505816390000000,1,9]]⟩
def wire : List Int := ((([10,6,-38449443517851,41,0,0,0,3953354897868,-23675094488898,0,1,1,0,3952604316229,-23675094488898,1,0,750581639,2,1,1,3952604316229,0,1,0,750581639,3,2,1,3951853734590,0,2,2,1501163278,1,1501163278,5,2,1,3951853734590,-23675094488898,1,1,1501163278,7,3,1,4115648271940] ++ [0,2,5,-491383612050,3,-491383612050,9,2,1,3951853734590,-23675094488898,1,1,1501163278,11,3,1,4735954158962,0,2,9,-2352301273116,3,-2352301273116,13,3,1,3951103152951,-23675094488898,2,9,2251744917,5,2251744917,15,4,1,4899748696312,0,3,13,-3794582173444,11,-655178149400,7,-3136401697488,23,4]) ++ ([1,4114897690301,0,1,7,3002326556,31,5,1,5109858373409,0,2,23,-4974803415540,15,-1050548385485,39,4,1,1690117420375,0,1,7,9702123406260,47,5,1,2474217844747,0,2,39,-3920502121860,15,12127654257825,55,5,1,1689366838736,0,2,39,3752908195,23,12127654257825,63,6,1,2684327521844] ++ [0,3,55,-5969764098648,47,-1260658062582,31,14553185109390,95,6,1,7251112963467,0,1,31,-12847527540348,127,7,1,4825582111902,0,2,95,16978715960955,63,-14988782130406,159,6,1,4426595677486,0,1,31,4099576175538,191,7,1,2001064825921,0,2,159,16978715960955,63,4782838871461,223,7,1,6567850267544])) ++ (([0,2,159,-14988782130406,95,4782838871461,255,8,1,4142319415979,0,3,223,19404246812520,191,-17130036720464,127,5466101567384,351,7,1,3897674417569,0,1,95,23474069821286,383,8,1,1472143566004,0,2,351,19404246812520,127,26827508367184,479,8,1,3214411721646,0,2,351,5466101567384,223,26827508367184,511,9] ++ [1,788880870081,0,3,479,21829777664085,383,6149364263307,255,30180946913082,523,4,1,3947073288881,0,1,11,3155523480324,527,5,1,4110867826231,0,2,523,-818972686750,15,3944404350405,543,6,1,4320977503328,0,2,527,-1260658062582,31,4733285220486,559,6,1,1685336974666,0,2,527,14553185109390,47,4733285220486]) ++ ([575,7,1,1895446651763,0,3,559,-1470767739679,543,16978715960955,63,5522166090567,607,7,1,6462232093386,0,2,543,-14988782130406,95,5522166090567,639,8,1,4036701241821,0,3,607,19404246812520,575,-17130036720464,127,6311046960648,671,7,1,3637714807405,0,2,543,4782838871461,159,5522166090567,703,8,1,1212183955840] ++ ([0,3,671,19404246812520,575,5466101567384,191,6311046960648,735,8,1,5778969397463,0,3,671,-17130036720464,607,5466101567384,223,6311046960648,767,9,1,3353438545898,0,4,735,21829777664085,703,-19271291310522,639,6149364263307,255,7099927830729,863,8,1,3108793547488,0,2,607,26827508367184,351,6311046960648,895,9,1,683262695923] ++ [0,3,863,21829777664085,639,30180946913082,383,7099927830729,991,9,1,2425530851565,0,3,863,6149364263307,735,30180946913082,479,7099927830729,1023,10,1,0,0,4,991,24255308515650,895,6832626959230,767,33534385458980,511,7888808700810]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023],41,1023,-38449443517851,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3953354897868,-23675094488898,28284202613916,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨1,3952604316229,-23675094488898,28283452032277,[(0, 750581639)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,3952604316229,0,28283452032277,[(0, 750581639)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨3,3951853734590,0,28281950868999,[(2, 1501163278),(1, 1501163278)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3951853734590,-23675094488898,28281950868999,[(1, 1501163278)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4115648271940,0,28773334481049,[(5, -491383612050),(3, -491383612050)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3951853734590,-23675094488898,31327037025947,[(1, 1501163278)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4735954158962,0,34464189305074,[(9, -2352301273116),(3, -2352301273116)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3951103152951,-23675094488898,31324785281030,[(9, 2251744917),(5, 2251744917)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4899748696312,0,35119367454474,[(13, -3794582173444),(11, -655178149400),(7, -3136401697488)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4114897690301,0,31409251965586,[(7, 3002326556)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5109858373409,0,39804546915799,[(23, -4974803415540),(15, -1050548385485)],[31,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1690117420375,0,19071211074789,[(7, 9702123406260)],[39,47,55,63,127,191,255,383,511,559,575,639,703,767,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2474217844747,0,22991713196649,[(39, -3920502121860),(15, 12127654257825)],[47,63,127,191,255,383,511,559,575,639,703,767,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1689366838736,0,19281597707761,[(39, 3752908195),(23, 12127654257825)],[55,63,127,191,255,383,511,575,639,703,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,2684327521844,0,25251361806409,[(55, -5969764098648),(47, -1260658062582),(31, 14553185109390)],[63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7251112963467,0,56810871423765,[(31, -12847527540348)],[95,127,223,255,351,383,479,511,607,639,735,767,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,4825582111902,0,40760063157143,[(95, 16978715960955),(63, -14988782130406)],[127,255,383,511,639,767,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,4426595677486,0,37552857070061,[(31, 4099576175538)],[159,191,223,255,479,511,671,703,735,767,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2001064825921,0,20574141109106,[(159, 16978715960955),(63, 4782838871461)],[191,255,511,703,767,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6567850267544,0,56546094732079,[(159, -14988782130406),(95, 4782838871461)],[223,255,479,511,735,767,991,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4142319415979,0,38069755613892,[(223, 19404246812520),(191, -17130036720464),(127, 5466101567384)],[255,511,767,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨22,3897674417569,0,33336801602479,[(95, 23474069821286)],[351,383,479,511,863,895,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1472143566004,0,13932554789959,[(351, 19404246812520),(127, 26827508367184)],[383,511,895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨24,3214411721646,0,29718586364895,[(351, 5466101567384),(223, 26827508367184)],[479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,788880870081,0,7888808700810,[(479, 21829777664085),(383, 6149364263307),(255, 30180946913082)],[511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨26,3947073288881,0,31992640398803,[(11, 3155523480324)],[523,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨27,4110867826231,0,32811613085553,[(523, -818972686750),(15, 3944404350405)],[527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,4320977503328,0,36707911676797,[(527, -1260658062582),(31, 4733285220486)],[543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,1685336974666,0,18258427976163,[(527, 14553185109390),(47, 4733285220486)],[559,575,639,703,767,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1895446651763,0,19729195715842,[(559, -1470767739679),(543, 16978715960955),(63, 5522166090567)],[575,639,703,767,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,6462232093386,0,55489912990499,[(543, -14988782130406),(95, 5522166090567)],[607,639,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,4036701241821,0,37013573872312,[(607, 19404246812520),(575, -17130036720464),(127, 6311046960648)],[639,767,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,3637714807405,0,33667340960978,[(543, 4782838871461),(159, 5522166090567)],[671,703,735,767,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,1212183955840,0,14263094148458,[(671, 19404246812520),(575, 5466101567384),(191, 6311046960648)],[703,767,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,5778969397463,0,54436255428732,[(671, -17130036720464),(607, 5466101567384),(223, 6311046960648)],[735,767,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,3353438545898,0,33534385458980,[(735, 21829777664085),(703, -19271291310522),(639, 6149364263307),(255, 7099927830729)],[767,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨37,3108793547488,0,28662404623315,[(607, 26827508367184),(351, 6311046960648)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,683262695923,0,6832626959230,[(863, 21829777664085),(639, 30180946913082),(383, 7099927830729)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨39,2425530851565,0,24255308515650,[(863, 6149364263307),(735, 30180946913082),(479, 7099927830729)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,0,0,0,[(991, 24255308515650),(895, 6832626959230),(767, 33534385458980),(511, 7888808700810)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,523,527,543,559,575,607,639,671,703,735,767,863,895,991]⟩
def initial : Sparse.Cells := [(40, 1062, 916271788671936),(39, 165, -3117566871910314),(38, 238, -1884989363318974),(37, 44, -1145024124723353),(36, 476, -15589410389973922),(35, 88, -4266456629858611),(34, 144, -2594706818197592),(33, 33, -1120048073839579),(32, 144, -5583046106765490),(31, 33, -1741441876755399),(30, 72, -1774822465739244),(29, 22, -544268025038080),(28, 22, -855906188196404),(27, 11, -418901581190876),(26, 3, -112931908697178),(25, 183, -1526072178226554),(24, 33, -866879091679131),(23, 50, -818482096070129),(22, 11, -358311540652154),(21, 100, -3886656557865649),(20, 22, -1158899852346249),(19, 39, -979866567748849),(18, 11, -430108167811554),(17, 39, -1719890096675871),(16, 11, -616526308686300),(15, 28, -870443763908708),(14, 6, -168121853613396),(13, 11, -337517617475840),(12, 3, -87709355936172),(11, 11, -475203505742472),(10, 3, -116806719175284),(9, 8, -335067989236688),(8, 2, -124240069033830),(7, 3, -122398479138150),(6, 1, -62122286261832),(5, 3, -116815726154952),(4, 1, -62122286261832),(3, 2, -76894383545868),(2, 1, -38448692936212),(1, 1, -62123787425110),(0, 1, -62124538006749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,37,[]⟩,⟨3,30,[]⟩]
def batchB002 : List Choice := [⟨5,88,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,51,[]⟩,⟨11,14,[]⟩]
def batchB006 : List Choice := [⟨13,18,[]⟩,⟨15,12,[]⟩,⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,35,[]⟩]
def batchB011 : List Choice := [⟨47,16,[]⟩,⟨55,9,[]⟩,⟨63,6,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,2,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨523,7,[]⟩,⟨527,6,[]⟩,⟨543,4,[]⟩,⟨559,5,[]⟩,⟨575,2,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨671,2,[]⟩,⟨703,1,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨863,0,[]⟩,⟨895,1,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB006 passB011)))
end NOTTKernel.R06172

namespace NOTTKernel.R06172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06172
