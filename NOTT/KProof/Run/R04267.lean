import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023981919737,[],[[125908464561900000,3,3,4,3],[43704576771910000,7,4,5],[27683187117570000000,1,7],[1605136705401000000000,5,5,7],[29977399670000000,1,0],[29977399670000000,1,1],[29977399670000000,1,2],[29977399670000000,1,3],[29977399670000000,1,4],[29977399670000000,1,5],[29977399670000000,1,6]]⟩
def wire : List Int := ((([8,2,-24011908600970,35,0,0,0,2789302891524,0,0,1,1,0,2903400023600,0,1,0,-114097132076,2,1,1,2786305151557,0,1,0,2997739967,3,2,1,5591816244700,0,2,2,-5611022186286,1,-5376832442200,5,2,1,2900402283633,0,1,1,5995479934,7,3,1,5588818504733] ++ [0,2,5,-8065248663300,3,8993219901,9,2,1,1524222765972,0,1,1,2758354515256,11,3,1,4212638987072,0,2,9,-8065248663300,3,4137531772884,13,3,1,1521225026005,0,2,9,8993219901,5,4137531772884,15,4,1,4209641247105,0,3,13,-10753664884400,11,11990959868,7,5516709030512,23,4]) ++ ([1,1388170477529,0,1,7,16802592108816,31,5,1,8993219901,0,2,23,6895886288140,15,21003240136020,35,3,1,6749002771122,0,1,3,-3471559579266,39,4,1,6746005031155,0,2,35,11990959868,7,-4628746105688,43,4,1,5369825513494,0,2,35,5516709030512,11,-4628746105688,47,5,1,5366827773527] ++ [0,3,43,14988699835,39,6895886288140,15,-5785932632110,55,5,1,2545357003951,0,2,39,21003240136020,23,-5785932632110,63,6,1,1166179746323,0,3,55,8275063545768,47,25203888163224,31,-6943119158532,73,3,1,1521225026005,0,1,9,8993219901,75,4,1,4209641247105,0,2,73,-10753664884400,11,11990959868])) ++ (([77,4,1,1518227286038,0,2,73,11990959868,13,11990959868,79,5,1,4206643507138,0,3,77,-13442081105500,75,14988699835,15,14988699835,95,6,1,5995479934,0,2,79,25203888163224,31,17986439802,107,5,1,5366827773527,0,2,75,-5785932632110,43,14988699835,111,6,1,5363830033560,0,3] ++ [107,17986439802,79,-6943119158532,47,17986439802,127,7,1,1163182006356,0,3,111,29404536190428,95,-8100305684954,63,20984179769,163,4,1,5585820764766,0,1,35,4652728025424,167,5,1,5582823024799,0,2,163,14988699835,39,5815910031780,171,5,1,4206643507138,0,2,163,6895886288140,43,5815910031780,175,6]) ++ ([1,4203645767171,0,3,171,17986439802,167,8275063545768,47,6979092038136,183,6,1,1382174997595,0,2,167,25203888163224,55,6979092038136,191,7,1,2997739967,0,3,183,9654240803396,175,29404536190428,63,8142274044492,235,6,1,4203645767171,0,2,171,17986439802,107,6979092038136,239,7,1,4200648027204,0,3] ++ [235,20984179769,175,20984179769,111,8142274044492,255,8,1,0,0,3,239,33605184217632,191,23981919736,127,9305456050848])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,163,167,171,175,183,191,235,239,255],35,255,-24011908600970,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2789302891524,0,14125962660397,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] [⟨1,2903400023600,0,14240059792473,[(0, -114097132076)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩]) (HAppend.hAppend [⟨2,2786305151557,0,19319586236267,[(0, 2997739967)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩] [⟨3,5591816244700,0,24930608422553,[(2, -5611022186286),(1, -5376832442200)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,163,167,171,175,183,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2900402283633,0,15610243830200,[(1, 5995479934)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5588818504733,0,24921615202652,[(5, -8065248663300),(3, 8993219901)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1524222765972,0,11481705277217,[(1, 2758354515256)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4212638987072,0,22238367901584,[(9, -8065248663300),(3, 4137531772884)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1521225026005,0,11472712057316,[(9, 8993219901),(5, 4137531772884)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4209641247105,0,22226376941716,[(13, -10753664884400),(11, 11990959868),(7, 5516709030512)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1388170477529,0,8119023093836,[(7, 16802592108816)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,8993219901,0,1223136805696,[(23, 6895886288140),(15, 21003240136020)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6749002771122,0,37456550605884,[(3, -3471559579266)],[35,39,43,47,55,63,107,111,127,163,167,171,175,183,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6746005031155,0,37444559646016,[(35, 11990959868),(7, -4628746105688)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5369825513494,0,33385132827287,[(35, 5516709030512),(11, -4628746105688)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5366827773527,0,33370144127452,[(43, 14988699835),(39, 6895886288140),(15, -5785932632110)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2545357003951,0,16441319509996,[(39, 21003240136020),(23, -5785932632110)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1166179746323,0,8166255964228,[(55, 8275063545768),(47, 25203888163224),(31, -6943119158532)],[63,127,191,255]⟩] (List.replicate 9 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1521225026005,0,12978948383486,[(9, 8993219901)],[73,75,77,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4209641247105,0,26424027228953,[(73, -10753664884400),(11, 11990959868)],[75,79,95,107,111,127,235,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,1518227286038,0,12966957423618,[(73, 11990959868),(13, 11990959868)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4206643507138,0,26409038529118,[(77, -13442081105500),(75, 14988699835),(15, 14988699835)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,5995479934,0,1205150365894,[(79, 25203888163224),(31, 17986439802)],[95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨23,5366827773527,0,38727978681078,[(75, -5785932632110),(43, 14988699835)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5363830033560,0,38709992241276,[(107, 17986439802),(79, -6943119158532),(47, 17986439802)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,1163182006356,0,9305456050848,[(111, 29404536190428),(95, -8100305684954),(63, 20984179769)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,5585820764766,0,34897099586191,[(35, 4652728025424)],[163,167,171,175,183,191,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨27,5582823024799,0,34882110886356,[(163, 14988699835),(39, 5815910031780)],[167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,4206643507138,0,29446504549966,[(163, 6895886288140),(43, 5815910031780)],[171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨29,4203645767171,0,29428518110164,[(171, 17986439802),(167, 8275063545768),(47, 6979092038136)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,1382174997595,0,9678222723132,[(167, 25203888163224),(55, 6979092038136)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨31,2997739967,0,23981919736,[(183, 9654240803396),(175, 29404536190428),(63, 8142274044492)],[191,255]⟩] (List.replicate 43 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,4203645767171,0,33626168397401,[(171, 17986439802),(107, 6979092038136)],[235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨33,4200648027204,0,33605184217632,[(235, 20984179769),(175, 20984179769),(111, 8142274044492)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,0,0,0,[(239, 33605184217632),(191, 23981919736),(127, 9305456050848)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,163,167,171,175,183,191,235,239]⟩
def initial : Sparse.Cells := [(34, 279, 1357211278465018),(33, 90, -2141329145649990),(32, 16, -384775759152936),(31, 84, 266774390365471),(30, 15, -91051198868000),(29, 32, -728266132776042),(28, 7, -163088429790003),(27, 7, -198869097249189),(26, 2, -56760434330219),(25, 105, -771787912434207),(24, 42, -1371270004218588),(23, 9, -284625062784771),(22, 26, -124745707274917),(21, 15, -433000175608203),(20, 3, -62663821596402),(19, 4, -112356957560542),(18, 1, -21358657997889),(17, 37, -300931187781327),(16, 8, -124442055066467),(15, 18, -549983612322288),(14, 5, -149199318194964),(13, 5, -171218190477540),(12, 2, -66065890381067),(11, 11, -70001704952896),(10, 3, -40882267372697),(9, 8, -217833017532779),(8, 2, -41341136478117),(7, 3, -80280607557857),(6, 1, -21367651217790),(5, 3, -91290043699145),(4, 1, -24120010253112),(3, 2, -59122771222535),(2, 1, -24008910861003),(1, 1, -24126005733046),(0, 1, -24011908600970)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,21,[]⟩,⟨7,13,[]⟩,⟨9,18,[]⟩,⟨11,8,[]⟩]
def batchB006 : List Choice := [⟨13,10,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩,⟨31,8,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R04267

namespace NOTTKernel.R04267
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04267
