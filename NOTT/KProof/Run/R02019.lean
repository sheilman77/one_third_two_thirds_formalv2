import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012799097345,[],[[113137759554200000,4,3,4],[220097128601100000,4,4,5],[33338255592240000,7,5,6],[22025711731790000000,1,7],[1132854273213000000000,5,6,7],[15998871680000000,1,0],[15998871680000000,1,1],[15998871680000000,1,2],[15998871680000000,1,3],[15998871680000000,1,4],[15998871680000000,1,5],[15998871680000000,1,6]]⟩
def wire : List Int := (([8,2,-18269479492421,29,0,0,0,2213770383351,0,0,1,1,0,2294534785139,0,1,0,-80764401788,2,1,1,2454765494761,0,1,0,-240995111410,3,2,1,2535529896549,0,2,2,-161528803576,1,-481990222820,5,2,1,2292934897971,0,1,1,3199774336,7,3,1,4655637334962] ++ ([0,2,5,-7088107310973,3,-6360322315239,9,2,1,1079193013474,0,1,1,2430683543330,11,3,1,1320188124884,0,2,9,-722985334230,3,3646025314995,13,3,1,1077593126306,0,2,9,4799661504,5,3646025314995,15,4,1,3440295563297,0,3,13,-9450809747964,11,-8480429753652,7,4861367086660,18,2] ++ [1,1140976918547,0,1,2,2627577152428,19,3,1,1221741320335,0,2,18,-242293205364,3,3941365728642,23,4,1,3341848758748,0,2,19,-8480429753652,7,5255154304856,27,4,1,6399548670,0,2,19,4861367086660,11,5255154304856,31,5,1,2126506987083,0,3,27,-10600537192065,23,6076708858325,15,6568942881070])) ++ (([39,4,1,2532330122215,0,1,7,8493228850988,47,5,1,1316988350550,0,2,39,6076708858325,15,10616536063735,55,5,1,1218541546001,0,2,39,6568942881070,23,10616536063735,63,6,1,3199774336,0,3,55,7292050629990,47,7882731457284,31,12739843276482,71,4,1,5722154460592,0,1,7,-4266068502520] ++ [79,5,1,4506812688927,0,2,71,6076708858325,15,-5332585628150,87,5,1,4408365884378,0,2,71,6568942881070,23,-5332585628150,95,6,1,3193024112713,0,3,87,7292050629990,79,7882731457284,31,-6399102753780,103,5,1,3598847247845,0,2,71,10616536063735,39,-5332585628150,111,6,1,2383505476180,0,3]) ++ ([103,7292050629990,79,12739843276482,47,-6399102753780,119,6,1,2285058671631,0,3,103,7882731457284,87,12739843276482,55,-6399102753780,127,7,1,1069716899966,0,4,119,8507392401655,111,9196520033498,95,14863150489229,63,-7465619879410,223,7,1,2123307212747,0,1,95,7488018299762,255,8,1,0,0,2,223,16986457701976] ++ [127,8557735199728])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255],29,255,-18269479492421,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2213770383351,0,10113509516903,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend [⟨1,2294534785139,0,10194273918691,[(0, -80764401788)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] [⟨2,2454765494761,0,10478072438459,[(0, -240995111410)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend [⟨3,2535529896549,0,12034154220037,[(2, -161528803576),(1, -481990222820)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2292934897971,0,13786598408368,[(1, 3199774336)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4655637334962,0,23446337682366,[(5, -7088107310973),(3, -6360322315239)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1079193013474,0,7763590375361,[(1, 2430683543330)],[9,11,13,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1320188124884,0,8486575709591,[(9, -722985334230),(3, 3646025314995)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1077593126306,0,10140573093373,[(9, 4799661504),(5, 3646025314995)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3440295563297,0,19591382841337,[(13, -9450809747964),(11, -8480429753652),(7, 4861367086660)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,1140976918547,0,7850495286031,[(2, 2627577152428)],[18,19,23,27,31,55,63,87,95,119,127,223,255]⟩] [⟨11,1221741320335,0,8092788491395,[(18, -242293205364),(3, 3941365728642)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,3341848758748,0,19000702014043,[(19, -8480429753652),(7, 5255154304856)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6399548670,0,3231421404735,[(19, 4861367086660),(11, 5255154304856)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2126506987083,0,13831958596800,[(27, -10600537192065),(23, 6076708858325),(15, 6568942881070)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2532330122215,0,14953108831378,[(7, 8493228850988)],[39,47,55,63,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1316988350550,0,8974846777602,[(39, 6076708858325),(15, 10616536063735)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1218541546001,0,8384165950308,[(39, 6568942881070),(23, 10616536063735)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3199774336,0,1092115320318,[(55, 7292050629990),(47, 7882731457284),(31, 12739843276482)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5722154460592,0,35564395122402,[(7, -4266068502520)],[71,79,87,95,103,111,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4506812688927,0,30494098509708,[(71, 6076708858325),(15, -5332585628150)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4408365884378,0,29804970877865,[(71, 6568942881070),(23, -5332585628150)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3193024112713,0,23420885688957,[(87, 7292050629990),(79, 7882731457284),(31, -6399102753780)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3598847247845,0,24947859058667,[(71, 10616536063735),(39, -5332585628150)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,2383505476180,0,17754255233226,[(103, 7292050629990),(79, 12739843276482),(47, -6399102753780)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2285058671631,0,17065127601383,[(103, 7882731457284),(87, 12739843276482),(55, -6399102753780)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1069716899966,0,8557735199728,[(119, 8507392401655),(111, 9196520033498),(95, 14863150489229),(63, -7465619879410)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,2123307212747,0,16986457701976,[(95, 7488018299762)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 16986457701976),(127, 8557735199728)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,223]⟩
def initial : Sparse.Cells := [(28, 172, 203522795274915),(27, 40, -554545654855525),(26, 132, -1051010904312696),(25, 24, -348110020909659),(24, 28, -434971721094129),(23, 6, -122786734819361),(22, 40, -854066386846005),(21, 9, -231829480875077),(20, 11, -295778150700017),(19, 3, -88458239093320),(18, 40, -171443978433327),(17, 9, -97856858663243),(16, 11, -129907285104413),(15, 3, -50180347032796),(14, 20, -350815201895345),(13, 6, -62251865128926),(12, 6, -131082556656067),(11, 3, -45746696723919),(10, 1, -15882897451403),(9, 8, -182889353156472),(8, 2, -30615779494253),(7, 3, -46854732579555),(6, 1, -15919560350879),(5, 3, -75660033585760),(4, 1, -18347044119873),(3, 2, -37504237524436),(2, 1, -18510474603831),(1, 1, -18350243894209),(0, 1, -18269479492421)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,39,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,25,[]⟩]
def batchB009 : List Choice := [⟨19,17,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB009))
end NOTTKernel.R02019

namespace NOTTKernel.R02019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02019
