import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,5],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004480561360,[],[[656753887389100000,0,1,2],[111787760663100000,4,1,2],[22019751919600000,3,5,6,5],[9765083936510000,7,6,7],[55893880331550000000,25,7,20,173],[5600701700000000,1,0],[5600701700000000,1,1],[5600701700000000,1,2],[5600701700000000,1,3],[5600701700000000,1,4],[5600701700000000,1,5],[5600701700000000,1,6],[5600701700000000,1,7]]⟩
def wire : List Int := (([8,4,-10826772823712,30,0,0,0,1203739657750,0,0,1,1,1,1284561077343,0,1,0,-80821419593,2,1,1,3920491187,0,1,0,1199819166563,3,2,1,84741910780,0,2,2,-161642839186,1,2399638333126,5,2,1,2563208285284,0,1,1,4010244458009,7,3,1,1383867488007] ++ ([0,2,5,3538022391831,3,-3897376731681,9,2,1,1284001007173,0,1,1,1120140340,11,3,1,84181840610,0,2,9,3599457499689,3,1680210510,13,3,1,2562648215114,0,2,9,2731597250068,5,1680210510,15,4,1,1383307417837,0,3,13,4717363189108,11,-5196502308908,7,2240280680,23,4] ++ [1,1383307417837,0,1,7,2240280680,31,5,1,1382747347667,0,2,23,2800350850,15,2800350850,39,4,1,1142631529356,0,1,7,964943834604,47,5,1,1142071459186,0,2,39,2800350850,15,1206179793255,55,5,1,1142071459186,0,2,39,2800350850,23,1206179793255,63,6,1,1141511389016])) ++ (([0,3,55,3360421020,47,3360421020,31,1447415751906,95,6,1,383165241801,0,1,31,5997492635196,127,7,1,141929283150,0,2,95,1688651710557,63,6997074741062,133,3,1,2421279002134,0,1,5,425787849450,135,4,1,1241938204857,0,2,133,4717363189108,7,567717132600,141,4,1,2420718931964] ++ [0,2,133,2240280680,13,567717132600,143,5,1,1241378134687,0,3,141,5896703986385,135,2800350850,15,709646415750,151,5,1,1241378134687,0,2,135,2800350850,23,709646415750,159,6,1,1240818064517,0,3,151,3360421020,143,3360421020,31,851575698900,167,5,1,1000702246206,0,2,135,1206179793255]) ++ ([39,709646415750,175,6,1,1000142176036,0,3,167,3360421020,143,1447415751906,47,851575698900,183,6,1,1000142176036,0,3,167,3360421020,151,1447415751906,55,851575698900,191,7,1,999582105866,0,4,183,3920491190,175,3920491190,159,1688651710557,63,993504982050,223,7,1,241235958651,0,2,159,6997074741062] ++ [95,993504982050,255,8,1,0,0,3,223,1929887669208,191,7996656846928,127,1135434265200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255],30,255,-10826772823712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1203739657750,0,4667733190782,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,1284561077343,0,6029195196531,[(0, -80821419593)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3920491187,0,3467914024219,[(0, 1199819166563)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,84741910780,0,3629556863405,[(2, -161642839186),(1, 2399638333126)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2563208285284,0,12364641634314,[(1, 4010244458009)],[5,7,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1383867488007,0,8826619242483,[(5, 3538022391831),(3, -3897376731681)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1284001007173,0,7227334152584,[(1, 1120140340)],[9,11,13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,84181840610,0,3627876652895,[(9, 3599457499689),(3, 1680210510)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2562648215114,0,13541742150911,[(9, 2731597250068),(5, 1680210510)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1383307417837,0,8824378961803,[(13, 4717363189108),(11, -5196502308908),(7, 2240280680)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1383307417837,0,8824378961803,[(7, 2240280680)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1382747347667,0,8821578610953,[(23, 2800350850),(15, 2800350850)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1142631529356,0,8138669778132,[(7, 964943834604)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1142071459186,0,8135869427282,[(39, 2800350850),(15, 1206179793255)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1142071459186,0,8135869427282,[(39, 2800350850),(23, 1206179793255)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1141511389016,0,8132509006262,[(55, 3360421020),(47, 3360421020),(31, 1447415751906)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,383165241801,0,2824085975757,[(31, 5997492635196)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,141929283150,0,1135434265200,[(95, 1688651710557),(63, 6997074741062)],[127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,2421279002134,0,13650486371248,[(5, 425787849450)],[133,135,141,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1241938204857,0,8933123182140,[(133, 4717363189108),(7, 567717132600)],[135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,2420718931964,0,14827026817675,[(133, 2240280680),(13, 567717132600)],[141,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1241378134687,0,8930322831290,[(141, 5896703986385),(135, 2800350850),(15, 709646415750)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1241378134687,0,8930322831290,[(135, 2800350850),(23, 709646415750)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1240818064517,0,8926962410270,[(151, 3360421020),(143, 3360421020),(31, 851575698900)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1000702246206,0,8003937759138,[(135, 1206179793255),(39, 709646415750)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1000142176036,0,8000577338118,[(167, 3360421020),(143, 1447415751906),(47, 851575698900)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1000142176036,0,8000577338118,[(167, 3360421020),(151, 1447415751906),(55, 851575698900)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,999582105866,0,7996656846928,[(183, 3920491190),(175, 3920491190),(159, 1688651710557),(63, 993504982050)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,241235958651,0,1929887669208,[(159, 6997074741062),(95, 993504982050)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 1929887669208),(191, 7996656846928),(127, 1135434265200)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,133,135,141,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(29, 197, 162313201377973),(28, 44, -53721941011899),(27, 114, -764319815737055),(26, 20, -143017162679101),(25, 33, -213966220112744),(24, 7, -49103823951538),(23, 33, -255843824708438),(22, 7, -56805452382930),(21, 15, -102797077727635),(20, 3, -20404433817649),(19, 4, -29501680612279),(18, 1, -6471561935846),(17, 39, -60460916210817),(16, 11, -39710137561057),(15, 28, -235244040215623),(14, 6, -52372773748515),(13, 11, -93167410347201),(12, 3, -26555801759529),(11, 11, -105682556548213),(10, 3, -29443912421301),(9, 8, -76269447986262),(8, 2, -15070546427683),(7, 3, -25600208588770),(6, 1, -10906474102965),(5, 3, -29450633263341),(4, 1, -6897349785296),(3, 2, -18296552406514),(2, 1, -9626953657149),(1, 1, -10907594243305),(0, 1, -10826772823712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,54,[52,53]⟩,⟨3,22,[21]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩]
def batchB005 : List Choice := [⟨9,4,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[2,3]⟩,⟨127,2,[1]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R01167

namespace NOTTKernel.R01167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,5],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01167
