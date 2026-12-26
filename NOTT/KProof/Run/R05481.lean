import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043065319273,[],[[206116692054200000,4,1,2],[27728444154220000,7,4,5],[258299433201800000,4,5,6],[94925041702000000000,5,3,6],[2488069290317000000,27,8688],[53831649090000000,1,0],[53831649090000000,1,1],[53831649090000000,1,2],[53831649090000000,1,3],[53831649090000000,1,4],[53831649090000000,1,5],[53831649090000000,1,6],[53831649090000000,1,7]]⟩
def wire : List Int := (([8,6,-19138821347133,28,0,0,0,2681187561400,-14928415741902,0,1,1,0,2920782390009,-14928415741902,1,0,-239594828609,2,1,1,464584524134,0,1,0,2216603037266,3,2,1,704179352743,0,2,2,-479189657218,1,4433206074532,5,2,1,5703745660652,-14928415741902,1,1,-5565926541286,7,3,1,3487142623386] ++ ([0,2,5,6649809111798,3,-8348889811929,9,2,1,2913591129067,-14928415741902,1,1,14382521884,11,3,1,696988091801,0,2,9,6649809111798,3,21573782826,13,3,1,5696554399710,-14928415741902,2,9,-8348889811929,5,21573782826,15,4,1,3479951362444,0,3,13,8866412149064,11,-11131853082572,7,28765043768,23,4] ++ [1,19724563602,0,1,7,13869672239136,31,5,1,12533302660,0,2,23,35956304710,15,17337090298920,37,3,1,5700170591777,-14928415741902,1,5,10725206625,39,4,1,3483567554511,0,2,37,8866412149064,7,14300275500,45,4,1,5692979330835,-14928415741902,2,37,28765043768,13,14300275500,47,5,1,3476376293569])) ++ ([0,3,45,11083015186330,39,35956304710,15,17875344375,55,5,1,16149494727,0,2,39,17337090298920,23,17875344375,63,6,1,8958233785,0,3,55,43147565652,47,20804508358704,31,21450413250,73,3,1,5398085350508,-14928415741902,1,9,-7453482664323,75,4,1,3181482313242,0,2,73,8866412149064,11,-9937976885764] ++ ([77,4,1,8181048621151,-14928415741902,2,73,-11131853082572,13,-9937976885764,79,5,1,5964445583885,0,3,77,11083015186330,75,-13914816353215,15,-12422471107205,95,6,1,2497027524101,0,2,79,20804508358704,31,-14906965328646,109,5,1,8177473552276,-14928415741902,2,77,17875344375,45,-12422471107205,111,6,1,5960870515010,0,3] ++ [109,13299618223596,79,21450413250,47,-14906965328646,127,7,1,2493452455226,0,3,111,24271926418488,95,25025482125,63,-17391459550087,223,7,1,3575068875,0,1,95,17454167186582,255,8,1,0,0,2,223,28600551000,127,19947619641808])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,223,255],28,255,-19138821347133,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2681187561400,-14928415741902,9869954520901,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2920782390009,-14928415741902,12565747215385,[(0, -239594828609)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,223,255]⟩] [⟨2,464584524134,0,7653351483635,[(0, 2216603037266)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,704179352743,0,8132541140853,[(2, -479189657218),(1, 4433206074532)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5703745660652,-14928415741902,23131240064580,[(1, -5565926541286)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3487142623386,0,16481430952782,[(5, 6649809111798),(3, -8348889811929)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2913591129067,-14928415741902,15430848737082,[(1, 14382521884)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,696988091801,0,8781039625284,[(9, 6649809111798),(3, 21573782826)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5696554399710,-14928415741902,28779304856920,[(9, -8348889811929),(5, 21573782826)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3479951362444,0,19912892707856,[(13, 8866412149064),(11, -11131853082572),(7, 28765043768)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,19724563602,0,2611758713646,[(7, 13869672239136)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,12533302660,0,2575802408936,[(23, 35956304710),(15, 17337090298920)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,5700170591777,-14928415741902,28802810105357,[(5, 10725206625)],[37,39,45,47,55,63,109,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3483567554511,0,19936397956293,[(37, 8866412149064),(7, 14300275500)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5692979330835,-14928415741902,34443683636755,[(37, 28765043768),(13, 14300275500)],[45,47,63,109,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3476376293569,0,23360668450425,[(45, 11083015186330),(39, 35956304710),(15, 17875344375)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,16149494727,0,2599307657373,[(39, 17337090298920),(23, 17875344375)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,8958233785,0,2556160091721,[(55, 43147565652),(47, 20804508358704),(31, 21450413250)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,5398085350508,-14928415741902,33238871892135,[(9, -7453482664323)],[73,75,77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,3181482313242,0,24372459743071,[(73, 8866412149064),(11, -9937976885764)],[75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,8181048621151,-14928415741902,49370291282616,[(73, -11131853082572),(13, -9937976885764)],[77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5964445583885,0,38287276096286,[(77, 11083015186330),(75, -13914816353215),(15, -12422471107205)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2497027524101,0,17482767737582,[(79, 20804508358704),(31, -14906965328646)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,8177473552276,-14928415741902,57519164283892,[(77, 17875344375),(45, -12422471107205)],[109,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5960870515010,0,44219546060296,[(109, 13299618223596),(79, 21450413250),(47, -14906965328646)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2493452455226,0,19947619641808,[(111, 24271926418488),(95, 25025482125),(63, -17391459550087)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,3575068875,0,28600551000,[(95, 17454167186582)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 28600551000),(127, 19947619641808)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,223]⟩
def initial : Sparse.Cells := [(27, 121, 515416523263446),(26, 26, 28802779066491),(25, 95, -1409153736100805),(24, 36, -1182182319456374),(23, 6, -314757241627796),(22, 26, -425005567784641),(21, 15, -505602492715251),(20, 3, -155246262797976),(19, 4, -92782729871112),(18, 1, -41745932060083),(17, 33, -102487697307737),(16, 7, -39691163183392),(15, 15, -307908065175375),(14, 3, -122297191541330),(13, 4, -83363235832222),(12, 1, -39862033252305),(11, 11, -67494081834844),(10, 3, -25729914579975),(9, 8, -180568758560359),(8, 2, -82492523883793),(7, 3, -45017695044703),(6, 1, -34292449395760),(5, 3, -67338931297383),(4, 1, -39872758458930),(3, 2, -32346618068295),(2, 1, -16922218309867),(1, 1, -34306831917644),(0, 1, -34067237089035)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,110,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,69,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩]
def batchB016 : List Choice := [⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB016)))⟩
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 1169575699421103757944732813174354452258761242861974088696696189022825516462253865820943388425132276806791807329310943909540351055572907783662305883945105830723108829473400036208505083327910101240250708997666308458318789697840873893913603283102511984430325364358024823008187458731533764589139561637632327034940142856866102203955525532363424529191939284413922745302893909664880396204564222250668218910771067566490527019445973573880227339714198996545822334516819176388282581638784882487867065549964067636746408830043318876244727361698115794573596161114221339216866701046707257661958866977928975022915692679450337145598242824861153993754856513563)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 526993451172276961156620389419542155700251871499824616426815935038466837799151735353107561231461424584396798050915431674995506826216721598926451178051360445608192080471311952878208432305502042089252858056731)] 1 63),(Sparse.frame 126 [(18014398509481984, 8, 750267293758142287842556170415833139883145616939485630689114237050893555728125417764060898328313836367840548417802933243886617109474843611290553839515140633275467903009419533308761785863275816069068523197991063666108093148588075496237487481659832057299306915197444918206209884459035)] 2 129079),(Sparse.frame 127 [(18014398509481984, 18, 1169575699421103757944732813174354452258761242861974088696696189022825516462253865820943388425132276806791807329310943909540351055572907783662305883945105830723108829473400036208505083327910101240250708997666308458318789697840873893913603283102511984430325364358024823008187458731533764589139561637632327034940142856866102203955525532363424529191939284413922745302893909664880396204564222250668218910771067566490527019445973573880227339714198996545822334516819176388282581638784882487867065549964067636746408830043318876244727361698115794573596161114221339216866701046707257661958866977928975022915692679450337145598242824861153993754856513563)] 5 1108780364412959)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB016)))
end NOTTKernel.R05481

namespace NOTTKernel.R05481
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05481
