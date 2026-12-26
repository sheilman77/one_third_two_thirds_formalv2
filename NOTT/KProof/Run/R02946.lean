import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001046168104,[],[[324984983250200000,0,2,3],[365250949170000000,0,3,4],[251621628625300000,0,4,5],[38301367344800000,0,6,7],[1985414871100000000,1,7],[1307710130000000,1,0],[1307710130000000,1,1],[1307710130000000,1,2],[1307710130000000,1,3],[1307710130000000,1,4],[1307710130000000,1,5],[1307710130000000,1,6]]⟩
def wire : List Int := (([8,2,-5134045201797,25,0,0,0,199456884201,0,0,1,1,0,199326113188,0,1,0,130771013,2,1,1,199326113188,0,1,0,130771013,3,2,1,199195342175,0,2,2,261542026,1,261542026,5,2,1,199195342175,0,1,1,261542026,7,3,1,199064571162] ++ ([0,2,5,392313039,3,392313039,9,2,1,199195342175,0,1,1,3250111374528,11,3,1,199064571162,0,2,9,392313039,3,3250242145541,13,3,1,199064571162,0,2,9,392313039,5,392313039,15,4,1,198933800149,0,3,13,523084052,11,523084052,7,523084052,19,3] ++ [1,199064571162,0,1,3,3652901804739,23,4,1,198933800149,0,2,19,523084052,7,3653032575752,27,4,1,198933800149,0,2,19,3250372916554,11,523084052,31,5,1,198803029136,0,3,27,653855065,23,653855065,15,653855065,39,4,1,198933800149,0,1,7,2516739370305,47,5])) ++ ([1,198803029136,0,2,39,653855065,15,2516870141318,55,5,1,198803029136,0,2,39,3653163346765,23,653855065,63,6,1,198672258123,0,3,55,784626078,47,784626078,31,784626078,87,5,1,198803029136,0,1,23,653855065,95,6,1,198672258123,0,2,87,784626078,31,784626078] ++ ([119,6,1,198672258123,0,2,87,784626078,55,784626078,127,7,1,198541487110,0,3,119,915397091,95,915397091,63,915397091,175,6,1,261542026,0,1,47,1574262596108,191,7,1,130771013,0,2,175,915397091,63,1772804083218,255,8,1,0,0,2,191,1046168104] ++ [127,1588331896880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191,255],25,255,-5134045201797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199456884201,0,1591993485244,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,199326113188,0,1591862714231,[(0, 130771013)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,199326113188,0,1591862714231,[(0, 130771013)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,199195342175,0,1591601172205,[(2, 261542026),(1, 261542026)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,199195342175,0,1591601172205,[(1, 261542026)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,199064571162,0,1591208859166,[(5, 392313039),(3, 392313039)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,199195342175,0,1591601172205,[(1, 3250111374528)],[9,11,13,15,27,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,199064571162,0,1591208859166,[(9, 392313039),(3, 3250242145541)],[11,15,27,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,199064571162,0,1591208859166,[(9, 392313039),(5, 392313039)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,198933800149,0,1590685775114,[(13, 523084052),(11, 523084052),(7, 523084052)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,199064571162,0,1591208859166,[(3, 3652901804739)],[19,23,27,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,198933800149,0,1590685775114,[(19, 523084052),(7, 3653032575752)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,198933800149,0,1590685775114,[(19, 3250372916554),(11, 523084052)],[27,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,198803029136,0,1590031920049,[(27, 653855065),(23, 653855065),(15, 653855065)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,198933800149,0,1576878016368,[(7, 2516739370305)],[39,47,55,63,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,198803029136,0,1576224161303,[(39, 653855065),(15, 2516870141318)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,198803029136,0,1590031920049,[(39, 3653163346765),(23, 653855065)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,198672258123,0,1589247293971,[(55, 784626078),(47, 784626078),(31, 784626078)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,198803029136,0,1590031920049,[(23, 653855065)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,198672258123,0,1589247293971,[(87, 784626078),(31, 784626078)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,198672258123,0,1589247293971,[(87, 784626078),(55, 784626078)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,198541487110,0,1588331896880,[(119, 915397091),(95, 915397091),(63, 915397091)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,261542026,0,1961565195,[(47, 1574262596108)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,130771013,0,1046168104,[(175, 915397091),(63, 1772804083218)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 1046168104),(127, 1588331896880)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(24, 121, 11403415906572),(23, 48, 9550222296604),(22, 11, 1541747033357),(21, 73, -114145250931264),(20, 13, -11675614885953),(19, 23, -44941114849134),(18, 5, -7397870724510),(17, 37, -57595345183820),(16, 8, -4287944300457),(15, 11, -15775141523831),(14, 3, -7849563616242),(13, 18, -37561290524418),(12, 5, -2109419312425),(11, 5, -7401139999835),(10, 2, -2961502168038),(9, 8, -28062500603328),(8, 2, -7016671318936),(7, 3, -5650232229651),(6, 1, -1883803056256),(5, 3, -15399781727157),(4, 1, -5133652888758),(3, 2, -10267305777516),(2, 1, -5133914430784),(1, 1, -5133914430784),(0, 1, -5134045201797)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,52,[]⟩,⟨3,28,[]⟩]
def hB002P00000_1 : List Nat := [62]
def batchB002 : List Choice := [⟨5,115,(HAppend.hAppend hB002P00000_1 [])⟩]
def batchB003 : List Choice := [⟨7,29,[]⟩,⟨9,26,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,30,[]⟩,⟨15,11,[]⟩,⟨19,0,[]⟩,⟨23,4,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 96910636790418069950227638484595064890510696283807954327632824533339105857620506795313993188171831907180247761015747583172917903548926739362633286433112656338630175911713841223837660423440009940640797536932767228198123098168109479532586450753165573305349364729841537292235008462935970807572494926311790164461383105689529679807215974886373119426427224770753188233970320547603046889517113745572671712761104103711556037418931178213377772127579711340163884615157910450006727671440258284594689799495279383838401438829875051346247861885332952869415069143005273751540138008)] 9 29414225880125463576589645829)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 9, 3722250911871546095519622843353041861160127591766471515148404917193711490696079701082245851139076407881121245495563301100442110062434724648088855383078582248865775651227151696097834831254918615415105228082424716405716113867433749161032327141260005362225823770488520582042103273907061202806641275180142616)] 6 4577329020445718543),(Sparse.frame 127 [(1125899906842624, 17, 96910636790418069950227638484595064890510696283807954327632824533339105857620506795313993188171831907180247761015747583172917903548926739362633286433112656338630175911713841223837660423440009940640797536932767228198123098168109479532586450753165573305349364729841537292235008462935970807572494926311790164461383105689529679807215974886373119426427224770753188233970320547603046889517113745572671712761104103711556037418931178213377772127579711340163884615157910450006727671440258284594689799495279383838401438829875051346247861885332952869415069143005273751540138008)] 5 1672005162170391)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 115 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB006))
end NOTTKernel.R02946

namespace NOTTKernel.R02946
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02946
