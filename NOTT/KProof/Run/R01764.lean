import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,63],5)
def packet : Insertion.Rows.Replay.Packet := ⟨7445592000000000,74457367763080313088,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,28,79],[[1850273737977104748000000,0,3,4],[1367370938835011880000000,0,4,5],[951301522130596560000000,1,6],[8246255159093822640000000,1,7],[3128302332163331769600000,22],[1007705618289315237600000,23],[1809703850391360000000,1,0],[1809703850391360000000,1,1],[1809703850391360000000,1,2],[1809703850391360000000,1,3],[1809703850391360000000,1,4],[1809703850391360000000,1,5],[1,33,7,0,31283023321633317696000000000],[1,34,7,1,10427674440544439232000000000],[1,33,11,0,30231168548679457128000000000],[1,34,11,1,10077056182893152376000000000],[1,33,13,1,134157294696472562592000000000],[1,34,13,0,67078647348236281296000000000],[1,33,15,1,72643102826159787768000000000],[1,34,15,0,9080387853269973471000000000],[1,33,23,0,31283023321633317696000000000],[1,34,23,1,10427674440544439232000000000],[1,33,31,1,41360079504526470072000000000],[1,34,31,0,3760007227684224552000000000],[1,33,39,0,31283023321633317696000000000],[1,34,39,1,10427674440544439232000000000],[1,33,47,1,41360079504526470072000000000],[1,34,47,0,3760007227684224552000000000],[1,33,55,0,62566046643266635392000000000],[1,34,55,1,10427674440544439232000000000],[1,33,63,1,20154112365786304752000000000],[1,34,63,0,719789727349510884000000000],[1,33,87,0,31283023321633317696000000000],[1,34,87,1,10427674440544439232000000000],[1,33,95,1,10077056182893152376000000000],[1,34,95,0,719789727349510884000000000],[1,33,119,0,93849069964899953088000000000],[1,34,119,1,10427674440544439232000000000],[1,33,127,0,63617901416220495960000000000],[1,34,127,1,1247409831690597960000000000],[1,33,191,1,20154112365786304752000000000],[1,34,191,0,719789727349510884000000000],[1,33,255,0,43463789050434191208000000000],[1,34,255,1,550174544942204952000000000]]⟩
def wire : List Int := (([8,5,-2592384386128,22,0,0,0,123676061008,0,0,1,1,0,123651755300,0,1,0,24305708,2,1,0,123651755300,0,1,0,24305708,3,2,0,123627449592,0,2,2,48611416,1,48611416,5,2,1,123627449592,0,1,1,48611416,7,3,1,123603143884] ++ [-1400516498963,2,5,72917124,3,72917124,9,2,1,123627449592,0,1,1,48611416,11,3,1,123603143884,-1353425783053,2,9,72917124,3,72917124,13,3,1,123603143884,9009175811438,2,9,72917124,5,72917124,15,4,1,123578838176,1219565597103,3,13,97222832,11,97222832,7,97222832,23,4]) ++ ([1,123578838176,-1400516498963,1,7,2485156487397,31,5,1,123554532468,504997752721,2,23,121528540,15,121528540,39,4,1,123578838176,-1400516498963,1,7,1836581062982,47,5,1,123554532468,504997752721,2,39,121528540,15,1836605368690,55,5,1,123554532468,-1400516498963,2,39,2485180793105,23,121528540,63,6,1,123530226760] ++ ([96673270218,3,55,145834248,47,145834248,31,145834248,87,5,1,110802130533,-1400516498963,1,23,63883538215,95,6,1,110777824825,96673270218,2,87,145834248,31,76660245858,119,6,1,110777824825,-1400516498963,2,87,145834248,55,76660245858,127,7,1,110753519117,-167536689050,3,119,170139956,95,170139956,63,89436953501] ++ [191,7,1,12776707643,96673270218,1,63,775274633819,255,8,1,0,-73892652854,2,191,102213661144,127,886028152936])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,191,255],22,255,-2592384386128,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,123676061008,0,877998714831,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] [⟨1,123651755300,0,877974409123,[(0, 24305708)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,123651755300,0,877974409123,[(0, 24305708)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,123627449592,0,877925797707,[(2, 48611416),(1, 48611416)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,123627449592,0,877925797707,[(1, 48611416)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,123603143884,-1400516498963,877852880583,[(5, 72917124),(3, 72917124)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,123627449592,0,877925797707,[(1, 48611416)],[9,11,13,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,123603143884,-1353425783053,877852880583,[(9, 72917124),(3, 72917124)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,123603143884,9009175811438,877852880583,[(9, 72917124),(5, 72917124)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,123578838176,1219565597103,877755657751,[(13, 97222832),(11, 97222832),(7, 97222832)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,123578838176,-1400516498963,877755657751,[(7, 2485156487397)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,123554532468,504997752721,877634129211,[(23, 121528540),(15, 121528540)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,123578838176,-1400516498963,877755657751,[(7, 1836581062982)],[39,47,55,63,119,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,123554532468,504997752721,877634129211,[(39, 121528540),(15, 1836605368690)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,123554532468,-1400516498963,877634129211,[(39, 2485180793105),(23, 121528540)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,123530226760,96673270218,877488294963,[(55, 145834248),(47, 145834248),(31, 145834248)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,110802130533,-1400516498963,886344127140,[(23, 63883538215)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,110777824825,96673270218,886198292892,[(87, 145834248),(31, 76660245858)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,110777824825,-1400516498963,886198292892,[(87, 145834248),(55, 76660245858)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,110753519117,-167536689050,886028152936,[(119, 170139956),(95, 170139956),(63, 89436953501)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,12776707643,96673270218,102213661144,[(63, 775274633819)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,-73892652854,0,[(191, 102213661144),(127, 886028152936)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,191]⟩
def initial : Sparse.Cells := [(21, 79, 2290964896425),(20, 28, -81622599059),(19, 51, -45676830816264),(18, 9, -7406156786787),(17, 14, -18989509600463),(16, 3, -4331145075693),(15, 28, -21789312345991),(14, 6, -3535410688986),(13, 11, -2755920284007),(12, 3, -6468521963583),(11, 11, -15502064731962),(10, 3, -4522795690338),(9, 8, -10980605855560),(8, 2, 12833874519116),(7, 3, -11836993004799),(6, 1, -2592311469004),(5, 3, -11978265152529),(4, 1, -2592311469004),(3, 2, -5184622938008),(2, 1, -2592360080420),(1, 1, -2592360080420),(0, 1, -2592384386128)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,32,[]⟩,⟨7,56,[]⟩]
def batchB002 : List Choice := [⟨9,38,[]⟩]
def batchB003 : List Choice := [⟨11,82,[1,2,30,40,53,74]⟩,⟨13,0,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,13,[]⟩,⟨31,2,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB006))
end NOTTKernel.R01764

namespace NOTTKernel.R01764
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,63],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01764
