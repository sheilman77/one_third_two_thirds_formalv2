import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,0,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004449561625,[],[[27325478446700000,0,1,2],[211092216557900000,0,2,3],[384029219571100000,0,3,4],[336764557159400000,0,4,5],[964057347200000,4,1,2],[71485962710000,7,2,3],[160569579850000,7,3,4],[8401696124400000,4,4,5],[29102219367800000,6,5],[7415936040000000,1,0],[7415936040000000,1,1],[7415936040000000,1,2],[7415936040000000,1,3],[7415936040000000,1,4],[7415936040000000,1,5]]⟩
def wire : List Int := ((([6,3,-5479444689098,36,0,0,0,306280980732,0,0,1,1,1,341199503272,0,1,0,-34918522540,2,1,1,295196979908,0,1,0,11084000824,3,2,1,330115502448,0,2,2,-69837045080,1,22168001648,5,2,1,340471269518,0,1,1,274711251975,7,3,1,329387268694] ++ [0,2,5,33252002472,3,2184701262,9,2,1,327558591047,0,1,1,2138203990029,11,3,1,316474590223,0,2,9,33252002472,3,2151844902254,13,3,1,326830357293,0,2,9,275439485729,5,40922736675,15,4,1,315746356469,0,3,13,44336003296,11,2912935016,7,54563648900,16,1]) ++ ([1,231462949091,0,1,0,3915110227352,17,2,1,266381471631,0,2,16,-69837045080,1,3989928258993,18,2,1,220378948267,0,2,16,22168001648,2,3989928258993,19,3,1,255297470807,0,3,18,-104755567620,17,33252002472,3,4064746290634,21,3,1,265653237877,0,2,17,275439485729,5,4064746290634] ++ [23,4,1,254569237053,0,3,21,44336003296,19,2912935016,7,4139564322275,25,3,1,252740559406,0,2,17,2151844902254,9,224454094923,27,4,1,241656558582,0,3,25,44336003296,19,2165485814479,11,299272126564,29,4,1,252012325652,0,3,25,276167719483,21,54563648900,13,299272126564,31,5])) ++ (([1,240928324828,0,4,29,55420004120,27,3641168770,23,68204561125,15,374090158205,33,2,1,100271178444,0,1,1,3849502221250,35,3,1,89187177620,0,2,33,33252002472,3,4090430546078,37,3,1,99542944690,0,2,33,275439485729,5,4090430546078,39,4,1,88458943866,0,3,37,44336003296] ++ [35,2912935016,7,4331358870906,41,3,1,86630266219,0,2,33,2151844902254,9,4090430546078,43,4,1,75546265395,0,3,41,44336003296,35,2165485814479,11,4331358870906,45,4,1,85902032465,0,3,41,276167719483,37,54563648900,13,4331358870906,47,5,1,74818031641,0,4,45,55420004120,43,3641168770]) ++ ([39,68204561125,15,4572287195734,49,3,1,25453146803,0,2,33,4064746290634,17,722784974484,51,4,1,14369145979,0,3,49,44336003296,35,4139564322275,19,963713299312,53,4,1,24724913049,0,3,49,276167719483,37,4139564322275,21,963713299312,55,5,1,13640912225,0,4,53,55420004120,51,3641168770] ++ ([39,4214382353916,23,1204641624140,57,4,1,11812234578,0,3,49,2165485814479,41,299272126564,25,963713299312,59,5,1,728233754,0,4,57,55420004120,51,2179126726704,43,374090158205,27,1204641624140,61,5,1,11084000824,0,4,57,276895953237,53,68204561125,45,374090158205,29,1204641624140,63,6,1,0] ++ [0,5,61,66504004944,59,4369402524,55,81845473350,47,448908189846,31,1445569948968]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63],36,63,-5479444689098,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,306280980732,0,1817655413079,[],[0,1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩] [⟨1,341199503272,0,1886051744298,[(0, -34918522540)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend [⟨2,295196979908,0,1806571412255,[(0, 11084000824)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63]⟩] [⟨3,330115502448,0,1876408457335,[(2, -69837045080),(1, 22168001648)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,340471269518,0,1611340492323,[(1, 274711251975)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,329387268694,0,1874223756073,[(5, 33252002472),(3, 2184701262)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,327558591047,0,1247956800879,[(1, 2138203990029)],[9,11,13,15,25,27,29,31,41,43,45,47,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,316474590223,0,1508283153228,[(9, 33252002472),(3, 2151844902254)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,326830357293,0,1570417755648,[(9, 275439485729),(5, 40922736675)],[13,15,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,315746356469,0,1819660107173,[(13, 44336003296),(11, 2912935016),(7, 54563648900)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,231462949091,0,782770574820,[(0, 3915110227352)],[16,17,18,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩] [⟨11,266381471631,0,852607619900,[(16, -69837045080),(1, 3989928258993)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend [⟨12,220378948267,0,944444373812,[(16, 22168001648),(2, 3989928258993)],[18,19,23,27,31,51,55,59,63]⟩] [⟨13,255297470807,0,1049199941432,[(18, -104755567620),(17, 33252002472),(3, 4064746290634)],[19,23,27,31,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,265653237877,0,1098421865381,[(17, 275439485729),(5, 4064746290634)],[21,23,29,31,53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,254569237053,0,1286487097490,[(21, 44336003296),(19, 2912935016),(7, 4139564322275)],[23,31,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,252740559406,0,1023502705956,[(17, 2151844902254),(9, 224454094923)],[25,27,29,31,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,241656558582,0,1209011026664,[(25, 44336003296),(19, 2165485814479),(11, 299272126564)],[27,31,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,252012325652,0,1271145629084,[(25, 276167719483),(21, 54563648900),(13, 299272126564)],[29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,240928324828,0,1445569948968,[(29, 55420004120),(27, 3641168770),(23, 68204561125),(15, 374090158205)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,100271178444,0,553277688459,[(1, 3849502221250)],[33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,89187177620,0,520025685987,[(33, 33252002472),(3, 4090430546078)],[35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,99542944690,0,495157812049,[(33, 275439485729),(5, 4090430546078)],[37,39,45,47,53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,88458943866,0,517112750971,[(37, 44336003296),(35, 2912935016),(7, 4331358870906)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,86630266219,0,359061533208,[(33, 2151844902254),(9, 4090430546078)],[41,43,45,47,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,75546265395,0,378459560729,[(41, 44336003296),(35, 2165485814479),(11, 4331358870906)],[43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,85902032465,0,440594163149,[(41, 276167719483),(37, 54563648900),(13, 4331358870906)],[45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,74818031641,0,448908189846,[(45, 55420004120),(43, 3641168770),(39, 68204561125),(15, 4572287195734)],[47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,25453146803,0,129822645416,[(33, 4064746290634),(17, 722784974484)],[49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,14369145979,0,85486642120,[(49, 44336003296),(35, 4139564322275),(19, 963713299312)],[51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,24724913049,0,134708566069,[(49, 276167719483),(37, 4139564322275),(21, 963713299312)],[53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨31,13640912225,0,81845473350,[(53, 55420004120),(51, 3641168770),(39, 4214382353916),(23, 1204641624140)],[55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨32,11812234578,0,59789406644,[(49, 2165485814479),(41, 299272126564),(25, 963713299312)],[57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨33,728233754,0,4369402524,[(57, 55420004120),(51, 2179126726704),(43, 374090158205),(27, 1204641624140)],[59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨34,11084000824,0,66504004944,[(57, 276895953237),(53, 68204561125),(45, 374090158205),(29, 1204641624140)],[61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨35,0,0,0,[(61, 66504004944),(59, 4369402524),(55, 81845473350),(47, 448908189846),(31, 1445569948968)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,16,17,18,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(35, 180, 118903034340612),(34, 30, 18063824610087),(33, 40, 58179605627275),(32, 8, 9867623838930),(31, 40, 33509021936135),(30, 8, 6364344415392),(29, 12, 5316575882002),(28, 3, 686848789743),(27, 30, -1098463517955),(26, 6, -312656162199),(25, 8, 6229710102005),(24, 2, 1201255236335),(23, 8, -10160719831001),(22, 2, -2538642918244),(21, 3, -4481140839104),(20, 1, -1664860990388),(19, 40, -66484713152310),(18, 8, -12497965539282),(17, 12, -7275605704390),(16, 3, -2006621781649),(15, 12, -16668990909466),(14, 3, -3782633157042),(13, 6, -9223112841222),(12, 2, -3020598889379),(11, 2, -3158606459471),(10, 1, -1564334461746),(9, 8, -34340381056512),(8, 2, -8299448958868),(7, 3, -10069610357973),(6, 1, -3376159221609),(5, 3, -16232423498011),(4, 1, -5239651959663),(3, 2, -11030392943344),(2, 1, -5468360688274),(1, 1, -5514363211638),(0, 1, -5479444689098)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[51,63,70,94]⟩]
def batchB001 : List Choice := [⟨2,46,[37,45]⟩,⟨3,27,[16,26]⟩]
def batchB003 : List Choice := [⟨5,50,[15,16,19,22,27,30,32,36,40,43]⟩,⟨7,16,[6,10,13,15]⟩,⟨9,24,[1]⟩]
def batchB006 : List Choice := [⟨11,8,[]⟩,⟨13,21,[1,8,11,13,15,17,20]⟩,⟨15,6,[1,3,5]⟩,⟨16,22,[]⟩,⟨17,4,[]⟩,⟨18,5,[]⟩,⟨19,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩]
def batchB019 : List Choice := [⟨33,17,[9,13,15,16]⟩,⟨35,6,[4,5]⟩,⟨37,11,[1,8]⟩,⟨39,4,[1]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨49,0,[]⟩,⟨51,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,0,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB019)))⟩
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB006 passB019)))
end NOTTKernel.R00158

namespace NOTTKernel.R00158
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,0,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00158
