import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007923917520,[],[[304314030219200000,0,3,4],[222486124004800000,0,5,6],[170081404331000000,4,3,4],[12500983218300000,4,5,6],[12053605389570000,7,6,7],[85040702165500000000,25,7,20,173],[9904896900000000,1,0],[9904896900000000,1,1],[9904896900000000,1,2],[9904896900000000,1,3],[9904896900000000,1,4],[9904896900000000,1,5],[9904896900000000,1,6],[9904896900000000,1,7]]⟩
def wire : List Int := (([8,1,-15404778987220,27,0,0,0,1708737960826,0,0,1,1,1,1707747471136,0,1,0,990489690,2,1,1,1707747471136,0,1,0,990489690,3,2,1,1830576243799,0,2,2,-245657545326,1,-245657545326,5,2,1,1839676959582,0,1,1,-263858976892,7,3,1,1962505732245] ++ ([0,2,5,-368486317989,3,-395788465338,11,3,1,4952448447,0,1,3,5476871386056,15,4,1,136881936893,0,2,11,-527717953784,7,7302495181408,21,3,1,3715273612808,0,1,5,-2583649657486,23,4,1,3838102385471,0,2,21,-491315090652,7,-4459246310712,31,5,1,2021579305902,0,2] ++ [23,9082615397845,15,-9423486845045,37,3,1,1704575921927,0,1,5,405303112965,39,4,1,1827404694590,0,2,37,-491315090652,7,540404150620,47,5,1,1780899238,0,2,39,9128118976760,15,675505188275,53,4,1,3580172575153,0,2,37,-4459246310712,21,540404150620,55,5,1,3703001347816,0,3])) ++ ([53,-614143863315,39,-6334842963938,23,675505188275,63,6,1,1886478268247,0,3,55,10899138477414,47,-11308184214054,31,810606225930,95,6,1,631545031698,0,1,31,10565066885272,127,7,1,496443994043,0,2,95,945707263585,63,9730239919428,149,4,1,3218829618765,0,1,21,1985775976172,151,5,1,3341658391428] ++ ([0,2,149,-614143863315,23,2482219970215,159,6,1,1525135311859,0,2,151,10899138477414,31,2978663964258,181,5,1,3083728581110,0,2,149,675505188275,53,2482219970215,183,6,1,3206557353773,0,3,181,-736972635978,151,810606225930,55,2978663964258,191,7,1,1390034274204,0,3,183,12715661556983,159,945707263585] ++ [63,3475107958301,223,7,1,135101037655,0,2,159,11955101159476,95,3475107958301,255,8,1,0,0,3,223,1080808301240,191,11120274193632,127,3971551952344])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255],27,255,-15404778987220,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1708737960826,0,7773599222629,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] (HAppend.hAppend [⟨1,1707747471136,0,7772608732939,[(0, 990489690)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] [⟨2,1707747471136,0,7772608732939,[(0, 990489690)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,1830576243799,0,8018266278265,[(2, -245657545326),(1, -245657545326)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1839676959582,0,10003121709412,[(1, -263858976892)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1962505732245,0,10371608027401,[(5, -368486317989),(3, -395788465338)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4952448447,0,2541394892209,[(3, 5476871386056)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,136881936893,0,3069112845993,[(11, -527717953784),(7, 7302495181408)],[15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3715273612808,0,23103698404895,[(5, -2583649657486)],[21,23,31,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3838102385471,0,23595013495547,[(21, -491315090652),(7, -4459246310712)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2021579305902,0,14512398097702,[(23, 9082615397845),(15, -9423486845045)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,1704575921927,0,11030411543826,[(5, 405303112965)],[37,39,47,53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1827404694590,0,11521726634478,[(37, -491315090652),(7, 540404150620)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1780899238,0,2393607657718,[(39, 9128118976760),(15, 675505188275)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3580172575153,0,23986786485871,[(37, -4459246310712),(21, 540404150620)],[53,55,63,127,181,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3703001347816,0,24600930349186,[(53, -614143863315),(39, -6334842963938),(23, 675505188275)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1886478268247,0,13701791871772,[(55, 10899138477414),(47, -11308184214054),(31, 810606225930)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,631545031698,0,4555916259541,[(31, 10565066885272)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,496443994043,0,3971551952344,[(95, 945707263585),(63, 9730239919428)],[127,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨19,3218829618765,0,22350976071316,[(21, 1985775976172)],[149,151,159,181,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3341658391428,0,22965119934631,[(149, -614143863315),(23, 2482219970215)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1525135311859,0,12065981457217,[(151, 10899138477414),(31, 2978663964258)],[159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨22,3083728581110,0,23098963114637,[(149, 675505188275),(53, 2482219970215)],[181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3206557353773,0,23835935750615,[(181, -736972635978),(151, 810606225930),(55, 2978663964258)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1390034274204,0,11120274193632,[(183, 12715661556983),(159, 945707263585),(63, 3475107958301)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,135101037655,0,1080808301240,[(159, 11955101159476),(95, 3475107958301)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 1080808301240),(191, 11120274193632),(127, 3971551952344)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,149,151,159,181,183,191,223]⟩
def initial : Sparse.Cells := [(26, 120, 178523495854484),(25, 23, 10531660622361),(24, 60, -510487362647942),(23, 18, -307431172173160),(22, 3, -48058059680488),(21, 14, -144547700119377),(20, 5, -87197739101686),(19, 1, -16265521155736),(18, 37, -160543266903103),(17, 9, -43568027115635),(16, 28, -397933322903717),(15, 10, -203804126255282),(14, 2, -37432483653457),(13, 9, -69988750446376),(12, 4, -62259049809048),(11, 1, -15262344361457),(10, 9, -138653629083083),(9, 4, -80246953963495),(8, 1, -18251297131908),(7, 5, -47619702485743),(6, 2, -20345149313600),(5, 3, -48126602808799),(4, 1, -15667647474422),(3, 2, -31298892085712),(2, 1, -15403788497530),(1, 1, -15403788497530),(0, 1, -15404778987220)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,73,[]⟩]
def batchB001 : List Choice := [⟨2,70,[]⟩]
def batchB002 : List Choice := [⟨3,42,[]⟩,⟨5,27,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨11,43,[1,26,42]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,3,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R06889

namespace NOTTKernel.R06889
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06889
