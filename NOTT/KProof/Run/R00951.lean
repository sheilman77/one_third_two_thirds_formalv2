import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029152757655,[],[[49727853467200000,7,4,5],[1711837414730000000000,5,5,8],[2721465328000000,26,7,20000,163707],[163047396599500000000,26,8,20,177],[32391952950000000,1,0],[32391952950000000,1,1],[32391952950000000,1,2],[32391952950000000,1,3],[32391952950000000,1,4],[32391952950000000,1,5],[32391952950000000,1,6],[32391952950000000,1,7],[32391952950000000,1,8]]⟩
def wire : List Int := (([9,4,-27833640233018,33,0,0,0,3344529996204,0,0,1,1,1,3341290800909,0,1,0,3239195295,2,1,1,3341290800909,0,1,0,3239195295,3,2,1,6285874818272,0,2,2,-5889168034726,1,-5889168034726,5,2,1,3338051605614,0,1,1,6478390590,7,3,1,6282635622977] ++ ([0,2,5,-8833752052089,3,9717585885,9,2,1,3338051605614,0,1,1,6478390590,11,3,1,6282635622977,0,2,9,-8833752052089,3,9717585885,13,3,1,3334812410319,0,2,9,9717585885,5,9717585885,15,4,1,6279396427682,0,3,13,-11778336069452,11,12956781180,7,12956781180,23,4] ++ [1,70625283035,0,1,7,24848041359768,31,5,1,67386087740,0,2,23,16195976475,15,31060051699710,35,3,1,7831746140237,0,1,3,-4637613965895,39,4,1,7828506944942,0,2,35,12956781180,7,-6183485287860,43,4,1,7828506944942,0,2,35,12956781180,11,-6183485287860,47,5,1,7825267749647])) ++ (([0,3,43,16195976475,39,16195976475,15,-7729356609825,55,5,1,1616496605000,0,2,39,31060051699710,23,-7729356609825,63,6,1,1613257409705,0,3,55,19435171770,47,37272062039652,31,-9275227931790,95,6,1,64146892445,0,1,31,19435171770,127,7,1,1610018214410,0,2,95,-10821099253755,63,22674367065] ++ [159,6,1,9717585885,0,1,31,346011011130,191,7,1,1555588907850,0,2,159,-10821099253755,63,403679512985,223,7,1,6478390590,0,2,159,22674367065,95,403679512985,255,8,1,1552349712555,0,3,223,-12366970575720,191,25913562360,127,461348014840,291,4,1,6279396427682,0,1,35,6209398850220]) ++ ([295,5,1,6276157232387,0,2,291,16195976475,39,7761748562775,299,5,1,6276157232387,0,2,291,16195976475,43,7761748562775,303,6,1,6272918037092,0,3,299,19435171770,295,19435171770,47,9314098275330,311,6,1,64146892445,0,2,295,37272062039652,55,9314098275330,319,7,1,60907697150,0,3] ++ [311,22674367065,303,43484072379594,63,10866447987885,383,8,1,57668501855,0,2,319,25913562360,127,12418797700440,447,8,1,3239195295,0,2,319,461348014840,191,12418797700440,511,9,1,0,0,3,447,29152757655,383,519016516695,255,13971147412995])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447,511],33,511,-27833640233018,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3344529996204,0,18013065085509,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3341290800909,0,18009825890214,[(0, 3239195295)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447,511]⟩] [⟨2,3341290800909,0,20957649102872,[(0, 3239195295)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6285874818272,0,26846817137598,[(2, -5889168034726),(1, -5889168034726)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3338051605614,0,18003347499624,[(1, 6478390590)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6282635622977,0,26837099551713,[(5, -8833752052089),(3, 9717585885)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3338051605614,0,21264295431613,[(1, 6478390590)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6282635622977,0,33045870696360,[(9, -8833752052089),(3, 9717585885)],[11,15,31,43,47,63,95,127,159,191,223,255,299,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3334812410319,0,21254577845728,[(9, 9717585885),(5, 9717585885)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6279396427682,0,33032913915180,[(13, -11778336069452),(11, 12956781180),(7, 12956781180)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,70625283035,0,1989058191945,[(7, 24848041359768)],[23,31,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,67386087740,0,1972862215470,[(23, 16195976475),(15, 31060051699710)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,7831746140237,0,40900281895780,[(3, -4637613965895)],[35,39,43,47,55,63,127,191,255,291,295,299,303,311,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7828506944942,0,40887325114600,[(35, 12956781180),(7, -6183485287860)],[39,47,55,63,127,191,255,295,303,311,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7828506944942,0,48645206776507,[(35, 12956781180),(11, -6183485287860)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,7825267749647,0,48629010800032,[(43, 16195976475),(39, 16195976475),(15, -7729356609825)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1616496605000,0,9827273414890,[(39, 31060051699710),(23, -7729356609825)],[55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1613257409705,0,11356948760380,[(55, 19435171770),(47, 37272062039652),(31, -9275227931790)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,64146892445,0,2007856350260,[(31, 19435171770)],[95,127,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1610018214410,0,12937814217135,[(95, -10821099253755),(63, 22674367065)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,9717585885,0,1626851204340,[(31, 346011011130)],[159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1555588907850,0,12447950458095,[(159, -10821099253755),(63, 403679512985)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,6478390590,0,1604176837275,[(159, 22674367065),(95, 403679512985)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1552349712555,0,13971147412995,[(223, -12366970575720),(191, 25913562360),(127, 461348014840)],[255,511]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨24,6279396427682,0,37801433155687,[(35, 6209398850220)],[291,295,299,303,311,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,6276157232387,0,37785237179212,[(291, 16195976475),(39, 7761748562775)],[295,303,311,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6276157232387,0,43994008323859,[(291, 16195976475),(43, 7761748562775)],[299,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6272918037092,0,43974573152089,[(299, 19435171770),(295, 19435171770),(47, 9314098275330)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,64146892445,0,513175139560,[(295, 37272062039652),(55, 9314098275330)],[311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,60907697150,0,490500772495,[(311, 22674367065),(303, 43484072379594),(63, 10866447987885)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,57668501855,0,519016516695,[(319, 25913562360),(127, 12418797700440)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,3239195295,0,29152757655,[(319, 461348014840),(191, 12418797700440)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨32,0,0,0,[(447, 29152757655),(383, 519016516695),(255, 13971147412995)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,291,295,299,303,311,319,383,447]⟩
def initial : Sparse.Cells := [(32, 382, 1363929842871142),(31, 132, 557822019644543),(30, 132, 503556001004223),(29, 84, 435068845704624),(28, 15, 13909149846294),(27, 32, -1029183140092028),(26, 7, -224770719659681),(25, 7, -224770719659681),(24, 2, -64295568376248),(23, 118, -1418401916725234),(22, 22, -127822897277472),(21, 48, -512102348927761),(20, 11, -64460227862531),(19, 48, -529791873559761),(18, 11, -68052562095491),(17, 37, -343546171254370),(16, 8, -96737350974229),(15, 18, -747567562133386),(14, 5, -199316286050258),(13, 5, -199316286050258),(12, 2, -76714366076688),(11, 11, -68266348984961),(10, 3, -29533253593046),(9, 8, -287262096919020),(8, 2, -55628410122496),(7, 3, -104077377672350),(6, 1, -27823922647133),(5, 3, -104077377672350),(4, 1, -27823922647133),(3, 2, -67439138144898),(2, 1, -27830401037723),(1, 1, -27830401037723),(0, 1, -27833640233018)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,68,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩]
def batchB002 : List Choice := [⟨3,56,[]⟩]
def batchB003 : List Choice := [⟨5,75,[]⟩]
def batchB004 : List Choice := [⟨7,62,[]⟩,⟨9,24,[]⟩]
def batchB006 : List Choice := [⟨11,16,[]⟩,⟨13,33,[]⟩,⟨15,26,[]⟩]
def hB009P00000_1 : List Nat := [1,2,3,67,68,69,70]
def hB009P00000_2 : List Nat := [97,98,99,100,127,128,129,146]
def batchB009 : List Choice := [⟨23,156,(HAppend.hAppend hB009P00000_1 hB009P00000_2)⟩]
def batchB010 : List Choice := [⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨291,0,[]⟩,⟨295,0,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB009 batchB010)))⟩
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB009P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 15, 7098014185552125565065854572383332446698671726297811185448650095048359854354368380159376022763030172432063510934705694827589814237642676688837783002546116176306578178974611301248349585515358991809333408019134432510773823582879683276387153208138789246633031576440067047391898705053705695150207443306993725807191715046049040721346255070475767533844368536260963300254649220259900668918577012641855992663001691671136894007100764847126060326817210075538768331706664091109897164751010766128602133079892739008544709726637613192058946395537440)] 7 22955786847403766773783)]
theorem rootB009 : Sparse.beginGate view 23 = some sB009P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB009P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(72057594037927936, 15, 2016296541753272039735496551133440759608774191473760148606062495359149160846830095461221366200291699840488470293387277615649236712311129587312802405953719610359602500617498032622854219094719074564265894881540658419373621747712132726569702064617365586054017586807653580224626923124090275243501710186364124185271263273815226835521996477419553151774313347416791518460615471065089233631035559665149684390029501832404075384291542545336522495544708036982096843229018089885018916336131805788787252025477628651779175370544174739832273848598218279802236028321824)] 1 311),(Sparse.frame 126 [(36028797018963968, 15, 3783181161047096429374527979337635331967127914219307880204843311381529012309581323289819134330715002121623619696225401274100943939965175786772521768029807799657716967675602679452795569529140109198891697851316503686223985749549173826746013982388093223223658981042302350229259277935889484768738587993488845576581184870107762492245201221701874751705779993051717474954089951320455575593139586466407580172969313741329918364567059681486946082924909905687780444819646645518296389017971767371915535731023265840684886859797319459810251488714898892029984)] 6 11208880296583870495),(Sparse.frame 127 [(18014398509481984, 15, 7098014185552125565065854572383332446698671726297811185448650095048359854354368380159376022763030172432063510934705694827589814237642676688837783002546116176306578178974611301248349585515358991809333408019134432510773823582879683276387153208138789246633031576440067047391898705053705695150207443306993725807191715046049040721346255070475767533844368536260963300254649220259900668918577012641855992663001691671136894007100764847126060326817210075538768331706664091109897164751010766128602133079892739008544709726637613192058946395537440)] 6 11208880296583870495)]
theorem passB009P00000_1 : Sparse.Segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 :=
  FilterStep.segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB009P00000_2 : Sparse.Segment view sB009P00000_1 96 hB009P00000_2 [] 156 :=
  FilterStep.segment view sB009P00000_1 96 hB009P00000_2 [] 60 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB009 passB010)))
end NOTTKernel.R00951

namespace NOTTKernel.R00951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00951
