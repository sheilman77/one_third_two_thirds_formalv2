import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003285487411,[],[[645541216780000000,0,5,6],[31159556801400000,4,7,8],[14321624820390000,7,8,9],[1800829782148000000,27,10450],[3285487410000000,1,0],[3285487410000000,1,1],[3285487410000000,1,2],[3285487410000000,1,3],[3285487410000000,1,4],[3285487410000000,1,5],[3285487410000000,1,6],[3285487410000000,1,7],[3285487410000000,1,8],[3285487410000000,1,9]]⟩
def wire : List Int := ((([10,6,-20098756825177,38,0,0,0,1804115269556,-10804978692888,0,1,1,0,1803786720815,-10804978692888,1,0,328548741,2,1,1,1803786720815,0,1,0,328548741,3,2,1,1803458172074,0,2,2,657097482,1,657097482,5,2,1,1803458172074,-10804978692888,1,1,657097482,7,3,1,1803129623333] ++ [0,2,5,985646223,3,985646223,9,2,1,1803458172074,-10804978692888,1,1,657097482,11,3,1,1803129623333,0,2,9,985646223,3,985646223,13,3,1,1803129623333,-10804978692888,2,9,985646223,5,985646223,15,4,1,1802801074592,0,3,13,1314194964,11,1314194964,7,1314194964,23,4]) ++ ([1,1802801074592,0,1,7,1314194964,31,5,1,2181120668114,0,2,23,-1891597967610,15,-1891597967610,39,4,1,1802801074592,0,1,7,1314194964,47,5,1,1802472525851,0,2,39,1642743705,15,1642743705,55,5,1,1802472525851,0,2,39,1642743705,23,1642743705,63,6,1,2180792119373] ++ [0,3,55,-2269917561132,47,-2269917561132,31,1971292446,95,6,1,2203476276725,0,1,31,6321278516134,127,7,1,2203147727984,0,2,95,2299841187,63,-156489260277,159,6,1,1846512394008,0,1,31,2007649644636,191,7,1,1846183845267,0,2,159,2299841187,63,2342257918742,223,7,1,1868868002619])) ++ (([0,2,159,6298922907523,95,2342257918742,255,8,1,1868539453878,0,3,223,2628389928,191,-178844868888,127,2676866192848,351,7,1,703932671697,0,1,95,10496805235196,383,8,1,703604122956,0,2,351,2628389928,127,11996348840224,479,8,1,369324397591,0,2,351,2676866192848,223,11996348840224,511,9] ++ [1,368995848850,0,3,479,2956938669,383,3011474466954,255,13495892445252,543,6,1,1812124819264,0,1,31,2213975093100,575,7,1,1811796270523,0,2,543,2299841187,63,2582970941950,607,7,1,1834480427875,0,2,543,6298922907523,95,2582970941950,639,8,1,1834151879134,0,3,607,2628389928,575,-178844868888]) ++ ([127,2951966790800,671,7,1,1477516545158,0,2,543,2342257918742,159,2582970941950,703,8,1,1477187996417,0,3,671,2628389928,575,2676866192848,191,2951966790800,735,8,1,1499872153769,0,3,671,6276567298912,607,2676866192848,223,2951966790800,767,9,1,1499543605028,0,4,735,2956938669,703,-201200477499,639,3011474466954] ++ ([255,3320962639650,863,8,1,334936822847,0,2,607,11996348840224,351,2951966790800,895,9,1,334608274106,0,3,863,2956938669,639,13495892445252,383,3320962639650,991,9,1,328548741,0,3,863,3011474466954,735,13495892445252,479,3320962639650,1023,10,1,0,0,4,991,3285487410,895,3346082741060,767,14995436050280] ++ [511,3689958488500]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023],38,1023,-20098756825177,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1804115269556,-10804978692888,16241915630640,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨1,1803786720815,-10804978692888,16241587081899,[(0, 328548741)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,1803786720815,0,16241587081899,[(0, 328548741)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨3,1803458172074,0,16240929984417,[(2, 657097482),(1, 657097482)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1803458172074,-10804978692888,16240929984417,[(1, 657097482)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1803129623333,0,16239944338194,[(5, 985646223),(3, 985646223)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1803458172074,-10804978692888,16240929984417,[(1, 657097482)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1803129623333,0,16239944338194,[(9, 985646223),(3, 985646223)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1803129623333,-10804978692888,16239944338194,[(9, 985646223),(5, 985646223)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1802801074592,0,16238630143230,[(13, 1314194964),(11, 1314194964),(7, 1314194964)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1802801074592,0,16238630143230,[(7, 1314194964)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2181120668114,0,18508876253103,[(23, -1891597967610),(15, -1891597967610)],[31,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1802801074592,0,16238630143230,[(7, 1314194964)],[39,47,55,63,127,191,255,383,511,575,639,703,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1802472525851,0,16236987399525,[(39, 1642743705),(15, 1642743705)],[47,63,127,191,255,383,511,575,639,703,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1802472525851,0,16236987399525,[(39, 1642743705),(23, 1642743705)],[55,63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2180792119373,0,18506904960657,[(55, -2269917561132),(47, -2269917561132),(31, 1971292446)],[63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,2203476276725,0,16463531980360,[(31, 6321278516134)],[95,127,223,255,351,383,479,511,607,639,735,767,863,895,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2203147727984,0,18663394220934,[(95, 2299841187),(63, -156489260277)],[127,255,383,511,639,767,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1846512394008,0,17009305906051,[(31, 2007649644636)],[159,191,223,255,479,511,671,703,735,767,991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1846183845267,0,17007006064864,[(159, 2299841187),(63, 2342257918742)],[191,255,511,703,767,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1868868002619,0,15320596967284,[(159, 6298922907523),(95, 2342257918742)],[223,255,479,511,735,767,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1868539453878,0,17185850933752,[(223, 2628389928),(191, -178844868888),(127, 2676866192848)],[255,511,767,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,703932671697,0,5966726745164,[(95, 10496805235196)],[351,383,479,511,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,703604122956,0,6667045380710,[(351, 2628389928),(127, 11996348840224)],[383,511,895,1023]⟩] (List.replicate 95 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,369324397591,0,3324248127060,[(351, 2676866192848),(223, 11996348840224)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,368995848850,0,3689958488500,[(479, 2956938669),(383, 3011474466954),(255, 13495892445252)],[511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,1812124819264,0,16665430158611,[(31, 2213975093100)],[543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,1811796270523,0,16663130317424,[(543, 2299841187),(63, 2582970941950)],[575,639,703,767,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1834480427875,0,15011108794588,[(543, 6298922907523),(95, 2582970941950)],[607,639,735,767,863,895,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1834151879134,0,16841975186312,[(607, 2628389928),(575, -178844868888),(127, 2951966790800)],[639,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1477516545158,0,14796863962709,[(543, 2342257918742),(159, 2582970941950)],[671,703,735,767,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1477187996417,0,14794235572781,[(671, 2628389928),(575, 2676866192848),(191, 2951966790800)],[703,767,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,1499872153769,0,13499177932662,[(671, 6276567298912),(607, 2676866192848),(223, 2951966790800)],[735,767,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1499543605028,0,14995436050280,[(735, 2956938669),(703, -201200477499),(639, 3011474466954),(255, 3320962639650)],[767,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨34,334936822847,0,3014759954364,[(607, 11996348840224),(351, 2951966790800)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,334608274106,0,3346082741060,[(863, 2956938669),(639, 13495892445252),(383, 3320962639650)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨36,328548741,0,3285487410,[(863, 3011474466954),(735, 13495892445252),(479, 3320962639650)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,0,0,0,[(991, 3285487410),(895, 3346082741060),(767, 14995436050280),(511, 3689958488500)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991]⟩
def initial : Sparse.Cells := [(37, 864, 327698406578676),(36, 132, 276214369519396),(35, 183, -674324165757386),(34, 33, -52594434583306),(33, 366, -5328152625683916),(32, 66, -710352557452692),(31, 100, -1706877997753684),(30, 22, -383100135135586),(29, 100, -1749792500124373),(28, 22, -292126902672517),(27, 39, -767175314487929),(26, 11, -217504036335047),(25, 183, -722397995249498),(24, 33, -60537964349170),(23, 50, -387672186533484),(22, 11, -56858841094517),(21, 100, -1774448391215821),(20, 22, -297044325860909),(19, 39, -776184859070857),(18, 11, -219773616268151),(17, 39, -798699862496911),(16, 11, -172323698681673),(15, 28, -622019762780539),(14, 6, -120562971564372),(13, 11, -221032114534682),(12, 3, -60286414013301),(11, 11, -241857762359147),(10, 3, -60286414013301),(9, 8, -160763770702136),(8, 2, -61803528451238),(7, 3, -60290356598193),(6, 1, -30902749871842),(5, 3, -60290356598193),(4, 1, -30902749871842),(3, 2, -40195542357908),(2, 1, -20098428276436),(1, 1, -30903406969324),(0, 1, -30903735518065)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,50,[]⟩]
def batchB003 : List Choice := [⟨7,14,[]⟩,⟨9,41,[]⟩,⟨11,11,[]⟩,⟨13,16,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,11,[]⟩,⟨47,7,[]⟩,⟨55,7,[]⟩,⟨63,6,[]⟩,⟨95,0,[]⟩,⟨127,2,[]⟩,⟨159,4,[]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,2,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨543,4,[]⟩,⟨575,2,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩]
def batchB028 : List Choice := [⟨671,2,[]⟩,⟨703,1,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨863,0,[]⟩,⟨895,1,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB028))⟩
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB028 : batchB028.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB028))
end NOTTKernel.R06176

namespace NOTTKernel.R06176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06176
