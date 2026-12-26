import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005616884160,[],[[648470843094100000,0,3,4],[47761513881300000,4,5,6],[14121362940490000,7,6,7],[81277006809850000000,25,7,20,173],[7021105200000000,1,0],[7021105200000000,1,1],[7021105200000000,1,2],[7021105200000000,1,3],[7021105200000000,1,4],[7021105200000000,1,5],[7021105200000000,1,6],[7021105200000000,1,7]]⟩
def wire : List Int := ((([8,4,-15307438608796,34,0,0,0,1631157020355,0,0,1,1,1,1630454909835,0,1,0,702110520,2,1,1,1630454909835,0,1,0,702110520,3,2,1,1980739275201,0,2,2,-700568730732,1,-700568730732,5,2,1,1629752799315,0,1,1,1404221040,7,3,1,2014807546787] ++ [0,2,5,-1155164242416,3,-102204814758,9,2,1,1629752799315,0,1,1,1404221040,11,3,1,1980037164681,0,2,9,-1050853096098,3,2106331560,13,3,1,1629050688795,0,2,9,2106331560,5,2106331560,15,4,1,2014105436267,0,3,13,-1540218989888,11,-136273086344,7,2808442080,23,4]) ++ ([1,2048875818373,0,1,7,6348435344597,31,5,1,2048173707853,0,2,23,3510552600,15,-170341357930,39,4,1,1501719915349,0,1,7,2052350525752,47,5,1,1501017804829,0,2,39,3510552600,15,2565438157190,55,5,1,1535788186935,0,2,39,6314367073011,23,2565438157190,63,6,1,1535086076415] ++ [0,3,55,4212663120,47,-204409629516,31,3078525788628,87,5,1,727895694626,0,1,23,6604900618735,95,6,1,727193584106,0,2,87,4212663120,31,7925880742482,119,6,1,214808063188,0,2,87,3078525788628,55,7925880742482,127,7,1,214105952668,0,3,119,4914773640,95,3591613420066,63,9246860866229])) ++ (([131,3,1,1766633322533,0,1,3,642317858004,135,4,1,1800701594119,0,2,131,-136273086344,7,856423810672,139,4,1,1765931212013,0,2,131,2808442080,11,856423810672,143,5,1,1799999483599,0,3,139,-170341357930,135,3510552600,15,1070529763340,151,5,1,1834769865705,0,2,135,6314367073011] ++ [23,1070529763340,159,6,1,1834067755185,0,3,151,4212663120,143,-204409629516,31,1284635716008,167,5,1,1287613962681,0,2,135,2565438157190,39,1070529763340,175,6,1,1286911852161,0,3,167,4212663120,143,3078525788628,47,1284635716008,183,6,1,1321682234267,0,3,167,6280298801425,151,3078525788628,55,1284635716008]) ++ ([191,7,1,1320980123747,0,4,183,4914773640,175,-238477901102,159,3591613420066,63,1498741668676,215,6,1,513789741958,0,2,151,7925880742482,87,1284635716008,223,7,1,513087631438,0,3,215,4914773640,159,9246860866229,95,1498741668676,247,7,1,702110520,0,3,215,3591613420066,183,9246860866229,119,1498741668676] ++ [255,8,1,0,0,4,247,5616884160,223,4104701051504,191,10567840989976,127,1712847621344])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255],34,255,-15307438608796,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1631157020355,0,11523994099194,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨1,1630454909835,0,11523291988674,[(0, 702110520)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,1630454909835,0,12008386390919,[(0, 702110520)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨3,1980739275201,0,12708955121651,[(2, -700568730732),(1, -700568730732)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1629752799315,0,11521887767634,[(1, 1404221040)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2014807546787,0,12811159936409,[(5, -1155164242416),(3, -102204814758)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1629752799315,0,11521887767634,[(1, 1404221040)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1980037164681,0,12923727339618,[(9, -1050853096098),(3, 2106331560)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1629050688795,0,11519781436074,[(9, 2106331560),(5, 2106331560)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2014105436267,0,13060000425962,[(13, -1540218989888),(11, -136273086344),(7, 2808442080)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2048875818373,0,11187784960199,[(7, 6348435344597)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2048173707853,0,13230341783892,[(23, 3510552600),(15, -170341357930)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,1501719915349,0,10758809410657,[(7, 2052350525752)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1501017804829,0,10755298858057,[(39, 3510552600),(15, 2565438157190)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1535788186935,0,9430239295318,[(39, 6314367073011),(23, 2565438157190)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1535086076415,0,10959708487573,[(55, 4212663120),(47, -204409629516),(31, 3078525788628)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,727895694626,0,4582884341464,[(23, 6604900618735)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,727193584106,0,5304461041410,[(87, 4212663120),(31, 7925880742482)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,214808063188,0,1504358552836,[(87, 3078525788628),(55, 7925880742482)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,214105952668,0,1712847621344,[(119, 4914773640),(95, 3591613420066),(63, 9246860866229)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,1766633322533,0,12762740822840,[(3, 642317858004)],[131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1800701594119,0,12899013909184,[(131, -136273086344),(7, 856423810672)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1765931212013,0,12976810930287,[(131, 2808442080),(11, 856423810672)],[139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1799999483599,0,13147152288217,[(139, -170341357930),(135, 3510552600),(15, 1070529763340)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1834769865705,0,11523111046708,[(135, 6314367073011),(23, 1070529763340)],[151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1834067755185,0,13351561917733,[(151, 4212663120),(143, -204409629516),(31, 1284635716008)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1287613962681,0,10333575751994,[(135, 2565438157190),(39, 1070529763340)],[167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1286911852161,0,10329363088874,[(167, 4212663120),(143, 3078525788628),(47, 1284635716008)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1321682234267,0,9252477750389,[(167, 6280298801425),(151, 3078525788628),(55, 1284635716008)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1320980123747,0,10567840989976,[(183, 4914773640),(175, -238477901102),(159, 3591613420066),(63, 1498741668676)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨30,513789741958,0,3597230304226,[(151, 7925880742482),(87, 1284635716008)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,513087631438,0,4104701051504,[(215, 4914773640),(159, 9246860866229),(95, 1498741668676)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,702110520,0,5616884160,[(215, 3591613420066),(183, 9246860866229),(119, 1498741668676)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,0,0,0,[(247, 5616884160),(223, 4104701051504),(191, 10567840989976),(127, 1712847621344)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(33, 279, 151166710389897),(32, 42, 104860495300978),(31, 62, -236729545334385),(30, 11, -14522107637490),(29, 124, -1266291856484230),(28, 22, -138498851948250),(27, 37, -464177839544602),(26, 8, -103596451043822),(25, 37, -500635759699979),(24, 8, -71963552008182),(23, 18, -277037735183190),(22, 5, -76521669594062),(21, 5, -77112766089864),(20, 2, -30729974742008),(19, 51, -103167268866002),(18, 9, 1454093190870),(17, 14, -84741975918893),(16, 3, -9819508717188),(15, 28, -329118311236075),(14, 6, -45517259912718),(13, 11, -153121811693942),(12, 3, -42522465029928),(11, 11, -162119793358367),(10, 3, -29634210573393),(9, 8, -131133383579334),(8, 2, -30606451891352),(7, 3, -48366583168230),(6, 1, -15305332277236),(5, 3, -48679516607184),(4, 1, -15305332277236),(3, 2, -32014610458016),(2, 1, -15306736498276),(1, 1, -15306736498276),(0, 1, -15307438608796)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩]
def batchB007 : List Choice := [⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,1,[]⟩,⟨131,6,[]⟩,⟨135,4,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R01100

namespace NOTTKernel.R01100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01100
