import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032762856520,[],[[347143942117200000,4,1,2],[46403165954300000,4,3,4],[238420863602700000,4,5,6],[3680320283258000000,27,8688],[40953570650000000,1,0],[40953570650000000,1,1],[40953570650000000,1,2],[40953570650000000,1,3],[40953570650000000,1,4],[40953570650000000,1,5],[40953570650000000,1,6],[40953570650000000,1,7]]⟩
def wire : List Int := (([8,6,-29708889528345,26,0,0,0,3965803929634,-22081921699548,0,1,1,0,4248210867246,-22081921699548,1,0,-282406937612,2,1,1,237548361536,0,1,0,3728255568098,3,2,1,519955299148,0,2,2,-564813875224,1,7456511136196,5,2,1,7496615646307,-22081921699548,1,1,-6496809558122,7,3,1,3941930466912] ++ ([0,2,5,10664055538185,3,-10265925503292,9,2,1,3746302345824,-22081921699548,1,1,1003817042844,11,3,1,18046777726,0,2,9,11184766704294,3,1505725564266,13,3,1,6994707124885,-22081921699548,2,9,-9745214337183,5,1505725564266,15,4,1,3440021945490,0,3,13,14218740717580,11,-13687900671056,7,2007634085688,21,3] ++ [1,8096340832674,-22081921699548,1,5,-1799175559101,23,4,1,4541655653279,0,2,21,14218740717580,7,-2398900745468,29,4,1,7594432311252,-22081921699548,2,21,2007634085688,13,-2398900745468,31,5,1,4039747131857,0,3,29,17773425896975,23,2509542607110,15,-2998625931835,39,4,1,1380056085118,0,1,7,10247497527176,47,5])) ++ ([1,878147563696,0,2,39,2509542607110,15,12809371908970,55,5,1,1979781271485,0,2,39,-2998625931835,23,12809371908970,63,6,1,1477872750063,0,3,55,3011451128532,47,-3598351118202,31,15371246290764,85,4,1,10302883722934,-22081921699548,1,21,-8826171561040,87,5,1,6748198543539,0,2,85,17773425896975,23,-11032714451300] ++ ([93,5,1,9800975201512,-22081921699548,2,85,2509542607110,29,-11032714451300,95,6,1,6246290022117,0,3,93,21328111076370,87,3011451128532,31,-13239257341560,119,6,1,4186324161745,0,2,87,15371246290764,55,-13239257341560,127,7,1,3684415640323,0,3,119,3513359649954,95,17933120672558,63,-15445800231820,223,7,1,2561874381794] ++ [0,1,95,25790909482261,255,8,1,0,0,2,223,20494995054352,127,29475325122584])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,223,255],26,255,-29708889528345,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3965803929634,-22081921699548,14221812267616,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,223,255]⟩] (HAppend.hAppend [⟨1,4248210867246,-22081921699548,18514881710938,[(0, -282406937612)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,223,255]⟩] [⟨2,237548361536,0,10493556699518,[(0, 3728255568098)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,519955299148,0,11058370574742,[(2, -564813875224),(1, 7456511136196)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7496615646307,-22081921699548,33852269445033,[(1, -6496809558122)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3941930466912,0,23188213906848,[(5, 10664055538185),(3, -10265925503292)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3746302345824,-22081921699548,20737411714770,[(1, 1003817042844)],[9,11,13,15,29,31,47,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,18046777726,0,9552645010476,[(9, 11184766704294),(3, 1505725564266)],[11,15,31,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6994707124885,-22081921699548,37459286399112,[(9, -9745214337183),(5, 1505725564266)],[13,15,29,31,47,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3440021945490,0,23240545681532,[(13, 14218740717580),(11, -13687900671056),(7, 2007634085688)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,8096340832674,-22081921699548,44069088645846,[(5, -1799175559101)],[21,23,29,31,55,63,85,87,93,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,4541655653279,0,29850347928266,[(21, 14218740717580),(7, -2398900745468)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,7594432311252,-22081921699548,47174197078503,[(21, 2007634085688),(13, -2398900745468)],[29,31,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4039747131857,0,29400771181528,[(29, 17773425896975),(23, 2509542607110),(15, -2998625931835)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1380056085118,0,12940716379672,[(7, 10247497527176)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,878147563696,0,10431173772562,[(39, 2509542607110),(15, 12809371908970)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1979781271485,0,17040976019296,[(39, -2998625931835),(23, 12809371908970)],[55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1477872750063,0,14029524890764,[(55, 3011451128532),(47, -3598351118202),(31, 15371246290764)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨18,10302883722934,-22081921699548,66133356960277,[(21, -8826171561040)],[85,87,93,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6748198543539,0,48359931063302,[(85, 17773425896975),(23, -11032714451300)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,9800975201512,-22081921699548,67614015612983,[(85, 2509542607110),(29, -11032714451300)],[93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,6246290022117,0,46285904536613,[(93, 21328111076370),(87, 3011451128532),(31, -13239257341560)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,4186324161745,0,32988684772538,[(87, 15371246290764),(55, -13239257341560)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3684415640323,0,29475325122584,[(119, 3513359649954),(95, 17933120672558),(63, -15445800231820)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨24,2561874381794,0,20494995054352,[(95, 25790909482261)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 20494995054352),(127, 29475325122584)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,223]⟩
def initial : Sparse.Cells := [(25, 93, 303932775963599),(24, 24, -313654654770550),(23, 69, -1908089884028595),(22, 12, -365144242744780),(21, 24, -932636482344814),(20, 4, -280822263897739),(19, 5, -200172262812159),(18, 1, -69195374843768),(17, 33, -573152963229781),(16, 7, -149153409995521),(15, 11, -194316060937374),(14, 3, -64693642076182),(13, 15, -441750482257848),(12, 3, -181038288307181),(11, 4, -126701377759714),(10, 1, -60369203282728),(9, 8, -239626021954282),(8, 2, -117878917619205),(7, 3, -63871494755519),(6, 1, -51069401122661),(5, 3, -95436134657710),(4, 1, -58570027723627),(3, 2, -49080233165232),(2, 1, -25980633960247),(1, 1, -52073218165505),(0, 1, -51790811227893)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,35,[]⟩,⟨5,31,[]⟩,⟨7,10,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,10,[]⟩,⟨13,11,[]⟩,⟨15,4,[]⟩,⟨21,6,[]⟩,⟨23,2,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩]
def batchB012 : List Choice := [⟨39,8,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB012))
end NOTTKernel.R03512

namespace NOTTKernel.R03512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03512
