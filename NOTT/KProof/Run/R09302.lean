import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003705524100,[],[[603044691818800000,0,4,5],[113551117705400000,0,6,7],[81545684160000000,0,7,8],[3850772711800000,4,6,7],[10158423402350000,7,7,8],[96423499580500000,6,8],[4117249000000000,1,0],[4117249000000000,1,1],[4117249000000000,1,2],[4117249000000000,1,3],[4117249000000000,1,4],[4117249000000000,1,5],[4117249000000000,1,6],[4117249000000000,1,7],[4117249000000000,1,8]]⟩
def wire : List Int := ((([9,7,-12649865195705,37,0,0,0,967940519901,0,0,1,1,0,967528795001,0,1,0,411724900,2,1,0,967528795001,0,1,0,411724900,3,2,1,967117070101,0,2,2,823449800,1,823449800,5,2,1,1309278538377,0,1,1,-683499486752,7,3,1,1308866813477] ++ [0,2,5,1235174700,3,-1025249230128,11,3,1,966705345201,0,1,3,1235174700,15,4,1,1311258451112,0,2,11,-1378212423644,7,-9566550540,21,3,1,1308866813477,0,1,5,1235174700,23,4,1,1308455088577,0,2,21,1646899600,7,1646899600,31,5,1,1310846726212,0,2]) ++ ([23,-11958188175,15,2058624500,47,5,1,1313650088747,0,1,15,6018488730013,63,6,1,1313238363847,0,2,47,2470349400,31,-14349825810,79,5,1,1269535636560,0,1,15,208614072760,95,6,1,1269123911660,0,2,79,2470349400,31,250336887312,111,6,1,1271927274195,0,2,79,6016097092378] ++ [47,250336887312,127,7,1,1271515549295,0,3,111,2882074300,95,-16741463445,63,292059701864,175,6,1,80612774531,0,1,47,8533735062350,191,7,1,80201049631,0,2,175,2882074300,63,9766772376566,239,7,1,38889959979,0,2,175,292059701864,111,8631261199512,255,8,1,38478235079,0,3])) ++ (([239,3293799200,191,333782516416,127,9864298513728,261,3,1,1270800303298,0,1,5,930891546837,263,4,1,1270388578398,0,2,261,1646899600,7,969369781916,271,5,1,1272780216033,0,2,263,-11958188175,15,1007848016995,277,4,1,1270388578398,0,2,261,1646899600,21,969369781916,279,5,1,1269976853498] ++ [0,3,277,2058624500,263,2058624500,23,1007848016995,287,6,1,1272368491133,0,3,279,-14349825810,271,2470349400,31,1046326252074,303,6,1,1275171853668,0,2,271,6016097092378,47,1046326252074,319,7,1,1274760128768,0,3,303,2882074300,287,-16741463445,63,1084804487153,335,6,1,1231057401481,0,2]) ++ ([271,250336887312,79,1046326252074,351,7,1,1230645676581,0,3,335,2882074300,287,292059701864,95,1084804487153,367,7,1,1233449039116,0,3,335,6013705454743,303,292059701864,111,1084804487153,383,8,1,1233037314216,0,4,367,3293799200,351,-19133101080,319,333782516416,127,1123282722232,431,7,1,42134539452,0,2] ++ [303,9766772376566,175,269347645553,447,8,1,41722814552,0,3,431,3293799200,319,10999809690782,191,307825880632,495,8,1,411724900,0,3,431,333782516416,367,9864298513728,239,307825880632,511,9,1,0,0,4,495,3705524100,447,375505330968,383,11097335827944,255,346304115711])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511],37,511,-12649865195705,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,967940519901,0,9029203513910,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,967528795001,0,9028791789010,[(0, 411724900)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,967528795001,0,9028791789010,[(0, 411724900)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,967117070101,0,9027968339210,[(2, 823449800),(1, 823449800)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1309278538377,0,10396614212314,[(1, -683499486752)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1308866813477,0,10395379037614,[(5, 1235174700),(3, -1025249230128)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,966705345201,0,9026733164510,[(3, 1235174700)],[11,15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1311258451112,0,10404945588154,[(11, -1378212423644),(7, -9566550540)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1308866813477,0,10422197894308,[(5, 1235174700)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1308455088577,0,10420550994708,[(21, 1646899600),(7, 1646899600)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1310846726212,0,10432509182883,[(23, -11958188175),(15, 2058624500)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1313650088747,0,9137326168946,[(15, 6018488730013)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1313238363847,0,10446859008693,[(47, 2470349400),(31, -14349825810)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1269535636560,0,10196331515394,[(15, 208614072760)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1269123911660,0,10193861165994,[(79, 2470349400),(31, 250336887312)],[95,127,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1271927274195,0,8942792604244,[(79, 6016097092378),(47, 250336887312)],[111,127,239,255,367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1271515549295,0,10210602629439,[(111, 2882074300),(95, -16741463445),(63, 292059701864)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,80612774531,0,603591106596,[(47, 8533735062350)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,80201049631,0,680086632127,[(175, 2882074300),(63, 9766772376566)],[191,255,447,511]⟩] (List.replicate 47 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,38889959979,0,311531404732,[(175, 292059701864),(111, 8631261199512)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,38478235079,0,346304115711,[(239, 3293799200),(191, 333782516416),(127, 9864298513728)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1270800303298,0,11321110399901,[(5, 930891546837)],[261,263,271,277,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,1270388578398,0,11319463500301,[(261, 1646899600),(7, 969369781916)],[263,271,279,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1272780216033,0,11331421688476,[(263, -11958188175),(15, 1007848016995)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨24,1270388578398,0,11346282356995,[(261, 1646899600),(21, 969369781916)],[277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,1269976853498,0,11344223732495,[(277, 2058624500),(263, 2058624500),(23, 1007848016995)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨26,1272368491133,0,11358573558305,[(279, -14349825810),(271, 2470349400),(31, 1046326252074)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1275171853668,0,10104260417082,[(271, 6016097092378),(47, 1046326252074)],[303,319,367,383,431,447,495,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1274760128768,0,11375315021750,[(303, 2882074300),(287, -16741463445),(63, 1084804487153)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1231057401481,0,11081084801164,[(271, 250336887312),(79, 1046326252074)],[335,351,367,383,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1230645676581,0,11078202726864,[(335, 2882074300),(287, 292059701864),(95, 1084804487153)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨31,1233449039116,0,9868004037828,[(335, 6013705454743),(303, 292059701864),(111, 1084804487153)],[367,383,495,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,1233037314216,0,11097335827944,[(367, 3293799200),(351, -19133101080),(319, 333782516416),(127, 1123282722232)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨33,42134539452,0,337488040516,[(303, 9766772376566),(175, 269347645553)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,41722814552,0,375505330968,[(431, 3293799200),(319, 10999809690782),(191, 307825880632)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨35,411724900,0,3705524100,[(431, 333782516416),(367, 9864298513728),(239, 307825880632)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨36,0,0,0,[(495, 3705524100),(447, 375505330968),(383, 11097335827944),(255, 346304115711)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255,261,263,271,277,279,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(36, 426, 480835940238276),(35, 72, 208055247378765),(34, 94, 57521690128767),(33, 19, 48853073655198),(32, 188, -1887656586405796),(31, 38, -243323967768128),(30, 56, -691359647538716),(29, 14, -174171421461524),(28, 56, -592397672167342),(27, 14, -93230206329665),(26, 28, -352341036633272),(25, 10, -124895406617156),(24, 2, -24762762512061),(23, 9, -113939764594861),(22, 4, -50171781450495),(21, 1, -12402061410720),(20, 72, -43881741694316),(19, 15, 16723541948647),(18, 19, -20834327959689),(17, 5, 4001728485174),(16, 38, -421005574004842),(15, 10, -75051097040967),(14, 14, -188252472956454),(13, 5, -67716320112841),(12, 14, -161585280088287),(11, 5, -38666946826576),(10, 9, -122801536576421),(9, 4, -54004606469580),(8, 1, -13331717782857),(7, 5, -68759390476641),(6, 2, -25294789692610),(5, 3, -40679476285123),(4, 1, -13332952957557),(3, 2, -25297260042010),(2, 1, -12649453470805),(1, 1, -12649453470805),(0, 1, -12649865195705)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,12,[]⟩,⟨7,9,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩]
def batchB005 : List Choice := [⟨21,61,[7,8,9,13,14,15,16,17,18,19,20,21,22,24,25,26,27,28,29,30,31,32,33,34,36,37,38,39,40,41,42,43,44,45,46,47,49,50,51,52,53,54,55,56,57,58,59,60]⟩]
def batchB006 : List Choice := [⟨23,55,[6,7,8,10,11,12,13,14,15,16,17,18,20,21,22,23,24,25,26,27,28,29,31,32,33,34,35,36,37,38,39,40,41,43,44,45,46,47,48,49,50,51,52,53,54]⟩,⟨31,37,[5,6,8,9,10,11,12,13,14,15,17,18,19,20,21,22,23,24,25,27,28,29,30,31,32,33,34,35,36]⟩,⟨47,0,[]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨79,4,[]⟩,⟨95,10,[3,4,5,6,7,8]⟩,⟨111,0,[]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,15,[1,3,4,5,6,7,9,10,11,12,13,14]⟩,⟨239,0,[]⟩,⟨255,6,[1,2,3,4,5]⟩,⟨261,4,[]⟩,⟨263,6,[]⟩,⟨271,4,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB005) (HAppend.hAppend batchB006 batchB009))⟩
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB005) (Sparse.both passB006 passB009))
end NOTTKernel.R09302

namespace NOTTKernel.R09302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09302
