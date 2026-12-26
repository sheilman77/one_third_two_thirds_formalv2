import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016586781872,[],[[153348408016700000,4,5,6],[3354169723216000,12,4,6],[255617309830850000000,25,7,20,173],[20733477340000000,1,0],[20733477340000000,1,1],[20733477340000000,1,2],[20733477340000000,1,3],[20733477340000000,1,4],[20733477340000000,1,5],[20733477340000000,1,6],[20733477340000000,1,7]]⟩
def wire : List Int := (([8,1,-39145521189447,24,0,0,0,5128932978487,0,0,1,1,1,5126859630753,0,1,0,2073347734,2,1,1,5126859630753,0,1,0,2073347734,3,2,1,5124786283019,0,2,2,4146695468,1,4146695468,5,2,1,5124786283019,0,1,1,4146695468,7,3,1,5234350576322] ++ [0,2,5,-328692879909,3,-328692879909,11,3,1,5234350576322,0,1,3,-328692879909,15,4,1,5343914869625,0,2,11,-438257173212,7,-438257173212,21,3,1,1768543212069,0,1,5,10068729212850,23,4,1,1878107505372,0,2,21,-438257173212,7,13424972283800,31,5,1,1987671798675,0,2]) ++ ([23,-547821466515,15,16781215354750,39,4,1,3587155507385,0,1,7,6588780275748,47,5,1,3696719800688,0,2,39,-547821466515,15,8235975344685,55,5,1,230912436435,0,2,39,16781215354750,23,8235975344685,63,6,1,340476729738,0,3,55,-657385759818,47,20137458425700,31,9883170413622,75,4,1,10008293390935] ++ ([0,1,11,-19095771258452,79,5,1,10117857684238,0,2,75,-547821466515,15,-23869714073065,95,6,1,6761614613288,0,2,79,20137458425700,31,-28643656887678,111,6,1,8470662615301,0,2,79,9883170413622,47,-28643656887678,127,7,1,5114419544351,0,3,111,23493701496650,95,11530365482559,63,-33417599702291,207,6] ++ [1,5003438139887,0,1,79,30686517266106,223,7,1,1647195068937,0,2,207,23493701496650,95,35800936810457,239,7,1,3356243070950,0,2,207,11530365482559,111,35800936810457,255,8,1,0,0,3,239,26849944567600,223,13177560551496,127,40915356354808])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255],24,255,-39145521189447,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5128932978487,0,24713038320224,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,5126859630753,0,24710964972490,[(0, 2073347734)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,5126859630753,0,28176772336743,[(0, 2073347734)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,5124786283019,0,28172625641275,[(2, 4146695468),(1, 4146695468)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5124786283019,0,24706818277022,[(1, 4146695468)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5234350576322,0,28501318521184,[(5, -328692879909),(3, -328692879909)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5234350576322,0,33723885247677,[(3, -328692879909)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5343914869625,0,34162142420889,[(11, -438257173212),(7, -438257173212)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1768543212069,0,14638089064172,[(5, 10068729212850)],[21,23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1878107505372,0,15076346237384,[(21, -438257173212),(7, 13424972283800)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1987671798675,0,17380927066139,[(23, -547821466515),(15, 16781215354750)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,3587155507385,0,23621586247449,[(7, 6588780275748)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3696719800688,0,27635215078217,[(39, -547821466515),(15, 8235975344685)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,230912436435,0,6840370892699,[(39, 16781215354750),(23, 8235975344685)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,340476729738,0,7497756652517,[(55, -657385759818),(47, 20137458425700),(31, 9883170413622)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,10008293390935,0,66809957847737,[(11, -19095771258452)],[75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,10117857684238,0,67357779314252,[(75, -547821466515),(15, -23869714073065)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,6761614613288,0,48978497361953,[(79, 20137458425700),(31, -28643656887678)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8470662615301,0,62650881378057,[(79, 9883170413622),(47, -28643656887678)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,5114419544351,0,40915356354808,[(111, 23493701496650),(95, 11530365482559),(63, -33417599702291)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨20,5003438139887,0,36671262048146,[(79, 30686517266106)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1647195068937,0,13177560551496,[(207, 23493701496650),(95, 35800936810457)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,3356243070950,0,26849944567600,[(207, 11530365482559),(111, 35800936810457)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 26849944567600),(223, 13177560551496),(127, 40915356354808)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(23, 100, 157589451715590),(22, 22, -460273315461522),(21, 23, -264414541854201),(20, 7, -222297379001655),(19, 55, -2261849963654735),(18, 15, -855702546994635),(17, 16, -779388062296408),(16, 7, -437102999864397),(15, 2, -117127530569212),(14, 24, -361628331679402),(13, 7, -122987988141897),(12, 8, -258632484924168),(11, 3, -98637641251218),(10, 9, -225454359422809),(9, 4, -107637894333669),(8, 1, -29070571933395),(7, 5, -199531255996830),(6, 2, -78935988052308),(5, 3, -118403982078462),(4, 1, -39139301146245),(3, 2, -78278602292490),(2, 1, -39143447841713),(1, 1, -39143447841713),(0, 1, -39145521189447)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,40,[]⟩,⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩,⟨7,30,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,35,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨39,10,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def batchB018 : List Choice := [⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB018)))⟩
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB018)))
end NOTTKernel.R06926

namespace NOTTKernel.R06926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06926
