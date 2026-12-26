import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060795688873,[],[[136731317156600000,4,1,2],[30151909257600000,7,4,5],[280874795133700000,4,5,6],[103221487212000000000,5,3,6],[1135627003380000000,1,7],[2599563224897000000,27,8688],[75994611090000000,1,0],[75994611090000000,1,1],[75994611090000000,1,2],[75994611090000000,1,3],[75994611090000000,1,4],[75994611090000000,1,5],[75994611090000000,1,6]]⟩
def wire : List Int := (([8,6,-21304502936326,31,0,0,0,2865862551885,-15597379349382,0,1,1,0,3061024976879,-15597379349382,1,0,-195162424994,2,1,1,1391409520320,0,1,0,1474453031565,3,2,1,1586571945314,0,2,2,-390324849988,1,2948906063130,5,2,1,5275100843901,-15597379349382,1,1,-4428151734044,7,3,1,3800647812336] ++ ([0,2,5,4423359094695,3,-6642227601066,9,2,1,3051459392204,-15597379349382,1,1,19131169350,11,3,1,1577006360639,0,2,9,4423359094695,3,28696754025,13,3,1,5265535259226,-15597379349382,2,9,-6642227601066,5,28696754025,15,4,1,3791082227661,0,3,13,5897812126260,11,-8856303468088,7,38262338700,23,4] ++ [1,28431720870,0,1,7,15088864365864,31,5,1,18866136195,0,2,23,47827923375,15,18861080457330,37,3,1,5269467506358,-15597379349382,1,5,16900012629,39,4,1,3795014474793,0,2,37,5897812126260,7,22533350172,45,4,1,5259901921683,-15597379349382,2,37,38262338700,13,22533350172,47,5,1,3785448890118])) ++ (([0,3,45,7372265157825,39,47827923375,15,28166687715,55,5,1,22798383327,0,2,39,18861080457330,23,28166687715,63,6,1,13232798652,0,3,55,57393508050,47,22633296548796,31,33800025258,73,3,1,5751352518787,-15597379349382,1,9,-8099679379749,75,4,1,4276899487222,0,2,73,5897812126260,11,-10799572506332] ++ [77,4,1,7965428385809,-15597379349382,2,73,-8856303468088,13,-10799572506332,79,5,1,6490975354244,0,3,77,7372265157825,75,-11070379335110,15,-13499465632915,95,6,1,2718759262778,0,2,79,22633296548796,31,-16199358759498,109,5,1,7959795048266,-15597379349382,2,77,28166687715,45,-13499465632915,111,6,1,6485342016701,0,3]) ++ ([109,8846718189390,79,33800025258,47,-16199358759498,127,7,1,2713125925235,0,3,111,26405512640262,95,39433362801,63,-18899251886081,203,5,1,1563773561987,0,1,75,13565629626175,207,6,1,3777849429009,0,2,203,-13284455202132,79,16278755551410,223,7,1,5633337543,0,2,207,26405512640262,95,18991881476645,239,7] ++ [1,3772216091466,0,2,207,39433362801,111,18991881476645,255,8,1,0,0,3,239,30177728731728,223,45066700344,127,21705007401880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,203,207,223,239,255],31,255,-21304502936326,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2865862551885,-15597379349382,12416182287241,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3061024976879,-15597379349382,14280960168794,[(0, -195162424994)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,203,207,223,239,255]⟩] [⟨2,1391409520320,0,10941729255676,[(0, 1474453031565)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1586571945314,0,11332054105664,[(2, -390324849988),(1, 2948906063130)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5275100843901,-15597379349382,22397640801425,[(1, -4428151734044)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3800647812336,0,17974281706730,[(5, 4423359094695),(3, -6642227601066)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3051459392204,-15597379349382,17265725501428,[(1, 19131169350)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1577006360639,0,12842366406733,[(9, 4423359094695),(3, 28696754025)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5265535259226,-15597379349382,27596482001081,[(9, -6642227601066),(5, 28696754025)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3791082227661,0,21698669874821,[(13, 5897812126260),(11, -8856303468088),(7, 38262338700)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,28431720870,0,2885417340866,[(7, 15088864365864)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,18866136195,0,2837589417491,[(23, 47827923375),(15, 18861080457330)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5269467506358,-15597379349382,27622041607439,[(5, 16900012629)],[37,39,45,47,55,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3795014474793,0,21724229481179,[(37, 5897812126260),(7, 22533350172)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,5259901921683,-15597379349382,32811317222420,[(37, 38262338700),(13, 22533350172)],[45,47,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,3785448890118,0,25439052064595,[(45, 7372265157825),(39, 47827923375),(15, 28166687715)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,22798383327,0,2863149023849,[(39, 18861080457330),(23, 28166687715)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,13232798652,0,2805755515799,[(55, 57393508050),(47, 22633296548796),(31, 33800025258)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,5751352518787,-15597379349382,32629565890909,[(9, -8099679379749)],[73,75,77,79,95,109,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4276899487222,0,26731753764649,[(73, 5897812126260),(11, -10799572506332)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,7965428385809,-15597379349382,49042509883610,[(73, -8856303468088),(13, -10799572506332)],[77,79,95,109,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6490975354244,0,41670244725785,[(77, 7372265157825),(75, -11070379335110),(15, -13499465632915)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,2718759262778,0,19036948176989,[(79, 22633296548796),(31, -16199358759498)],[95,127,223,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7959795048266,-15597379349382,56957238231532,[(77, 28166687715),(45, -13499465632915)],[109,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,6485342016701,0,48110520042142,[(109, 8846718189390),(79, 33800025258),(47, -16199358759498)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2713125925235,0,21705007401880,[(111, 26405512640262),(95, 39433362801),(63, -18899251886081)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨26,1563773561987,0,13166124138474,[(75, 13565629626175)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3777849429009,0,26450579340606,[(203, -13284455202132),(79, 16278755551410)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5633337543,0,45066700344,[(207, 26405512640262),(95, 18991881476645)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3772216091466,0,30177728731728,[(207, 39433362801),(111, 18991881476645)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 30177728731728),(223, 45066700344),(127, 21705007401880)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(30, 195, 1170948660191489),(29, 55, -1062808685286969),(28, 45, 106818746115261),(27, 19, -420627373530970),(26, 4, -57589516101919),(25, 95, -1596840185575923),(24, 36, -1326638278808438),(23, 6, -327905187296804),(22, 26, -468047538911517),(21, 15, -554081369891673),(20, 3, -160849682234992),(19, 4, -111852034606619),(18, 1, -45177592921101),(17, 33, -130102778097553),(16, 7, -46270184427382),(15, 15, -348832925838993),(14, 3, -126641608226212),(13, 4, -93505552161699),(12, 1, -41508296432117),(11, 11, -75272670897306),(10, 3, -28293454158148),(9, 8, -198011344167923),(8, 2, -85216640833139),(7, 3, -55770915642164),(6, 1, -37077913541352),(5, 3, -73560047255740),(4, 1, -41525196444746),(3, 2, -38771134052939),(2, 1, -19830049904761),(1, 1, -37097044710702),(0, 1, -36901882285708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,59,[]⟩]
def batchB002 : List Choice := [⟨5,75,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,30,[]⟩,⟨11,5,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨23,20,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R05478

namespace NOTTKernel.R05478
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05478
