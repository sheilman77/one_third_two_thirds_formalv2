import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005866146567,[],[[315012274421900000,3,3,4,3],[33952880167400000,2,6,7],[30206969082140000,7,7,8],[315012274421900000,6,8],[6517940630000000,1,0],[6517940630000000,1,1],[6517940630000000,1,2],[6517940630000000,1,3],[6517940630000000,1,4],[6517940630000000,1,5],[6517940630000000,1,6],[6517940630000000,1,7],[6517940630000000,1,8]]⟩
def wire : List Int := (([9,2,-30324411525807,31,0,0,0,3155988890784,0,0,1,1,0,3448298511934,0,1,0,-292309621150,2,1,1,4199092728470,0,1,0,-1043103837686,3,2,1,4491402349620,0,2,2,-584619242300,1,-2086207675372,5,2,1,3447646717871,0,1,1,1303588126,7,3,1,4490750555557] ++ ([0,2,5,-3129311513058,3,1955382189,9,2,1,4562558440,0,1,1,6887471906988,11,3,1,1047666396126,0,2,9,-3129311513058,3,10331207860482,13,3,1,3910764377,0,2,9,1955382189,5,10331207860482,15,4,1,1047014602063,0,3,13,-4172415350744,11,2607176252,7,13774943813976,23,4] ++ [1,7640221505713,0,1,7,-12597883800624,31,5,1,4196485552219,0,2,23,17218679767470,15,-15747354750780,55,5,1,7639569711650,0,1,23,3258970315,63,6,1,4195833758156,0,2,55,20662415720964,31,3910764378,95,6,1,3516776154808,0,1,31,4078256384466,127,7,1,3516124360745,0,2])) ++ (([95,4562558441,63,4757965781877,191,7,1,1102748442691,0,1,63,21651597208255,255,8,1,423039045280,0,2,191,5437675179288,127,24744682523720,258,2,1,3776053683190,0,1,2,846078090560,259,3,1,4068363304340,0,2,258,-876928863450,3,1269117135840,263,4,1,4067711510277,0,2,259,2607176252] ++ [7,1692156181120,267,4,1,624627350846,0,2,259,13774943813976,11,1692156181120,271,5,1,623975556783,0,3,267,3258970315,263,17218679767470,15,2115195226400,279,5,1,7217182460433,0,2,263,-15747354750780,23,2115195226400,287,6,1,3773446506939,0,3,279,20662415720964,271,-18896825700936,31,2538234271680,311,6]) ++ ([1,7216530666370,0,2,279,3910764378,55,2538234271680,319,7,1,3772794712876,0,3,311,24106151674458,287,4562558441,63,2961273316960,351,7,1,3093737109528,0,2,287,4757965781877,95,2961273316960,383,8,1,3093085315465,0,3,351,5214352504,319,5437675179288,127,3384312362240,447,8,1,679709397411,0,2] ++ [319,24744682523720,191,3384312362240,511,9,1,0,0,3,447,6117384576699,383,27837767839185,255,3807351407520])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,258,259,263,267,271,279,287,311,319,351,383,447,511],31,511,-30324411525807,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3155988890784,0,16509701501607,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,258,259,263,267,271,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,3448298511934,0,16802011122757,[(0, -292309621150)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,259,263,267,271,279,287,311,319,351,383,447,511]⟩] [⟨2,4199092728470,0,23411807727541,[(0, -1043103837686)],[2,3,7,11,15,23,31,55,63,95,127,191,255,258,259,263,267,271,279,287,311,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4491402349620,0,23996426969841,[(2, -584619242300),(1, -2086207675372)],[3,7,11,15,23,31,55,63,95,127,191,255,259,263,267,271,279,287,311,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3447646717871,0,20243791694062,[(1, 1303588126)],[5,7,13,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4490750555557,0,27859942998300,[(5, -3129311513058),(3, 1955382189)],[7,15,23,31,55,63,95,127,191,255,263,271,279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4562558440,0,9914539215769,[(1, 6887471906988)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1047666396126,0,13665219109359,[(9, -3129311513058),(3, 10331207860482)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3910764377,0,9912583833580,[(9, 1955382189),(5, 10331207860482)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1047014602063,0,14084999184324,[(13, -4172415350744),(11, 2607176252),(7, 13774943813976)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,7640221505713,0,48119214326911,[(7, -12597883800624)],[23,31,55,63,95,127,191,255,279,287,311,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4196485552219,0,30900534559441,[(23, 17218679767470),(15, -15747354750780)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7639569711650,0,51559039516027,[(23, 3258970315)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4195833758156,0,30896623795063,[(55, 20662415720964),(31, 3910764378)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,3516776154808,0,28556596489681,[(31, 4078256384466)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3516124360745,0,28552033931240,[(95, 4562558441),(63, 4757965781877)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,1102748442691,0,9245026586808,[(63, 21651597208255)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,423039045280,0,3807351407520,[(191, 5437675179288),(127, 24744682523720)],[255,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,3776053683190,0,24871077878765,[(2, 846078090560)],[258,259,263,267,271,279,287,311,319,351,383,447,511]⟩] [⟨19,4068363304340,0,25748006742215,[(258, -876928863450),(3, 1269117135840)],[259,263,267,271,279,287,311,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,4067711510277,0,29188483725394,[(259, 2607176252),(7, 1692156181120)],[263,271,279,287,311,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,624627350846,0,11973062928239,[(259, 13774943813976),(11, 1692156181120)],[267,271,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,623975556783,0,11969803957924,[(267, 3258970315),(263, 17218679767470),(15, 2115195226400)],[271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7217182460433,0,51529045379824,[(263, -15747354750780),(23, 2115195226400)],[279,287,311,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3773446506939,0,30866629658860,[(279, 20662415720964),(271, -18896825700936),(31, 2538234271680)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,7216530666370,0,54968218774877,[(279, 3910764378),(55, 2538234271680)],[311,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3772794712876,0,30862067100419,[(311, 24106151674458),(287, 4562558441),(63, 2961273316960)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3093737109528,0,27842982191689,[(287, 4757965781877),(95, 2961273316960)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3093085315465,0,27837767839185,[(351, 5214352504),(319, 5437675179288),(127, 3384312362240)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,679709397411,0,6117384576699,[(319, 24744682523720),(191, 3384312362240)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 6117384576699),(383, 27837767839185),(255, 3807351407520)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,258,259,263,267,271,279,287,311,319,351,383,447]⟩
def initial : Sparse.Cells := [(30, 261, 135027076481292),(29, 80, -485785607743493),(28, 142, -3758768934522264),(27, 51, -1453831275087202),(26, 66, -2004504794316347),(25, 12, -539684719451445),(24, 40, -1330801629753882),(23, 9, -411154862919327),(22, 20, -364809467968905),(21, 6, -117965103767722),(20, 6, -186826786956342),(19, 3, -93515195292825),(18, 1, -30521437272933),(17, 39, -211258885446421),(16, 14, -161810233064026),(15, 25, -744193167985427),(14, 11, -345922283094960),(13, 14, -464932593979596),(12, 3, -136179756226560),(11, 11, -390783103324086),(10, 3, -136189533137505),(9, 8, -180270771482751),(8, 2, -44011503556129),(7, 3, -70851208460185),(6, 1, -23729249239969),(5, 3, -98395881735633),(4, 1, -30615417558831),(3, 2, -64655063428122),(2, 1, -31367515363493),(1, 1, -30616721146957),(0, 1, -30324411525807)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,18,[]⟩,⟨5,22,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,90,[76,78,80,81]⟩]
def batchB005 : List Choice := [⟨11,25,[]⟩,⟨13,20,[]⟩,⟨15,9,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[2,3]⟩,⟨255,3,[1,2]⟩,⟨258,7,[]⟩,⟨259,6,[]⟩,⟨263,2,[]⟩]
def batchB019 : List Choice := [⟨267,5,[]⟩,⟨271,2,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB004) (HAppend.hAppend batchB005 batchB019))⟩
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB004) (Sparse.both passB005 passB019))
end NOTTKernel.R06469

namespace NOTTKernel.R06469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06469
