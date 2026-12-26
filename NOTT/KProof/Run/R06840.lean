import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006731932992,[],[[639187096351800000,0,4,5],[3550561208100000,0,6,7],[37972499693500000,4,3,4],[2814746857030000,7,4,5],[100248557696900000,4,5,6],[8861547242980000,7,6,7],[51139172024800000000,25,7,20,173],[8414916240000000,1,0],[8414916240000000,1,1],[8414916240000000,1,2],[8414916240000000,1,3],[8414916240000000,1,4],[8414916240000000,1,5],[8414916240000000,1,6],[8414916240000000,1,7]]⟩
def wire : List Int := ((([8,1,-9920218001704,38,0,0,0,1029515373484,0,0,1,1,1,1028673881860,0,1,0,841491624,2,1,1,1248927638585,0,1,0,-219412265101,3,2,1,1275730126738,0,2,2,-53604976306,1,-494112489756,5,2,1,1198417853148,0,1,1,-339487942576,7,3,1,1445474098026] ++ [0,2,5,-741168734634,3,-509231913864,11,3,1,940500608407,0,1,3,1005688554993,15,4,1,1110244579695,0,2,11,-678975885152,7,1340918073324,21,3,1,1198222159848,0,1,5,587079900,23,4,1,1445278404726,0,2,21,-988224979512,7,782773200,31,5,1,1110048886395,0,2]) ++ ([23,1676147591655,15,978466500,37,3,1,403584520255,0,1,5,8776370962197,39,4,1,650640765133,0,2,37,-988224979512,7,9571204295090,47,5,1,315411246802,0,2,39,1676147591655,15,10366037627983,53,4,1,403388826955,0,2,37,782773200,21,3179333331572,55,5,1,650445071833,0,3] ++ [53,-1235281224390,39,978466500,23,3974166664465,63,6,1,315215553502,0,3,55,2011377109986,47,1174159800,31,4768999997358,75,4,1,762755262727,0,1,11,710981382720,79,5,1,932499234015,0,2,75,-848719856440,15,888726728400,95,6,1,932303540715,0,2,79,1174159800,31,1066472074080,111,6])) ++ (([1,137665901122,0,2,79,11160870960876,47,1066472074080,127,7,1,137470207822,0,3,111,1369853100,95,5563833330251,63,1244217419760,130,2,1,1111457430763,0,1,2,310446027725,131,3,1,1138259918916,0,2,130,-80407464459,3,447916235547,135,4,1,1308003890204,0,2,131,-678975885152,7,585386443369] ++ [139,4,1,803030400585,0,2,131,1340918073324,11,585386443369,143,5,1,972774371873,0,3,139,-848719856440,135,1676147591655,15,722856651191,151,5,1,1307808196904,0,2,135,978466500,23,722856651191,159,6,1,972578678573,0,3,151,2011377109986,143,1174159800,31,860326859013,167,5,1,513170557311]) ++ ([0,2,135,10366037627983,39,722856651191,175,6,1,177941038980,0,3,167,2011377109986,143,11160870960876,47,860326859013,183,6,1,512974864011,0,3,167,1174159800,151,4768999997358,55,860326859013,191,7,1,177745345680,0,4,183,2346606628317,175,1369853100,159,5563833330251,63,997797066835,203,5,1,625285054905] ++ ([0,2,139,888726728400,75,687351039110,207,6,1,795029026193,0,3,203,-1018463827728,143,1066472074080,79,824821246932,223,7,1,794833332893,0,3,207,1369853100,159,1244217419760,95,962291454754,239,7,1,195693300,0,3,207,11955704293769,175,1244217419760,111,962291454754,255,8,1,0,0,4] ++ [239,1565546400,223,6358666663144,191,1421962765440,127,1099761662576]))))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255],38,255,-9920218001704,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1029515373484,0,5961348928452,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨1,1028673881860,0,5960507436828,[(0, 841491624)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1248927638585,0,7387065239729,[(0, -219412265101)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨3,1275730126738,0,7440670216035,[(2, -53604976306),(1, -494112489756)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1198417853148,0,6299995379404,[(1, -339487942576)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1445474098026,0,8330305629987,[(5, -741168734634),(3, -509231913864)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,940500608407,0,6434981661042,[(3, 1005688554993)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1110244579695,0,7113957546194,[(11, -678975885152),(7, 1340918073324)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1198222159848,0,6299408299504,[(5, 587079900)],[21,23,31,53,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1445278404726,0,8329522856787,[(21, -988224979512),(7, 782773200)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1110048886395,0,7112979079694,[(23, 1676147591655),(15, 978466500)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,403584520255,0,2718251687377,[(5, 8776370962197)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,650640765133,0,3706476666889,[(37, -988224979512),(7, 9571204295090)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,315411246802,0,2030329075234,[(39, 1676147591655),(15, 10366037627983)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,403388826955,0,3120074967932,[(37, 782773200),(21, 3179333331572)],[53,55,63,127,183,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,650445071833,0,4355356192322,[(53, -1235281224390),(39, 978466500),(23, 3974166664465)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,315215553502,0,2343979082336,[(55, 2011377109986),(47, 1174159800),(31, 4768999997358)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,762755262727,0,5816049296187,[(11, 710981382720)],[75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,932499234015,0,6664769152627,[(75, -848719856440),(15, 888726728400)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,932303540715,0,6663594992827,[(79, 1174159800),(31, 1066472074080)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,137665901122,0,963857001154,[(79, 11160870960876),(47, 1066472074080)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,137470207822,0,1099761662576,[(111, 1369853100),(95, 5563833330251),(63, 1244217419760)],[127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨22,1111457430763,0,7398761007916,[(2, 310446027725)],[130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (HAppend.hAppend [⟨23,1138259918916,0,7479168472375,[(130, -80407464459),(3, 447916235547)],[131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1308003890204,0,8538547857615,[(131, -678975885152),(7, 585386443369)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,803030400585,0,6138250399051,[(131, 1340918073324),(11, 585386443369)],[139,143,159,175,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,972774371873,0,6986970255491,[(139, -848719856440),(135, 1676147591655),(15, 722856651191)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,1307808196904,0,8537569391115,[(135, 978466500),(23, 722856651191)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,972578678573,0,6985796095691,[(151, 2011377109986),(143, 1174159800),(31, 860326859013)],[159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,513170557311,0,3257160076146,[(135, 10366037627983),(39, 722856651191)],[167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,177941038980,0,1245782966160,[(167, 2011377109986),(143, 11160870960876),(47, 860326859013)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,512974864011,0,3768569393757,[(167, 1174159800),(151, 4768999997358),(55, 860326859013)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨32,177745345680,0,1421962765440,[(183, 2346606628317),(175, 1369853100),(159, 5563833330251),(63, 997797066835)],[191,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,625285054905,0,5341572688516,[(139, 888726728400),(75, 687351039110)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨34,795029026193,0,6360036516244,[(203, -1018463827728),(143, 1066472074080),(79, 824821246932)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,794833332893,0,6358666663144,[(207, 1369853100),(159, 1244217419760),(95, 962291454754)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨36,195693300,0,1565546400,[(207, 11955704293769),(175, 1244217419760),(111, 962291454754)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨37,0,0,0,[(239, 1565546400),(223, 6358666663144),(191, 1421962765440),(127, 1099761662576)],[255]⟩])))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(37, 350, 228327969664812),(36, 81, 261153463550693),(35, 81, -632451688021754),(34, 30, -246329226386817),(33, 7, -54377352148944),(32, 128, -112220841751121),(31, 30, -96397027129237),(30, 35, 61529213420972),(29, 10, -3821147528710),(28, 35, -306015683068491),(27, 10, -103498550945575),(26, 16, -144676972977922),(25, 5, -43022303501643),(24, 6, -62526473058706),(23, 3, -29620483475392),(22, 1, -9829184239080),(21, 60, -51328706816950),(20, 16, 28338074735804),(19, 16, -139092147127110),(18, 7, -62982956379659),(17, 2, -17173384367521),(16, 28, -64455973112540),(15, 10, -45382338816662),(14, 2, -8560654758443),(13, 9, 3596685722611),(12, 4, -6382326842666),(11, 1, -1482493490459),(10, 9, -85715658532771),(9, 4, -43869375290633),(8, 1, -10258277372756),(7, 5, -48555765941258),(6, 2, -18595347132961),(5, 3, -32625221257965),(4, 1, -10258864452656),(3, 2, -20606724242947),(2, 1, -10139630266805),(1, 1, -9919376510080),(0, 1, -9920218001704)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩,⟨2,20,[]⟩,⟨3,18,[]⟩]
def batchB003 : List Choice := [⟨5,18,[]⟩,⟨7,12,[]⟩,⟨11,16,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,9,[]⟩,⟨31,6,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB016 : List Choice := [⟨75,7,[6]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,10,[]⟩,⟨131,9,[]⟩,⟨135,6,[]⟩,⟨139,6,[]⟩,⟨143,4,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨203,4,[3]⟩,⟨207,2,[]⟩,⟨223,1,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB016))
end NOTTKernel.R06840

namespace NOTTKernel.R06840
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06840
