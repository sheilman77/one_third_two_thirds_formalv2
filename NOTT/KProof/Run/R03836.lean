import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,13,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007391644352,[],[[843699290946800000,0,6,7],[601570145200000,7,4,5],[15036713698280000000,1,8],[8212938170000000,1,0],[8212938170000000,1,1],[8212938170000000,1,2],[8212938170000000,1,3],[8212938170000000,1,4],[8212938170000000,1,5],[8212938170000000,1,6],[8212938170000000,1,7]]⟩
def wire : List Int := (([9,2,-18411920880069,33,0,0,0,1510241720363,0,0,1,1,0,1509420426546,0,1,0,821293817,2,1,1,1524372452505,0,1,0,-14130732142,3,2,1,1523551158688,0,2,2,1642587634,1,-28261464284,5,2,1,1508599132729,0,1,1,1642587634,7,3,1,1522729864871] ++ ([0,2,5,-42392196426,3,2463881451,9,2,1,1508599132729,0,1,1,1642587634,11,3,1,1522729864871,0,2,9,-42392196426,3,2463881451,13,3,1,1507777838912,0,2,9,2463881451,5,2463881451,15,4,1,1521908571054,0,3,13,-56522928568,11,3285175268,7,3285175268,23,4] ++ [1,1446799530576,0,1,7,303721337180,31,5,1,1445978236759,0,2,23,4106469085,15,379651671475,34,2,1,1583708173208,0,1,2,-118671441406,35,3,1,1582886879391,0,2,34,2463881451,3,-178007162109,39,4,1,1582065585574,0,2,35,3285175268,7,-237342882812,43,4,1,1582065585574])) ++ (([0,2,35,3285175268,11,-237342882812,47,5,1,1581244291757,0,3,43,4106469085,39,4106469085,15,-296678603515,55,5,1,1506135251279,0,2,39,379651671475,23,-296678603515,63,6,1,1505313957462,0,3,55,4927762902,47,455582005770,31,-356014324218,87,5,1,1445978236759,0,1,23,4106469085] ++ [95,6,1,1445156942942,0,2,87,4927762902,31,4927762902,119,6,1,1505313957462,0,2,87,-356014324218,55,4927762902,127,7,1,1504492663645,0,3,119,5749056719,95,-415350044921,63,5749056719,141,4,1,1506956545095,0,1,13,8440278084736,143,5,1,1521087277237,0,2,141,-70653660710]) ++ ([15,8441099378553,159,6,1,1445156942942,0,2,143,455582005770,31,8441920672370,175,6,1,1580422997940,0,2,143,-356014324218,47,8441920672370,191,7,1,1504492663645,0,3,175,531512340065,159,-415350044921,63,8442741966187,223,7,1,1444335649125,0,2,159,5749056719,95,5749056719,255,8,1,1503671369828] ++ [0,3,223,-474685765624,191,6570350536,127,6570350536,431,7,1,76751628112,0,1,175,10525699588796,447,8,1,821293817,0,2,431,607442674360,191,12029370958624,511,9,1,0,0,2,447,7391644353,255,13533042328452])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511],33,511,-18411920880069,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1510241720363,0,13336932873739,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,1509420426546,0,13336111579922,[(0, 821293817)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] [⟨2,1524372452505,0,13380967657799,[(0, -14130732142)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1523551158688,0,13379325070165,[(2, 1642587634),(1, -28261464284)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1508599132729,0,13334468992288,[(1, 1642587634)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1522729864871,0,13376861188714,[(5, -42392196426),(3, 2463881451)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1508599132729,0,13394626006807,[(1, 1642587634)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1522729864871,0,13451970229192,[(9, -42392196426),(3, 2463881451)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1507777838912,0,13392162125356,[(9, 2463881451),(5, 2463881451)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1521908571054,0,13448685053924,[(13, -56522928568),(11, 3285175268),(7, 3285175268)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1446799530576,0,13073139851534,[(7, 303721337180)],[23,31,55,63,87,95,119,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1445978236759,0,13069033382449,[(23, 4106469085),(15, 379651671475)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1583708173208,0,13935690226803,[(2, -118671441406)],[34,35,39,43,47,55,63,119,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1582886879391,0,13933226345352,[(34, 2463881451),(3, -178007162109)],[35,39,43,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1582065585574,0,13929941170084,[(35, 3285175268),(7, -237342882812)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,1582065585574,0,14005050210562,[(35, 3285175268),(11, -237342882812)],[43,47,63,127,175,191,255,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,1581244291757,0,14000943741477,[(43, 4106469085),(39, 4106469085),(15, -296678603515)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1506135251279,0,13550289498609,[(39, 379651671475),(23, -296678603515)],[55,63,119,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1505313957462,0,13545361735707,[(55, 4927762902),(47, 455582005770),(31, -356014324218)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,1445978236759,0,13069033382449,[(23, 4106469085)],[87,95,119,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1445156942942,0,13064105619547,[(87, 4927762902),(31, 4927762902)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1505313957462,0,13545361735707,[(87, -356014324218),(55, 4927762902)],[119,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1504492663645,0,13539612678988,[(119, 5749056719),(95, -415350044921),(63, 5749056719)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨23,1506956545095,0,10713865922581,[(13, 8440278084736)],[141,143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,1521087277237,0,10784519583291,[(141, -70653660710),(15, 8441099378553)],[143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1445156942942,0,11621412558056,[(143, 455582005770),(31, 8441920672370)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1580422997940,0,11140533907509,[(143, -356014324218),(47, 8441920672370)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1504492663645,0,12036762602977,[(175, 531512340065),(159, -415350044921),(63, 8442741966187)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1444335649125,0,13058356562828,[(159, 5749056719),(95, 5749056719)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,1503671369828,0,13533042328452,[(223, -474685765624),(191, 6570350536),(127, 6570350536)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨30,76751628112,0,614834318713,[(175, 10525699588796)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,821293817,0,7391644353,[(431, 607442674360),(191, 12029370958624)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 7391644353),(255, 13533042328452)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,141,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(32, 313, 245591813231528),(31, 121, 223837130088615),(30, 30, 7571939800630),(29, 192, -2577483832886584),(28, 35, -454532098923191),(27, 91, -896630847177599),(26, 30, -308199047863250),(25, 21, -201536397729492),(24, 10, -100074646412230),(23, 2, -19933430064862),(22, 66, -1210738430023106),(21, 12, -220197462673790),(20, 14, -253196918178864),(19, 3, -54387208088460),(18, 40, -731828099490946),(17, 9, -164786561478794),(16, 20, -373402671656240),(15, 6, -111774908201384),(14, 6, -111774908201384),(13, 3, -55762043571497),(12, 1, -18544723053617),(11, 11, -198878698771032),(10, 3, -54399527495715),(9, 8, -147528704054372),(8, 2, -36813986234334),(7, 3, -55310691507255),(6, 1, -18409456998618),(5, 3, -55310691507255),(4, 1, -18409456998618),(3, 2, -36863770075113),(2, 1, -18426051612211),(1, 1, -18411099586252),(0, 1, -18411920880069)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,113,[]⟩]
def batchB001 : List Choice := [⟨3,84,[]⟩]
def batchB002 : List Choice := [⟨5,71,[]⟩]
def batchB003 : List Choice := [⟨7,48,[]⟩,⟨9,45,[]⟩]
def batchB005 : List Choice := [⟨11,26,[]⟩,⟨13,24,[]⟩,⟨15,16,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨34,32,[]⟩,⟨35,22,[]⟩,⟨39,12,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,2,[]⟩]
def batchB019 : List Choice := [⟨119,2,[]⟩,⟨127,1,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB010 batchB019)))⟩
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 27, 273719615787060272307008685408698581699591830823923347914633007397399530193291009674678506888123214683376929653184226512045919606754856963555921895311758622881232480009069951374597212959661746891657116417057018302232430362334403400815631119514849038941238617138157494570479272905917833229072579505820262693993034250989754683476442683195682681801778964203260756394563408702818765202145256264855066050829983415412603564077048053924345689517270762081018969308241443906291389426939574355057990433279123606445717933746782798668438015902553953596018669284598604843604419111139226715997882072498382446591593255802187090803525503088181512396873777699815783968158396100500461151886502775556660112490397733471313237947784110007057913622879988499642549831403840451901256375197644327668143061745719278909068416937508454168656608129188046567138244928880287820296595301282978788322594229407412857576752112264457573239518703105675092876600874567561420030740377308238893370916017395289590689382432)] 18 24923649892853488377096136851584723424795851016376749660162)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 14, 83088828947855383418018866380269882080554280577517357130600614019313623489620720355569249953809877948848781415664096954061599264721267155840739051788299953304073360031432245674495403876143153489538592730224582142025091392063133200441403793291453462534758188842500267091615632998231880507596541223183130219075421584003747582391233613391734032059177998806155945580655844309174449802194714674253067994547790231868088459694407468066324313340563255767303908500274479712136044664785326151189679914689557061917782752268320)] 2 260215),(Sparse.frame 127 [(36028797018963968, 27, 273719615787060272307008685408698581699591830823923347914633007397399530193291009674678506888123214683376929653184226512045919606754856963555921895311758622881232480009069951374597212959661746891657116417057018302232430362334403400815631119514849038941238617138157494570479272905917833229072579505820262693993034250989754683476442683195682681801778964203260756394563408702818765202145256264855066050829983415412603564077048053924345689517270762081018969308241443906291389426939574355057990433279123606445717933746782798668438015902553953596018669284598604843604419111139226715997882072498382446591593255802187090803525503088181512396873777699815783968158396100500461151886502775556660112490397733471313237947784110007057913622879988499642549831403840451901256375197644327668143061745719278909068416937508454168656608129188046567138244928880287820296595301282978788322594229407412857576752112264457573239518703105675092876600874567561420030740377308238893370916017395289590689382432)] 9 39322586031775953467664848935)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB010 passB019)))
end NOTTKernel.R03836

namespace NOTTKernel.R03836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,13,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03836
