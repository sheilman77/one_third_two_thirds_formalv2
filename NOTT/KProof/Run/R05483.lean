import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067520010137,[],[[62027559240900000,4,1,2],[36789593058270000,7,4,5],[1992645435690000000,1,7],[1010902897969000,12,4,6],[4499037661494000000,27,8688],[84400012670000000,1,0],[84400012670000000,1,1],[84400012670000000,1,2],[84400012670000000,1,3],[84400012670000000,1,4],[84400012670000000,1,5],[84400012670000000,1,6]]⟩
def wire : List Int := (([8,6,-38423075623279,28,0,0,0,4802538277057,-26994225968964,0,1,1,0,4839254338918,-26994225968964,1,0,-36716061861,2,1,1,4128666620254,0,1,0,673871656803,3,2,1,4165382682115,0,2,2,-73432123722,1,1347743313606,5,2,1,6320339202397,-26994225968964,1,1,-2962169726958,7,3,1,5646467545594] ++ ([0,2,5,2021614970409,3,-4443254590437,9,2,1,4830814337651,-26994225968964,1,1,16880002534,11,3,1,4156942680848,0,2,9,2021614970409,3,25320003801,13,3,1,6311899201130,-26994225968964,2,9,-4443254590437,5,25320003801,15,4,1,5638027544327,0,3,13,2695486627212,11,-5924339453916,7,33760005068,23,4] ++ [1,33760005068,0,1,7,22450830162104,31,5,1,25320003801,0,2,23,42200006335,15,28063537702630,37,3,1,9990858506957,-26994225968964,1,5,-11011557913680,39,4,1,9316986850154,0,2,37,2695486627212,7,-14682077218240,45,4,1,9982418505690,-26994225968964,2,37,33760005068,13,-14682077218240,47,5,1,9308546848887])) ++ ([0,3,45,3369358284015,39,42200006335,15,-18352596522800,55,5,1,3704279309628,0,2,39,28063537702630,23,-18352596522800,63,6,1,3695839308361,0,3,55,50640007602,47,33676245243156,31,-22023115827360,73,3,1,5833277234353,-26994225968964,1,9,-3007388690106,75,4,1,5159405577550,0,2,73,2695486627212,11,-4009851586808] ++ ([77,4,1,7314362097832,-26994225968964,2,73,-5924339453916,13,-4009851586808,79,5,1,6640490441029,0,3,77,3369358284015,75,-7405424317395,15,-5012314483510,95,6,1,1027782900503,0,2,79,33676245243156,31,-6014777380212,109,5,1,10984881402392,-26994225968964,2,77,-18352596522800,45,-5012314483510,111,6,1,10311009745589,0,3] ++ [109,4043229940818,79,-22023115827360,47,-6014777380212,127,7,1,4698302205063,0,3,111,39288952783682,95,-25693635131920,63,-7017240276914,239,7,1,5612707540526,0,1,111,32888115435441,255,8,1,0,0,2,239,44901660324208,127,37586417640504])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,239,255],28,255,-38423075623279,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4802538277057,-26994225968964,24528220239455,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend [⟨1,4839254338918,-26994225968964,25275524019980,[(0, -36716061861)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,239,255]⟩] [⟨2,4128666620254,0,23854348582652,[(0, 673871656803)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,4165382682115,0,23927780706374,[(2, -73432123722),(1, 1347743313606)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6320339202397,-26994225968964,30392650267220,[(1, -2962169726958)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5646467545594,0,28371035296811,[(5, 2021614970409),(3, -4443254590437)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4830814337651,-26994225968964,30038818347495,[(1, 16880002534)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4156942680848,0,28017203377086,[(9, 2021614970409),(3, 25320003801)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6311899201130,-26994225968964,36637029458214,[(9, -4443254590437),(5, 25320003801)],[13,15,31,45,47,63,77,79,95,109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5638027544327,0,33941542831002,[(13, 2695486627212),(11, -5924339453916),(7, 33760005068)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,33760005068,0,5920205134707,[(7, 22450830162104)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,25320003801,0,5878005128372,[(23, 42200006335),(15, 28063537702630)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,9990858506957,-26994225968964,61378841701034,[(5, -11011557913680)],[37,39,45,47,55,63,109,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,9316986850154,0,58683355073822,[(37, 2695486627212),(7, -14682077218240)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9982418505690,-26994225968964,67614780890761,[(37, 33760005068),(13, -14682077218240)],[45,47,63,109,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,9308546848887,0,64245422606746,[(45, 3369358284015),(39, 42200006335),(15, -18352596522800)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3704279309628,0,30619817371192,[(39, 28063537702630),(23, -18352596522800)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3695839308361,0,30569177363590,[(55, 50640007602),(47, 33676245243156),(31, -22023115827360)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,5833277234353,-26994225968964,40859090061557,[(9, -3007388690106)],[73,75,77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5159405577550,0,38163603434345,[(73, 2695486627212),(11, -4009851586808)],[75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,7314362097832,-26994225968964,48938386035755,[(73, -5924339453916),(13, -4009851586808)],[77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6640490441029,0,45569027751740,[(77, 3369358284015),(75, -7405424317395),(15, -5012314483510)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1027782900503,0,11892782508584,[(79, 33676245243156),(31, -6014777380212)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,10984881402392,-26994225968964,80918600365004,[(77, -18352596522800),(45, -5012314483510)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,10311009745589,0,76875370424186,[(109, 4043229940818),(79, -22023115827360),(47, -6014777380212)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4698302205063,0,37586417640504,[(111, 39288952783682),(95, -25693635131920),(63, -7017240276914)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,5612707540526,0,44901660324208,[(111, 32888115435441)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 44901660324208),(127, 37586417640504)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,239]⟩
def initial : Sparse.Cells := [(27, 131, 874113539325180),(26, 36, -1131311797800580),(25, 95, -3181744110393608),(24, 36, -2315283953476456),(23, 6, -537783960952828),(22, 26, -415812927180544),(21, 15, -692469452663532),(20, 3, -220659828588476),(19, 4, -162089709672251),(18, 1, -68444526341676),(17, 33, -965446087381078),(16, 7, -215678492793444),(15, 15, -850686877205208),(14, 3, -247029399345422),(13, 4, -217005804437581),(12, 1, -79427745294742),(11, 11, -162324601982020),(10, 3, -55869049597983),(9, 8, -331090454024082),(8, 2, -138271259619268),(7, 3, -111305341166327),(6, 1, -65437137651570),(5, 3, -123221540084295),(4, 1, -68416187381062),(3, 2, -74934684461732),(2, 1, -37749203966476),(1, 1, -65454017654104),(0, 1, -65417301592243)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,43,[]⟩,⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,63,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,48,[]⟩,⟨11,8,[]⟩,⟨13,14,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,6,[]⟩,⟨75,0,[]⟩,⟨77,3,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB009))
end NOTTKernel.R05483

namespace NOTTKernel.R05483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05483
