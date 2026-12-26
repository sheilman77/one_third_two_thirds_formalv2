import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,15,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004583286888,[],[[274580939364500000,0,1,2],[485967387405000000,0,4,5],[132874404478700000,0,6,7],[53288634375900000,4,1,2],[532886343759000000,27,8688],[5729108610000000,1,0],[5729108610000000,1,1],[5729108610000000,1,2],[5729108610000000,1,3],[5729108610000000,1,4],[5729108610000000,1,5],[5729108610000000,1,6],[5729108610000000,1,7]]⟩
def wire : List Int := (([8,6,-7430686780834,25,0,0,0,576263756471,-3197318062554,0,1,1,0,614484971436,-3197318062554,1,0,-38221214965,2,1,1,4010376026,0,1,0,572253380445,3,2,1,42231590991,0,2,2,-76442429930,1,1144506760890,5,2,1,1108004278509,-3197318062554,1,1,1758770779499,7,3,1,535750898064] ++ ([0,2,5,1716760141335,3,-1480557921219,9,2,1,613912060575,-3197318062554,1,1,1145821722,11,3,1,41658680130,0,2,9,1716760141335,3,1718732583,13,3,1,1107431367648,-3197318062554,2,9,1265251472426,5,1718732583,15,4,1,535177987203,0,3,13,2289013521780,11,-1974077228292,7,2291643444,21,3] ++ [1,1107431367648,-3197318062554,1,5,1718732583,23,4,1,535177987203,0,2,21,2289013521780,7,2291643444,29,4,1,1106858456787,-3197318062554,2,21,2291643444,13,2291643444,31,5,1,534605076342,0,3,29,2861266902225,23,2864554305,15,2864554305,39,4,1,535177987203,0,1,7,4861965517494,47,5])) ++ ([1,534605076342,0,2,39,2864554305,15,4862538428355,55,5,1,534605076342,0,2,39,2864554305,23,2864554305,63,6,1,534032165481,0,3,55,3437465166,47,3437465166,31,3437465166,79,5,1,534605076342,0,1,15,2864554305,95,6,1,534032165481,0,2,79,3437465166,31,3437465166] ++ ([111,6,1,534032165481,0,2,79,4863111339216,47,3437465166,127,7,1,533459254620,0,3,111,4010376027,95,4010376027,63,4010376027,183,6,1,1145821722,0,1,55,4529499572507,191,7,1,572910861,0,2,183,4010376027,63,5062958827127,255,8,1,0,0,2,191,4583286888] ++ [127,4267674036960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191,255],25,255,-7430686780834,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,576263756471,-3197318062554,2801438887264,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,614484971436,-3197318062554,3450134697639,[(0, -38221214965)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,4010376026,0,2229185506819,[(0, 572253380445)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,42231590991,0,2305627936749,[(2, -76442429930),(1, 1144506760890)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1108004278509,-3197318062554,5997038217237,[(1, 1758770779499)],[5,7,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,535750898064,0,4280278075902,[(5, 1716760141335),(3, -1480557921219)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,613912060575,-3197318062554,4020669345501,[(1, 1145821722)],[9,11,13,15,29,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,41658680130,0,2303909204166,[(9, 1716760141335),(3, 1718732583)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1107431367648,-3197318062554,6566999954238,[(9, 1265251472426),(5, 1718732583)],[13,15,29,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,535177987203,0,4277986432458,[(13, 2289013521780),(11, -1974077228292),(7, 2291643444)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1107431367648,-3197318062554,6566999954238,[(5, 1718732583)],[21,23,29,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,535177987203,0,4277986432458,[(21, 2289013521780),(7, 2291643444)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,1106858456787,-3197318062554,7136388780378,[(21, 2291643444),(13, 2291643444)],[29,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,534605076342,0,4275121878153,[(29, 2861266902225),(23, 2864554305),(15, 2864554305)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,535177987203,0,4277986432458,[(7, 4861965517494)],[39,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,534605076342,0,4275121878153,[(39, 2864554305),(15, 4862538428355)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,534605076342,0,4275121878153,[(39, 2864554305),(23, 2864554305)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,534032165481,0,4271684412987,[(55, 3437465166),(47, 3437465166),(31, 3437465166)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,534605076342,0,4275121878153,[(15, 2864554305)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,534032165481,0,4271684412987,[(79, 3437465166),(31, 3437465166)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,534032165481,0,4271684412987,[(79, 4863111339216),(47, 3437465166)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,533459254620,0,4267674036960,[(111, 4010376027),(95, 4010376027),(63, 4010376027)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨22,1145821722,0,8593662915,[(55, 4529499572507)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,572910861,0,4583286888,[(183, 4010376027),(63, 5062958827127)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 4583286888),(127, 4267674036960)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(24, 115, 53194305491492),(23, 40, 36180093398285),(22, 7, 2472375443299),(21, 75, -303244672154313),(20, 19, -32691094098974),(19, 23, -137456360284970),(18, 8, -52445954077347),(17, 33, -133397995972394),(16, 7, -29234121564250),(15, 11, -19187842852181),(14, 3, -5627873430149),(13, 15, -85089467906441),(12, 3, -27204426926415),(11, 4, -23626300014236),(10, 1, -8905736546271),(9, 8, -52468870511787),(8, 2, -18305565310476),(7, 3, -19006841632804),(6, 1, -10665080236631),(5, 3, -20213769982631),(4, 1, -8907455278854),(3, 2, -13259277065228),(2, 1, -6858433400389),(1, 1, -10666226058353),(0, 1, -10628004843388)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,183,[]⟩]
def batchB001 : List Choice := [⟨3,69,[]⟩]
def batchB002 : List Choice := [⟨5,36,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,57,[]⟩,⟨11,14,[]⟩,⟨13,16,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 412602779443667957573202219955304037330410165626110776827953696134178788183533440320971830886419783513131866144095308267139111882354074647141359125129868566162837232337954672153015328244201343463297432817698709768626847825578083485865312976090038667213553096344484034083780717670784706638907754266827984238728976444096591233462821357186894412179696507836303344113728129810135467599126337492037155952935056191724432605172912558226745682972599846659979370639862187344853550355034555203996094371376286548068139002326119013072897067561456017801676497782523917216506500267124890542368004138946692708462277230322910530005491736)] 9 29413016363721667440684308482)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 9, 114689563932927305225574662945774052617227684054059028423662354765443287985295842161521823879023223070465345214122628202976953232217961272160374344798359973175986700262953297968065188339716824955237364775736705836444722649379143748920179950568656109131358660135220735596335863554711061878713980612723732205545799704)] 1 95),(Sparse.frame 126 [(9007199254740992, 18, 8294614168350855044396666504674654221799016425843928358369161046538551892189943859762654750677616779744116515276135733153458988219820246204000767407160120513372973966655939812897587298846782883571093666499036848338199790720588052484164271037928503101816366315279589355415648567485711973818166856897771906647812186435364275501443150673502228287990225692662360881914703713315891778806522084139355345493132110035777307263116999443675648276458833302634603868775815542961694353893607699894963196739073936606090311555281543901180441798688776278347734414895066595344569816291182958483716036821074876176218327592336746409442027765833752)] 3 398620703),(Sparse.frame 127 [(4503599627370496, 18, 412602779443667957573202219955304037330410165626110776827953696134178788183533440320971830886419783513131866144095308267139111882354074647141359125129868566162837232337954672153015328244201343463297432817698709768626847825578083485865312976090038667213553096344484034083780717670784706638907754266827984238728976444096591233462821357186894412179696507836303344113728129810135467599126337492037155952935056191724432605172912558226745682972599846659979370639862187344853550355034555203996094371376286548068139002326119013072897067561456017801676497782523917216506500267124890542368004138946692708462277230322910530005491736)] 8 14361824396348470430021635)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 183 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 87 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R03487

namespace NOTTKernel.R03487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,15,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03487
