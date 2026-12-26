import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008212483399,[],[[409553023754100000,0,5,6],[30748693069000000,4,1,2],[8570860521450000,7,4,5],[79840340209100000,4,5,6],[454834110753000000000,5,6,7],[1600886312747000,12,3,6],[94288647701600000000,25,7,20,173],[10265604250000000,1,0],[10265604250000000,1,1],[10265604250000000,1,2],[10265604250000000,1,3],[10265604250000000,1,4],[10265604250000000,1,5],[10265604250000000,1,6],[10265604250000000,1,7]]⟩
def wire : List Int := (([8,1,-13400641785548,25,0,0,0,1916370485983,0,0,1,1,1,1937728974113,0,1,0,-21358488130,2,1,1,1585471946314,0,1,0,330898539669,3,2,1,1606830434444,0,2,2,-42716976260,1,661797079338,5,2,1,2492956801757,0,1,1,-1110455655288,7,3,1,2162058262088] ++ ([0,2,5,992695619007,3,-1665683482932,11,3,1,4917561272,0,1,3,4805738619516,15,4,1,1073103267342,0,2,11,-4272742824280,7,4355819978984,21,3,1,1421815450927,0,1,5,3213424052490,23,4,1,1090916911258,0,2,21,1323594158676,7,4284565403320,31,5,1,1961916512,0,2] ++ [23,5444774973730,15,5355706754150,37,3,1,2492489123714,0,1,5,1403034129,39,4,1,2161590584045,0,2,37,1323594158676,7,1870712172,47,5,1,1072635589299,0,2,39,5444774973730,15,2338390215,53,4,1,1421347772884,0,2,37,4284565403320,21,1870712172,55,5,1,1090449233215,0,3])) ++ ([53,1654492698345,39,5355706754150,23,2338390215,63,6,1,1494238469,0,3,55,6533729968476,47,6426848104980,31,2806068258,79,5,1,2503574432577,0,1,15,-3056825588634,95,6,1,1432433081747,0,2,79,6426848104980,31,-4487296753869,111,6,1,2503106754534,0,2,79,2806068258,47,-8582826991410,127,7] ++ ([1,1431965403704,0,3,111,7497989455810,95,3273746301,63,-10013298156645,207,6,1,1071609028873,0,1,79,8591792422224,223,7,1,467678043,0,2,207,7497989455810,95,10023757825928,239,7,1,1071141350830,0,2,207,3273746301,111,10023757825928,255,8,1,0,0,3,239,8569130806640,223,3741424344] ++ [127,11455723229632])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255],25,255,-13400641785548,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1916370485983,0,7622115254040,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,1937728974113,0,7995730769969,[(0, -21358488130)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1585471946314,0,7291216714371,[(0, 330898539669)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,1606830434444,0,7333933690631,[(2, -42716976260),(1, 661797079338)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2492956801757,0,11427024326141,[(1, -1110455655288)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2162058262088,0,11156757874379,[(5, 992695619007),(3, -1665683482932)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4917561272,0,2528195071115,[(3, 4805738619516)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1073103267342,0,6800937895395,[(11, -4272742824280),(7, 4355819978984)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1421815450927,0,8213600273651,[(5, 3213424052490)],[21,23,31,53,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1090916911258,0,6890006114975,[(21, 1323594158676),(7, 4284565403320)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1961916512,0,1445231141245,[(23, 5444774973730),(15, 5355706754150)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2492489123714,0,13915213143128,[(5, 1403034129)],[37,39,47,53,55,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,2161590584045,0,13314048151697,[(37, 1323594158676),(7, 1870712172)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1072635589299,0,7869273177967,[(39, 5444774973730),(15, 2338390215)],[47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1421347772884,0,9630647739808,[(37, 4284565403320),(21, 1870712172)],[53,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1090449233215,0,7976155041463,[(53, 1654492698345),(39, 5355706754150),(23, 2338390215)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1494238469,0,1442425072987,[(55, 6533729968476),(47, 6426848104980),(31, 2806068258)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,2503574432577,0,16093523302378,[(15, -3056825588634)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1432433081747,0,10027499250272,[(79, 6426848104980),(31, -4487296753869)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,2503106754534,0,18592888632568,[(79, 2806068258),(47, -8582826991410)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1431965403704,0,11455723229632,[(111, 7497989455810),(95, 3273746301),(63, -10013298156645)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,1071609028873,0,7501730880154,[(79, 8591792422224)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,467678043,0,3741424344,[(207, 7497989455810),(95, 10023757825928)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,1071141350830,0,8569130806640,[(207, 3273746301),(111, 10023757825928)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 8569130806640),(223, 3741424344),(127, 11455723229632)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 94, 70775687861285),(23, 19, -122095581252146),(22, 19, 27184926528358),(21, 5, -26808168413407),(20, 56, -638718730663015),(19, 14, -235636391133236),(18, 14, -123829461900277),(17, 5, -69767130524527),(16, 28, -103898214072996),(15, 10, -92653652173760),(14, 2, -21563648655821),(13, 9, -88637848027309),(12, 4, -55945637291947),(11, 1, -14531052894837),(10, 9, -45810901115829),(9, 4, -39885532200142),(8, 1, -11319031876476),(7, 5, -54483002581357),(6, 2, -16261186177447),(5, 3, -42743790692302),(4, 1, -14532455928966),(3, 2, -25872663416479),(2, 1, -13069743245879),(1, 1, -13422000273678),(0, 1, -13400641785548)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,81,[]⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩,⟨5,29,[]⟩]
def batchB004 : List Choice := [⟨7,28,[]⟩,⟨11,35,[]⟩,⟨15,14,[]⟩]
def batchB007 : List Choice := [⟨21,22,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06876

namespace NOTTKernel.R06876
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06876
