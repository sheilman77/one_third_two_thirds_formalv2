import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038370641265,[],[[13508302081350000,7,4,5],[185207046554700000,4,5,6],[33985496631590000,7,6,7],[18563338701320000000,1,8],[1546479197612000000000,5,7,8],[42634045850000000,1,0],[42634045850000000,1,1],[42634045850000000,1,2],[42634045850000000,1,3],[42634045850000000,1,4],[42634045850000000,1,5],[42634045850000000,1,6],[42634045850000000,1,7]]⟩
def wire : List Int := ((([9,7,-17128961203378,34,0,0,0,1890441106808,0,0,1,1,0,1886177702223,0,1,0,4263404585,2,1,0,1886177702223,0,1,0,4263404585,3,2,1,1881914297638,0,2,2,8526809170,1,8526809170,5,2,1,2352493875762,0,1,1,-932632347078,7,3,1,2348230471177] ++ [0,2,5,12790213755,3,-1398948520617,11,3,1,4268839609444,0,1,3,-7160775935418,15,4,1,4869986512875,0,2,11,-2404587613724,7,-10087024166792,21,3,1,661651414811,0,1,5,5072527382853,23,4,1,657388010226,0,2,21,17053618340,7,6763369843804,31,5,1,3179144051924,0,2]) ++ ([23,-12608780208490,15,8454212304755,37,3,1,1712159483874,0,1,5,1921003175664,39,4,1,1707896079289,0,2,37,17053618340,7,2561337567552,47,5,1,4229652120987,0,2,39,-12608780208490,15,3201671959440,53,4,1,21317022923,0,2,37,6763369843804,21,2561337567552,55,5,1,17053618338,0,3] ++ [53,21317022925,39,8454212304755,23,3201671959440,63,6,1,2538809660036,0,3,55,-15130536250188,47,10145054765706,31,3842006351328,79,5,1,2339703662009,0,1,15,12651414254330,95,6,1,648861201058,0,2,79,10145054765706,31,15181697105196,111,6,1,1699369270121,0,2,79,3842006351328,47,15181697105196,127,7])) ++ (([1,8526809170,0,3,111,11835897226657,95,4482340743216,63,17711979956062,139,4,1,4570167472794,0,1,11,-1205311453400,143,5,1,5171314376225,0,2,139,-3005734517155,15,-1506639316750,159,6,1,3480471915274,0,2,143,10145054765706,31,-1807967180100,175,6,1,4530979984337,0,2,143,3842006351328,47,-1807967180100] ++ [191,7,1,2840137523386,0,3,175,11835897226657,159,4482340743216,63,-2109295043450,207,6,1,2641031525359,0,2,143,15181697105196,79,-1807967180100,223,7,1,950189064408,0,3,207,11835897226657,159,17711979956062,95,-2109295043450,239,7,1,2000697133471,0,3,207,4482340743216,175,17711979956062,111,-2109295043450,255,8]) ++ ([1,309854672520,0,4,239,13526739687608,223,5122675135104,191,20242262806928,127,-2410622906800,415,7,1,3170617242754,0,1,159,2168982707640,447,8,1,2530282850866,0,2,415,5122675135104,191,2478837380160,479,8,1,640334391888,0,2,415,20242262806928,223,2478837380160,511,9,1,0,0,3,479,5763009526992] ++ [447,22772545657794,255,2788692052680])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511],34,511,-17128961203378,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1890441106808,0,9686325882591,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨1,1886177702223,0,9682062478006,[(0, 4263404585)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,1886177702223,0,11534132943551,[(0, 4263404585)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511]⟩] [⟨3,1881914297638,0,11525606134381,[(2, 8526809170),(1, 8526809170)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2352493875762,0,10614694825084,[(1, -932632347078)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2348230471177,0,12924554654998,[(5, 12790213755),(3, -1398948520617)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4268839609444,0,25252291295408,[(3, -7160775935418)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4869986512875,0,27656878909132,[(11, -2404587613724),(7, -10087024166792)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,661651414811,0,5542167442231,[(5, 5072527382853)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,657388010226,0,6161184811194,[(21, 17053618340),(7, 6763369843804)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3179144051924,0,20042106994292,[(23, -12608780208490),(15, 8454212304755)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1712159483874,0,9744199718483,[(5, 1921003175664)],[37,39,47,53,55,63,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1707896079289,0,11413725156509,[(37, 17053618340),(7, 2561337567552)],[39,47,55,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4229652120987,0,27395663477733,[(39, -12608780208490),(15, 3201671959440)],[47,63,111,127,175,191,239,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,21317022923,0,2980829874679,[(37, 6763369843804),(21, 2561337567552)],[53,55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,17053618338,0,2959512851754,[(53, 21317022925),(39, 8454212304755),(23, 3201671959440)],[55,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2538809660036,0,18090049101942,[(55, -15130536250188),(47, 10145054765706),(31, 3842006351328)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2339703662009,0,15005464654802,[(15, 12651414254330)],[79,95,111,127,207,223,239,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,648861201058,0,4860409889096,[(79, 10145054765706),(31, 15181697105196)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1699369270121,0,12213966372537,[(79, 3842006351328),(47, 15181697105196)],[111,127,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,8526809170,0,378069145880,[(111, 11835897226657),(95, 4482340743216),(63, 17711979956062)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,4570167472794,0,31923227002482,[(11, -1205311453400)],[139,143,159,175,191,207,223,239,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5171314376225,0,34928961519637,[(139, -3005734517155),(15, -1506639316750)],[143,159,175,191,207,223,239,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,3480471915274,0,25623347143846,[(143, 10145054765706),(31, -1807967180100)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4530979984337,0,34027411696350,[(143, 3842006351328),(47, -1807967180100)],[175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2840137523386,0,23030954859608,[(175, 11835897226657),(159, 4482340743216),(63, -2109295043450)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2641031525359,0,19747264414441,[(143, 15181697105196),(79, -1807967180100)],[207,223,239,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,950189064408,0,7911367187784,[(207, 11835897226657),(159, 17711979956062),(95, -2109295043450)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2000697133471,0,16315431740288,[(207, 4482340743216),(175, 17711979956062),(111, -2109295043450)],[239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,309854672520,0,2788692052680,[(239, 13526739687608),(223, 5122675135104),(191, 20242262806928),(127, -2410622906800)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨30,3170617242754,0,26005272333920,[(159, 2168982707640)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,2530282850866,0,22772545657794,[(415, 5122675135104),(191, 2478837380160)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,640334391888,0,5763009526992,[(415, 20242262806928),(223, 2478837380160)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 5763009526992),(447, 22772545657794),(255, 2788692052680)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,415,447,479]⟩
def initial : Sparse.Cells := [(33, 334, 1367350072667122),(32, 58, -91690839756049),(31, 76, -1189018456198247),(30, 16, -308376099250711),(29, 200, 25352935527538),(28, 42, -459222019681774),(27, 42, -211302115382906),(26, 12, -181417908328424),(25, 60, -1111335401918800),(24, 16, -429221484236117),(23, 16, -343079822572951),(22, 7, -203208102905444),(21, 2, -50964516756882),(20, 56, -55603835677766),(19, 14, -156232264724517),(18, 14, -82696699890107),(17, 5, -75441849258852),(16, 28, -541065641411100),(15, 10, -84392709386908),(14, 2, -19796422321869),(13, 9, -236635721169069),(12, 4, -63510039601807),(11, 1, -16136326970207),(10, 9, -194615398406549),(9, 4, -47752418565862),(8, 1, -12984802763018),(7, 5, -138698920530502),(6, 2, -48553893850082),(5, 3, -55074778952596),(4, 1, -18057330145871),(3, 2, -34232341979246),(2, 1, -17124697798793),(1, 1, -17124697798793),(0, 1, -17128961203378)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,54,[]⟩,⟨7,12,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,26,[]⟩,⟨23,8,[]⟩,⟨31,0,[]⟩,⟨37,14,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨53,8,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08198

namespace NOTTKernel.R08198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08198
