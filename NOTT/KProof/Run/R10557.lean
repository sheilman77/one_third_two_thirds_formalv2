import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,7,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002530650840,[],[[213984836092200000,0,4,5],[416081625734900000,0,5,6],[315545681266300000,0,6,7],[4106623594340000000,1,7],[13353254098700000,4,6,7],[3163313550000000,1,0],[3163313550000000,1,1],[3163313550000000,1,2],[3163313550000000,1,3],[3163313550000000,1,4],[3163313550000000,1,5],[3163313550000000,1,6]]⟩
def wire : List Int := (([8,7,-6959245363058,23,0,0,0,412876678917,0,0,1,1,0,412560347562,0,1,0,316331355,2,1,0,412560347562,0,1,0,316331355,3,2,1,412244016207,0,2,2,632662710,1,632662710,5,2,1,412244016207,0,1,1,632662710,7,3,1,421648853836] ++ [0,2,5,-28214512887,3,-28214512887,15,4,1,431053691465,0,1,7,-37619350516,31,5,1,430737360110,0,1,15,1581656775,47,5,1,430737360110,0,1,15,2141430017697,63,6,1,430421028755,0,2,47,1897988130,31,1897988130,71,4,1,278078812511,0,1,7,4735096422649]) ++ ([79,5,1,287483650140,0,2,71,-47024188145,15,4878666463974,95,6,1,287167318785,0,2,79,1897988130,31,5022236505299,111,6,1,287167318785,0,2,79,2141746349052,47,861420247950,127,7,1,286850987430,0,3,111,2214319485,95,2214319485,63,1004990289275,143,5,1,144202704035,0,1] ++ ([15,4589711749813,159,6,1,143886372680,0,2,143,1897988130,31,4876562737243,175,6,1,143886372680,0,2,143,2141746349052,47,4876562737243,191,7,1,143570041325,0,3,175,2214319485,159,2214319485,63,5163413724673,207,6,1,632662710,0,2,143,5022236505299,79,1721105924580,223,7,1,316331355] ++ [0,3,207,2214319485,159,5165806546624,95,2007956912010,239,7,1,316331355,0,3,207,2142062680407,175,1004990289275,111,2007956912010,255,8,1,0,0,4,239,2530650840,223,2530650840,191,1148560330600,127,2294807899440])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255],23,255,-6959245363058,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,412876678917,0,3238392964282,[],[0,1,2,3,5,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩] [⟨1,412560347562,0,3238076632927,[(0, 316331355)],[1,3,5,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,412560347562,0,3238076632927,[(0, 316331355)],[2,3,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,412244016207,0,3237443970217,[(2, 632662710),(1, 632662710)],[3,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,412244016207,0,3237443970217,[(1, 632662710)],[5,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,421648853836,0,3265658483104,[(5, -28214512887),(3, -28214512887)],[7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,431053691465,0,3303277833620,[(7, -37619350516)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,430737360110,0,3301696176845,[(15, 1581656775)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,430737360110,0,2871907810800,[(15, 2141430017697)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,430421028755,0,3299798188715,[(47, 1897988130),(31, 1897988130)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,278078812511,0,1678826706760,[(7, 4735096422649)],[71,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,287483650140,0,1725850894905,[(71, -47024188145),(15, 4878666463974)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,287167318785,0,2010487562850,[(79, 1897988130),(31, 5022236505299)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,287167318785,0,2010487562850,[(79, 2141746349052),(47, 861420247950)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,286850987430,0,2294807899440,[(111, 2214319485),(95, 2214319485),(63, 1004990289275)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,144202704035,0,1152672638215,[(15, 4589711749813)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,143886372680,0,1150774650085,[(143, 1897988130),(31, 4876562737243)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,143886372680,0,1007520940115,[(143, 2141746349052),(47, 4876562737243)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,143570041325,0,1148560330600,[(175, 2214319485),(159, 2214319485),(63, 5163413724673)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,632662710,0,4744970325,[(143, 5022236505299),(79, 1721105924580)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,316331355,0,2530650840,[(207, 2214319485),(159, 5165806546624),(95, 2007956912010)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,316331355,0,2530650840,[(207, 2142062680407),(175, 1004990289275),(111, 2007956912010)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 2530650840),(223, 2530650840),(191, 1148560330600),(127, 2294807899440)],[255]⟩]))))))).toArray,[3,5,7,15,31,47,63,71,79,95,111,127,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(22, 90, 50525801899902),(21, 24, 34697002549347),(20, 24, 20787988203360),(19, 9, 4758382368234),(18, 18, -19329252091776),(17, 6, -896428832961),(16, 6, -13735518998493),(15, 3, -7303255447749),(14, 24, -61500883538709),(13, 9, -12545069053329),(12, 9, -19321255529580),(11, 6, -13331707247394),(10, 3, -6754243377693),(9, 6, -35704358442180),(8, 3, -14648100644097),(7, 3, -21067645726863),(6, 3, -21072390697188),(5, 3, -20959532645640),(4, 1, -6958296368993),(3, 2, -13916592737986),(2, 1, -6958929031703),(1, 1, -6958929031703),(0, 1, -6959245363058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[59]⟩]
def batchB001 : List Choice := [⟨5,68,[59]⟩]
def batchB002 : List Choice := [⟨7,42,[33]⟩,⟨15,26,[14]⟩,⟨31,15,[6,8,11]⟩,⟨47,6,[]⟩]
def batchB006 : List Choice := [⟨63,6,[1,3,5]⟩,⟨71,2,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,7,[4]⟩,⟨159,4,[1]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R10557

namespace NOTTKernel.R10557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,7,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10557
