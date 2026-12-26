import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080759085360,[],[[50000000000000000,7,5,6],[1022845454545000000000,5,6,7],[198857727272750000000,25,7,20,173],[100948856700000000,1,0],[100948856700000000,1,1],[100948856700000000,1,2],[100948856700000000,1,3],[100948856700000000,1,4],[100948856700000000,1,5],[100948856700000000,1,6],[100948856700000000,1,7]]⟩
def wire : List Int := (([8,1,-32168385068477,18,0,0,0,4057913630815,0,0,1,1,1,4047818745145,0,1,0,10094885670,2,1,1,4047818745145,0,1,0,10094885670,3,2,1,4037723859475,0,2,2,20189771340,1,20189771340,5,2,1,4037723859475,0,1,1,20189771340,7,3,1,6293224428350] ++ [0,2,5,-6766501706625,3,-6766501706625,15,4,1,6283129542680,0,1,7,40379542680,23,4,1,6283129542680,0,1,7,40379542680,31,5,1,6273034657010,0,2,23,50474428350,15,50474428350,47,5,1,30284657010,0,1,15,31264224428350,63,6,1,20189771340,0,2,47,60569314020]) ++ ([31,37517069314020,71,4,1,9237438633590,0,1,7,-11776856820960,79,5,1,9227343747920,0,2,71,50474428350,15,-14721071026200,87,5,1,9227343747920,0,2,71,50474428350,23,-14721071026200,95,6,1,9217248862250,0,3,87,60569314020,79,60569314020,31,-17665285231440,111,6,1,2974498862250,0,2] ++ [79,37517069314020,47,-17665285231440,127,7,1,2964403976580,0,3,111,70664199690,95,43769914199690,63,-20609499436680,255,8,1,0,0,1,127,23715231812640]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255],18,255,-32168385068477,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4057913630815,0,27734688611395,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨1,4047818745145,0,27724593725725,[(0, 10094885670)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,4047818745145,0,27724593725725,[(0, 10094885670)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] [⟨3,4037723859475,0,27704403954385,[(2, 20189771340),(1, 20189771340)],[3,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4037723859475,0,27704403954385,[(1, 20189771340)],[5,7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6293224428350,0,34470905661010,[(5, -6766501706625),(3, -6766501706625)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6283129542680,0,34430526118330,[(7, 40379542680)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6283129542680,0,40673276118330,[(7, 40379542680)],[23,31,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6273034657010,0,40622801689980,[(23, 50474428350),(15, 50474428350)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,30284657010,0,3166301689980,[(15, 31264224428350)],[47,63,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,20189771340,0,3105732375960,[(47, 60569314020),(31, 37517069314020)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,9237438633590,0,61353439754700,[(7, -11776856820960)],[71,79,87,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,9227343747920,0,61302965326350,[(71, 50474428350),(15, -14721071026200)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,9227343747920,0,67545715326350,[(71, 50474428350),(23, -14721071026200)],[87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,9217248862250,0,67485146012330,[(87, 60569314020),(79, 60569314020),(31, -17665285231440)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2974498862250,0,23785896012330,[(79, 37517069314020),(47, -17665285231440)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2964403976580,0,23715231812640,[(111, 70664199690),(95, 43769914199690),(63, -20609499436680)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 23715231812640)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127]⟩
def initial : Sparse.Cells := [(17, 36, 299571618454188),(16, 36, -554176726800852),(15, 9, -163342268588328),(14, 18, -963445037176656),(13, 6, -312648834336942),(12, 6, -312648834336942),(11, 3, -152044376817156),(10, 9, -30398359497378),(9, 3, -22799994441186),(8, 6, -232882488882372),(7, 3, -116592667726236),(6, 3, -116592667726236),(5, 3, -116713806354276),(4, 1, -32138100411467),(3, 2, -64276200822934),(2, 1, -32158290182807),(1, 1, -32158290182807),(0, 1, -32168385068477)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07696

namespace NOTTKernel.R07696
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07696
