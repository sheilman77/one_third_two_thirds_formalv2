import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,255],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062151943059,[],[[500000000000000000,4,6,7],[250000000000000000000,26,8,20,177],[69057714510000000,1,0],[69057714510000000,1,1],[69057714510000000,1,2],[69057714510000000,1,3],[69057714510000000,1,4],[69057714510000000,1,5],[69057714510000000,1,6],[69057714510000000,1,7],[69057714510000000,1,8]]⟩
def wire : List Int := (([9,4,-42700786367918,28,0,0,0,5062151943059,0,0,1,1,1,5055246171608,0,1,0,6905771451,2,1,1,5055246171608,0,1,0,6905771451,3,2,1,5048340400157,0,2,2,13811542902,1,13811542902,5,2,1,5048340400157,0,1,1,13811542902,7,3,1,5041434628706] ++ ([0,2,5,20717314353,3,20717314353,9,2,1,5048340400157,0,1,1,13811542902,11,3,1,5405434628706,0,2,9,-1071282685647,3,-1071282685647,13,3,1,5041434628706,0,2,9,20717314353,5,20717314353,15,4,1,5398528857255,0,3,13,-1428376914196,11,27623085804,7,-1428376914196,23,4] ++ [1,5398528857255,0,1,7,-1428376914196,31,5,1,5755623085804,0,2,23,-1785471142745,15,-1785471142745,39,4,1,5034528857255,0,1,7,27623085804,47,5,1,5391623085804,0,2,39,-1785471142745,15,34528857255,55,5,1,5391623085804,0,2,39,-1785471142745,23,34528857255,63,6,1,5748717314353])) ++ ([0,3,55,-2142565371294,47,-2142565371294,31,41434628706,87,5,1,27623085804,0,1,23,26854528857255,95,6,1,384717314353,0,2,87,-2142565371294,31,32225434628706,119,6,1,20717314353,0,2,87,41434628706,55,32225434628706,127,7,1,377811542902,0,3,119,-2499659599843,95,48340400157,63,37596340400157] ++ ([139,4,1,10034528857255,0,1,11,-18516376914196,143,5,1,10027623085804,0,2,139,34528857255,15,-23145471142745,159,6,1,10384717314353,0,2,143,-2142565371294,31,-27774565371294,175,6,1,10020717314353,0,2,143,41434628706,47,-27774565371294,191,7,1,10377811542902,0,3,175,-2499659599843,159,48340400157] ++ [63,-32403659599843,223,7,1,5013811542902,0,2,159,37596340400157,95,-32403659599843,255,8,1,5006905771451,0,3,223,55246171608,191,42967246171608,127,-37032753828392,511,9,1,0,0,1,255,45062151943059])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511],28,511,-42700786367918,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5062151943059,0,31038759715295,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,5055246171608,0,31031853943844,[(0, 6905771451)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] [⟨2,5055246171608,0,31031853943844,[(0, 6905771451)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,5048340400157,0,31018042400942,[(2, 13811542902),(1, 13811542902)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5048340400157,0,31018042400942,[(1, 13811542902)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5041434628706,0,30997325086589,[(5, 20717314353),(3, 20717314353)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5048340400157,0,37110042400942,[(1, 13811542902)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5405434628706,0,38545325086589,[(9, -1071282685647),(3, -1071282685647)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5041434628706,0,37089325086589,[(9, 20717314353),(5, 20717314353)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5398528857255,0,38517702000785,[(13, -1428376914196),(11, 27623085804),(7, -1428376914196)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5398528857255,0,32425702000785,[(7, -1428376914196)],[23,31,55,63,87,95,119,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5755623085804,0,40303173143530,[(23, -1785471142745),(15, -1785471142745)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5034528857255,0,35969702000785,[(7, 27623085804)],[39,47,55,63,119,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5391623085804,0,43483173143530,[(39, -1785471142745),(15, 34528857255)],[47,63,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5391623085804,0,37755173143530,[(39, -1785471142745),(23, 34528857255)],[55,63,119,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,5748717314353,0,45625738514824,[(55, -2142565371294),(47, -2142565371294),(31, 41434628706)],[63,127,191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨16,27623085804,0,5571173143530,[(23, 26854528857255)],[87,95,119,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,384717314353,0,8077738514824,[(87, -2142565371294),(31, 32225434628706)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,20717314353,0,5529738514824,[(87, 41434628706),(55, 32225434628706)],[119,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,377811542902,0,8029398114667,[(119, -2499659599843),(95, 48340400157),(63, 37596340400157)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨20,10034528857255,0,80605702000785,[(11, -18516376914196)],[139,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,10027623085804,0,80571173143530,[(139, 34528857255),(15, -23145471142745)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,10384717314353,0,82713738514824,[(143, -2142565371294),(31, -27774565371294)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,10020717314353,0,85529738514824,[(143, 41434628706),(47, -27774565371294)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,10377811542902,0,88029398114667,[(175, -2499659599843),(159, 48340400157),(63, -32403659599843)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5013811542902,0,45117398114667,[(159, 37596340400157),(95, -32403659599843)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,5006905771451,0,45062151943059,[(223, 55246171608),(191, 42967246171608),(127, -37032753828392)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 45062151943059)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(27, 159, 1072773762232943),(26, 159, -6092108396713438),(25, 36, -1389767291622440),(24, 72, -5319906583244880),(23, 22, -1513122833683834),(22, 22, -1556074833683834),(21, 11, -723473197757683),(20, 3, -186803185960224),(19, 51, -589394663131790),(18, 9, -123633886507023),(17, 14, -207160712344258),(16, 3, -51699599388459),(15, 28, -1289477424688516),(14, 6, -265411198776918),(13, 11, -484585197757683),(12, 3, -127895185960224),(11, 11, -503513197757683),(10, 3, -132263185960224),(9, 8, -351609829227264),(8, 2, -85318703478424),(7, 3, -131254055217636),(6, 1, -42680069053565),(5, 3, -127978055217636),(4, 1, -42680069053565),(3, 2, -85360138107130),(2, 1, -42693880596467),(1, 1, -42693880596467),(0, 1, -42700786367918)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,42,[]⟩]
def batchB003 : List Choice := [⟨5,42,[]⟩,⟨7,34,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩]
def batchB007 : List Choice := [⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,30,[]⟩,⟨31,6,[]⟩,⟨39,5,[]⟩,⟨47,0,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,20,[]⟩,⟨95,4,[]⟩]
def batchB017 : List Choice := [⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB007 batchB017)))⟩
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB007 passB017)))
end NOTTKernel.R01129

namespace NOTTKernel.R01129
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,255],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01129
