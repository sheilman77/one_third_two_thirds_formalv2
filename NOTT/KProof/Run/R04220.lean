import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028498955063,[],[[128190703795700000,4,3,4],[42138503636980000,7,4,5],[2939546040290000000,1,6],[31025508497160000000,1,7],[1114861883365000000000,5,5,7],[35623693830000000,1,0],[35623693830000000,1,1],[35623693830000000,1,2],[35623693830000000,1,3],[35623693830000000,1,4],[35623693830000000,1,5]]⟩
def wire : List Int := (([8,2,-29698837248534,32,0,0,0,3417879670040,0,0,1,1,0,3507640133021,0,1,0,-89760462981,2,1,1,3414317300657,0,1,0,3562369383,3,2,1,5666292154901,0,2,2,-4503949708488,1,-4317304043760,5,2,1,3504077763638,0,1,1,7124738766,7,3,1,5756052617882] ++ ([0,2,5,-6755924562732,3,-269281388943,9,2,1,2128847893318,0,1,1,2757584479406,11,3,1,4287499915198,0,2,9,-6475956065640,3,4136376719109,13,3,1,2125285523935,0,2,9,10687108149,5,4136376719109,15,4,1,4377260378179,0,3,13,-9007899416976,11,-359041851924,7,5515168958812,23,4] ++ [1,1679871582498,0,1,7,16304724141536,31,5,1,301079342795,0,2,23,6893961198515,15,20380905176920,35,3,1,7646856382486,0,1,3,-5941692682755,39,4,1,7736616845467,0,2,35,-359041851924,7,-7922256910340,43,4,1,6268064142783,0,2,35,5515168958812,11,-7922256910340,47,5,1,6357824605764])) ++ (([0,3,43,-448802314905,39,6893961198515,15,-9902821137925,55,5,1,3660435810083,0,2,39,20380905176920,23,-9902821137925,63,6,1,2281643570380,0,3,55,8272753438218,47,24457086212304,31,-11883385365510,69,3,1,3210123159609,0,1,5,881863812087,71,4,1,5462098013853,0,2,69,-9007899416976,7,1175818416116] ++ [77,4,1,1831330919906,0,2,69,5515168958812,13,1175818416116,79,5,1,4083305774150,0,3,77,-11259874271220,71,6893961198515,15,1469773020145,87,5,1,1385916978469,0,2,71,20380905176920,23,1469773020145,95,6,1,7124738766,0,3,87,8272753438218,79,24457086212304,31,1763727624174,103,5,1,7442662241438]) ++ ([0,2,71,-9902821137925,39,1469773020145,111,6,1,6063870001735,0,3,103,8272753438218,79,-11883385365510,47,1763727624174,119,6,1,3366481206054,0,3,103,24457086212304,87,-11883385365510,55,1763727624174,127,7,1,1987688966351,0,4,119,9651545677921,111,28533267247688,95,-13863949593095,63,2057682228203,175,6,1,4370135639413] ++ [0,1,47,11926133798106,191,7,1,293954604029,0,2,175,28533267247688,63,13913822764457,239,7,1,4076181035384,0,2,175,2057682228203,111,13913822764457,255,8,1,0,0,3,239,32609448283072,191,2351636832232,127,15901511730808])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255],32,255,-29698837248534,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3417879670040,0,17852806646405,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3507640133021,0,17942567109386,[(0, -89760462981)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,3414317300657,0,22226744004507,[(0, 3562369383)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5666292154901,0,26730693712995,[(2, -4503949708488),(1, -4317304043760)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3504077763638,0,19310672240940,[(1, 7124738766)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5756052617882,0,26999975101938,[(5, -6755924562732),(3, -269281388943)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2128847893318,0,15184982629980,[(1, 2757584479406)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4287499915198,0,23823153086883,[(9, -6475956065640),(3, 4136376719109)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2125285523935,0,15174295521831,[(9, 10687108149),(5, 4136376719109)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4377260378179,0,24182194938807,[(13, -9007899416976),(11, -359041851924),(7, 5515168958812)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1679871582498,0,10695250960402,[(7, 16304724141536)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,301079342795,0,3801289761887,[(23, 6893961198515),(15, 20380905176920)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7646856382486,0,44560076359903,[(3, -5941692682755)],[35,39,43,47,55,63,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7736616845467,0,44919118211827,[(35, -359041851924),(7, -7922256910340)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6268064142783,0,40273743494088,[(35, 5515168958812),(11, -7922256910340)],[43,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6357824605764,0,40722545808993,[(43, -448802314905),(39, 6893961198515),(15, -9902821137925)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3660435810083,0,24538213034907,[(39, 20380905176920),(23, -9902821137925)],[55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2281643570380,0,16265459596689,[(55, 8272753438218),(47, 24457086212304),(31, -11883385365510)],[63,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3210123159609,0,20749943037609,[(5, 881863812087)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5462098013853,0,30691220752851,[(69, -9007899416976),(7, 1175818416116)],[71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1831330919906,0,15234774078797,[(69, 5515168958812),(13, 1175818416116)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4083305774150,0,26494648350017,[(77, -11259874271220),(71, 6893961198515),(15, 1469773020145)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1385916978469,0,10310315575931,[(71, 20380905176920),(23, 1469773020145)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,7124738766,0,2037562137713,[(87, 8272753438218),(79, 24457086212304),(31, 1763727624174)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7442662241438,0,50010143621033,[(71, -9902821137925),(39, 1469773020145)],[103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6063870001735,0,44434778978496,[(103, 8272753438218),(79, -11883385365510),(47, 1763727624174)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3366481206054,0,25553057408729,[(103, 24457086212304),(87, -11883385365510),(55, 1763727624174)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1987688966351,0,15901511730808,[(119, 9651545677921),(111, 28533267247688),(95, -13863949593095),(63, 2057682228203)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,4370135639413,0,30884904079920,[(47, 11926133798106)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,293954604029,0,2351636832232,[(175, 28533267247688),(63, 13913822764457)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,4076181035384,0,32609448283072,[(175, 2057682228203),(111, 13913822764457)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 32609448283072),(191, 2351636832232),(127, 15901511730808)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(31, 251, 676413260876594),(30, 60, -1475373464217366),(29, 55, -97720927032600),(28, 18, -482978374592894),(27, 136, -1999004866020408),(26, 24, -535658531900111),(25, 42, -1613813925839320),(24, 9, -382078012236119),(23, 33, -255037829642354),(22, 7, -110295114449129),(21, 15, -462038228340843),(20, 3, -73698225747218),(19, 4, -139761139985571),(18, 1, -28899609160662),(17, 37, -643152805182999),(16, 8, -194325304560421),(15, 18, -697648782958802),(14, 5, -186464286724265),(13, 5, -210054452799573),(12, 2, -80188511708424),(11, 11, -126871057970382),(10, 3, -56466914231673),(9, 8, -254133268749614),(8, 2, -52665422377600),(7, 3, -93539342202445),(6, 1, -27031013232109),(5, 3, -105381086656281),(4, 1, -29781472972749),(3, 2, -68305126342914),(2, 1, -29695274879151),(1, 1, -29788597711515),(0, 1, -29698837248534)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,28,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,32,[]⟩,⟨11,7,[]⟩,⟨13,20,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB014 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,8,[]⟩,⟨71,6,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB014))⟩
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB014))
end NOTTKernel.R04220

namespace NOTTKernel.R04220
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04220
