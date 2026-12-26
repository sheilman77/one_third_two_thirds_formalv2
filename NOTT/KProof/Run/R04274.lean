import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058340484584,[],[[27862114946840000,7,4,5],[281090086399800000,4,5,6],[899293995412000000000,5,3,6],[19188994291590000000,1,7],[1591986777320000000000,5,6,7],[72925605730000000,1,0],[72925605730000000,1,1],[72925605730000000,1,2],[72925605730000000,1,3],[72925605730000000,1,4],[72925605730000000,1,5],[72925605730000000,1,6]]⟩
def wire : List Int := (([8,2,-16213129834223,32,0,0,0,1969947353168,0,0,1,1,0,2861948788007,0,1,0,-892001434839,2,1,1,1962654792595,0,1,0,7292560573,3,2,1,3751802677337,0,2,2,-3578295769484,1,-1779707778660,5,2,1,2854656227434,0,1,1,14585121146,7,3,1,3744510116764] ++ ([0,2,5,-2669561667990,3,21877681719,9,2,1,2852688596830,0,1,1,18520382354,11,3,1,3742542486160,0,2,9,-2669561667990,3,27780573531,13,3,1,2845396036257,0,2,9,21877681719,5,27780573531,15,4,1,3735249925587,0,3,13,-3559415557320,11,29170242292,7,37040764708,23,4] ++ [1,258493194504,0,1,7,13944067689040,31,5,1,249233003327,0,2,23,46300955885,15,17430084611300,35,3,1,3515187164551,0,1,3,709846538358,39,4,1,3507894603978,0,2,35,29170242292,7,946462051144,43,4,1,3505926973374,0,2,35,37040764708,11,946462051144,47,5,1,3498634412801])) ++ (([0,3,43,36462802865,39,46300955885,15,1183077563930,55,5,1,21877681718,0,2,39,17430084611300,23,1183077563930,63,6,1,12617490541,0,3,55,55561147062,47,20916101533560,31,1419693076716,73,3,1,3166983758128,0,1,9,-942885483894,75,4,1,4056837647458,0,2,73,-3559415557320,11,-1257180645192] ++ [77,4,1,3159691197555,0,2,73,29170242292,13,-1257180645192,79,5,1,4049545086885,0,3,77,-4449269446650,75,36462802865,15,-1571475806490,95,6,1,563528164625,0,2,79,20916101533560,31,-1885770967788,107,5,1,3820222134672,0,2,75,1183077563930,43,-1571475806490,111,6,1,3812929574099,0,3]) ++ ([107,43755363438,79,1419693076716,47,-1885770967788,127,7,1,326912651839,0,3,111,24402118455820,95,1656308589502,63,-2200066129086,203,5,1,3729924995619,0,1,75,1634563259195,207,6,1,3722632435046,0,2,203,43755363438,79,1961475911034,223,7,1,236615512786,0,2,207,24402118455820,95,2288388562873,235,6] ++ [1,3493309482833,0,2,203,1419693076716,107,1961475911034,239,7,1,3486016922260,0,3,235,51047924011,207,1656308589502,111,2288388562873,255,8,1,0,0,3,239,27888135378080,223,1892924102288,127,2615301214712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,203,207,223,235,239,255],32,255,-16213129834223,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1969947353168,0,12048815958466,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend [⟨1,2861948788007,0,12942964938814,[(0, -892001434839)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,203,207,223,235,239,255]⟩] [⟨2,1962654792595,0,12041523397893,[(0, 7292560573)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3751802677337,0,15619819167377,[(2, -3578295769484),(1, -1779707778660)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2854656227434,0,12928379817668,[(1, 14585121146)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3744510116764,0,15597941485658,[(5, -2669561667990),(3, 21877681719)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2852688596830,0,15727474898041,[(1, 18520382354)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3742542486160,0,19294183015934,[(9, -2669561667990),(3, 27780573531)],[11,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2845396036257,0,15705597216322,[(9, 21877681719),(5, 27780573531)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3735249925587,0,19265012773642,[(13, -3559415557320),(11, 29170242292),(7, 37040764708)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,258493194504,0,1653873796618,[(7, 13944067689040)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,249233003327,0,1834928162342,[(23, 46300955885),(15, 17430084611300)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3515187164551,0,17930051086280,[(3, 709846538358)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3507894603978,0,17900880843988,[(35, 29170242292),(7, 946462051144)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3505926973374,0,21367799422051,[(35, 37040764708),(11, 946462051144)],[43,47,63,107,111,127,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3498634412801,0,21331336619186,[(43, 36462802865),(39, 46300955885),(15, 1183077563930)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,21877681718,0,470796232688,[(39, 17430084611300),(23, 1183077563930)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,12617490541,0,415235085626,[(55, 55561147062),(47, 20916101533560),(31, 1419693076716)],[63,127,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3166983758128,0,20677314994363,[(9, -942885483894)],[73,75,77,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,4056837647458,0,25133877001586,[(73, -3559415557320),(11, -1257180645192)],[75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3159691197555,0,20648144752071,[(73, 29170242292),(13, -1257180645192)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4049545086885,0,25097414198721,[(77, -4449269446650),(75, 36462802865),(15, -1571475806490)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,563528164625,0,4181312665161,[(79, 20916101533560),(31, -1885770967788)],[95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨23,3820222134672,0,27061175033970,[(75, 1183077563930),(43, -1571475806490)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3812929574099,0,27017419670532,[(107, 43755363438),(79, 1419693076716),(47, -1885770967788)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,326912651839,0,2615301214712,[(111, 24402118455820),(95, 1656308589502),(63, -2200066129086)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨26,3729924995619,0,26338797921546,[(75, 1634563259195)],[203,207,223,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3722632435046,0,26295042558108,[(203, 43755363438),(79, 1961475911034)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,236615512786,0,1892924102288,[(207, 24402118455820),(95, 2288388562873)],[223,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,3493309482833,0,27939183302091,[(203, 1419693076716),(107, 1961475911034)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,3486016922260,0,27888135378080,[(235, 51047924011),(207, 1656308589502),(111, 2288388562873)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 27888135378080),(223, 1892924102288),(127, 2615301214712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,203,207,223,235,239]⟩
def initial : Sparse.Cells := [(31, 224, 1273042473221336),(30, 74, -1321847853576619),(29, 13, -233420229787544),(28, 45, 89868440703487),(27, 19, -369543216261246),(26, 4, -77191784325210),(25, 105, 81511655968828),(24, 42, -847130213381176),(23, 9, -179560500968504),(22, 26, -63726696330545),(21, 15, -321948592055298),(20, 3, -54642186198068),(19, 4, -83730037361990),(18, 1, -18029496370602),(17, 37, 5818013985239),(16, 8, -18590342647362),(15, 18, -333366437358872),(14, 5, -92705394829784),(13, 5, -92736876919448),(12, 2, -37249279014140),(11, 11, -34776146632979),(10, 3, -16553121476204),(9, 8, -157802604914830),(8, 2, -34127498779374),(7, 3, -58369583498492),(6, 1, -17086610886708),(5, 3, -58385324543324),(4, 1, -17090546147916),(3, 2, -38668972090856),(2, 1, -16205837273650),(1, 1, -17105131269062),(0, 1, -16213129834223)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,7,[]⟩,⟨5,14,[]⟩,⟨7,15,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,50,[1,2,20,21,32]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04274

namespace NOTTKernel.R04274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04274
