import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003601388210,[],[[458134041100700000,0,2,3],[253101471042400000,0,4,5],[239476904501200000,0,5,6],[24643791677850000000,25,6,20,157],[5144840300000000,1,0],[5144840300000000,1,1],[5144840300000000,1,2],[5144840300000000,1,3],[5144840300000000,1,4],[5144840300000000,1,5],[5144840300000000,1,6]]⟩
def wire : List Int := (([7,4,-7060906078574,30,0,0,0,496477221767,0,0,1,1,1,495962737737,0,1,0,514484030,2,1,1,495962737737,0,1,0,514484030,3,2,1,495448253707,0,2,2,1028968060,1,1028968060,5,2,1,495448253707,0,1,1,1028968060,7,3,1,494933769677] ++ ([0,2,5,1543452090,3,1543452090,9,2,1,495448253707,0,1,1,4582369379067,11,3,1,494933769677,0,2,9,1543452090,3,4582883863097,13,3,1,494933769677,0,2,9,1543452090,5,1543452090,15,4,1,494419285647,0,3,13,2057936120,11,2057936120,7,2057936120,19,3] ++ [1,494933769677,0,1,3,1543452090,23,4,1,494419285647,0,2,19,2057936120,7,2057936120,27,4,1,494419285647,0,2,19,4583398347127,11,2057936120,31,5,1,493904801617,0,3,27,2572420150,23,2572420150,15,2572420150,35,3,1,494933769677,0,1,3,2532558162514,39,4])) ++ (([1,494419285647,0,2,35,2057936120,7,2533072646544,43,4,1,494419285647,0,2,35,4583398347127,11,2533072646544,47,5,1,493904801617,0,3,43,2572420150,39,2572420150,15,2533587130574,51,4,1,494419285647,0,2,35,2057936120,19,2057936120,55,5,1,493904801617,0,3,51,2572420150] ++ [39,2572420150,23,2572420150,59,5,1,493904801617,0,3,51,4583912831157,43,2572420150,27,2572420150,63,6,1,493390317587,0,4,59,3086904180,55,3086904180,47,3086904180,31,3086904180,75,4,1,1543452090,0,1,11,4368330315360,79,5,1,1028968060,0,2,75,2572420150,15,4861720632947]) ++ ([91,5,1,1028968060,0,2,75,2572420150,27,4861720632947,95,6,1,514484030,0,3,91,3086904180,79,3086904180,31,5355110950534,107,5,1,1028968060,0,2,75,2533587130574,43,2466951587935,111,6,1,514484030,0,3,107,3086904180,79,2534101614604,47,2960341905522,123,6,1,514484030] ++ [0,3,107,3086904180,91,3086904180,59,2960341905522,127,7,1,0,0,4,123,3601388210,111,3601388210,95,3601388210,63,3453732223109])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127],30,127,-7060906078574,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,496477221767,0,3464536387739,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,495962737737,0,3464021903709,[(0, 514484030)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] [⟨2,495962737737,0,3464021903709,[(0, 514484030)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,495448253707,0,3462992935649,[(2, 1028968060),(1, 1028968060)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,495448253707,0,3462992935649,[(1, 1028968060)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,494933769677,0,3461449483559,[(5, 1543452090),(3, 1543452090)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,495448253707,0,2970117102092,[(1, 4582369379067)],[9,11,13,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,494933769677,0,2968573650002,[(9, 1543452090),(3, 4582883863097)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,494933769677,0,3461449483559,[(9, 1543452090),(5, 1543452090)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,494419285647,0,3459391547439,[(13, 2057936120),(11, 2057936120),(7, 2057936120)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,494933769677,0,3461449483559,[(3, 1543452090)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,494419285647,0,3459391547439,[(19, 2057936120),(7, 2057936120)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,494419285647,0,2966515713882,[(19, 4583398347127),(11, 2057936120)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,493904801617,0,3456819127289,[(27, 2572420150),(23, 2572420150),(15, 2572420150)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,494933769677,0,2968573650002,[(3, 2532558162514)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,494419285647,0,2966515713882,[(35, 2057936120),(7, 2533072646544)],[39,47,55,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,494419285647,0,2473639880325,[(35, 4583398347127),(11, 2533072646544)],[43,47,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,493904801617,0,2963943293732,[(43, 2572420150),(39, 2572420150),(15, 2533587130574)],[47,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,494419285647,0,3459391547439,[(35, 2057936120),(19, 2057936120)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,493904801617,0,3456819127289,[(51, 2572420150),(39, 2572420150),(23, 2572420150)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,493904801617,0,2963943293732,[(51, 4583912831157),(43, 2572420150),(27, 2572420150)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,493390317587,0,3453732223109,[(59, 3086904180),(55, 3086904180),(47, 3086904180),(31, 3086904180)],[63,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,1543452090,0,9260712540,[(11, 4368330315360)],[75,79,91,95,107,111,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1028968060,0,6688292390,[(75, 2572420150),(15, 4861720632947)],[79,95,111,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1028968060,0,6688292390,[(75, 2572420150),(27, 4861720632947)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,514484030,0,3601388210,[(91, 3086904180),(79, 3086904180),(31, 5355110950534)],[95,127]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1028968060,0,6688292390,[(75, 2533587130574),(43, 2466951587935)],[107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,514484030,0,3601388210,[(107, 3086904180),(79, 2534101614604),(47, 2960341905522)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,514484030,0,3601388210,[(107, 3086904180),(91, 3086904180),(59, 2960341905522)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 3601388210),(111, 3601388210),(95, 3601388210),(63, 3453732223109)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(29, 168, 174092106910818),(28, 30, 68119216765388),(27, 37, 73369249174825),(26, 8, 25894043403101),(25, 37, 34801392924413),(24, 8, 17619770944769),(23, 11, 6456308717781),(22, 3, 5675554655919),(21, 64, -223611158606624),(20, 14, -16888774726670),(19, 14, -81027540480768),(18, 4, -23161015532248),(17, 18, -40167070239537),(16, 5, 282969415785),(15, 5, -22623732639250),(14, 2, -9053608927940),(13, 18, -85725335027169),(12, 5, -12372104136335),(11, 5, -35278806191370),(10, 2, -14115638348788),(9, 8, -38120728262164),(8, 2, -9534297937781),(7, 3, -7429436290161),(6, 1, -2478022215477),(5, 3, -21173457523182),(4, 1, -7059362626484),(3, 2, -14118725252968),(2, 1, -7060391594544),(1, 1, -7060391594544),(0, 1, -7060906078574)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,50,[1,37,40,47]⟩]
def batchB004 : List Choice := [⟨7,20,[17]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,14,[]⟩,⟨23,10,[7]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,2,[]⟩,⟨55,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R00600

namespace NOTTKernel.R00600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00600
