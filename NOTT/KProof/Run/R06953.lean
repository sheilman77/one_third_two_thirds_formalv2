import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019899673280,[],[[305860257047600000,4,3,4],[76699244498300000,3,5,6,5],[28856903995260000,7,6,7],[164435729250750000000,25,7,20,173],[24874591600000000,1,0],[24874591600000000,1,1],[24874591600000000,1,2],[24874591600000000,1,3],[24874591600000000,1,4],[24874591600000000,1,5],[24874591600000000,1,6],[24874591600000000,1,7]]⟩
def wire : List Int := (([8,1,-25473341785635,29,0,0,0,3308614258291,0,0,1,1,1,3306126799131,0,1,0,2487459160,2,1,1,3306126799131,0,1,0,2487459160,3,2,1,3526305607102,0,2,2,-440357615942,1,-440357615942,5,2,1,4243543955905,0,1,1,-1874834313548,7,3,1,4535053061260] ++ ([0,2,5,-874527316065,3,-3026242362474,11,3,1,242549310336,0,1,3,9851268890298,15,4,1,1251296764494,0,2,11,-4034989816632,7,13135025187064,21,3,1,7076992800091,0,1,5,-8500346532558,23,4,1,7368501905446,0,2,21,-1166036421420,7,-11333795376744,31,5,1,4084745608680,0,2] ++ [23,16418781483830,15,-14167244220930,39,4,1,3694242859734,0,1,7,3363240806104,47,5,1,410486562968,0,2,39,16418781483830,15,4204051007630,55,5,1,6527691703920,0,2,39,-14167244220930,23,4204051007630,63,6,1,3243935407154,0,3,55,19702537780596,47,-17000693065116,31,5044861209156,95,6,1,1246321846175])) ++ (([0,1,31,17030542575030,127,7,1,405511644649,0,2,95,5885671410682,63,19868966337535,133,3,1,3838032311256,0,1,5,1216534933947,135,4,1,4129541416611,0,2,133,-1166036421420,7,1622046578596,143,5,1,845785119845,0,2,135,16418781483830,15,2027558223245,149,4,1,6671481155442,0,2] ++ [133,-11333795376744,21,1622046578596,151,5,1,6962990260797,0,3,149,-1457545526775,135,-14167244220930,23,2027558223245,159,6,1,3679233964031,0,3,151,19702537780596,143,-17000693065116,31,2433069867894,167,5,1,3288731215085,0,2,135,4204051007630,39,2027558223245,175,6,1,4974918319,0,3,167,19702537780596,143,5044861209156]) ++ ([47,2433069867894,183,6,1,6122180059271,0,3,167,-17000693065116,151,5044861209156,55,2433069867894,191,7,1,2838423762505,0,4,183,22986294077362,175,-19834141909302,159,5885671410682,63,2838581512543,223,7,1,840810201526,0,2,159,19868966337535,95,2838581512543,255,8,1,0,0,3,223,6726481612208,191,22707390100040] ++ [127,3244093157192])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223,255],29,255,-25473341785635,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3308614258291,0,14888777983146,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3306126799131,0,14886290523986,[(0, 2487459160)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223,255]⟩] [⟨2,3306126799131,0,14886290523986,[(0, 2487459160)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,3526305607102,0,15326648139928,[(2, -440357615942),(1, -440357615942)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4243543955905,0,21770866937261,[(1, -1874834313548)],[5,7,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4535053061260,0,22645394253326,[(5, -874527316065),(3, -3026242362474)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,242549310336,0,5475379249630,[(3, 9851268890298)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1251296764494,0,9510369066262,[(11, -4034989816632),(7, 13135025187064)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7076992800091,0,41413052205314,[(5, -8500346532558)],[21,23,31,55,63,95,127,149,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,7368501905446,0,42579088626734,[(21, -1166036421420),(7, -11333795376744)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4084745608680,0,26160307142904,[(23, 16418781483830),(15, -14167244220930)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3694242859734,0,21725099542462,[(7, 3363240806104)],[39,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,410486562968,0,5306318058632,[(39, 16418781483830),(15, 4204051007630)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6527691703920,0,42815597275323,[(39, -14167244220930),(23, 4204051007630)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3243935407154,0,23113059494727,[(55, 19702537780596),(47, -17000693065116),(31, 5044861209156)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1246321846175,0,9129764567874,[(31, 17030542575030)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,405511644649,0,3244093157192,[(95, 5885671410682),(63, 19868966337535)],[127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,3838032311256,0,23170854462304,[(5, 1216534933947)],[133,135,143,149,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4129541416611,0,24336890883724,[(133, -1166036421420),(7, 1622046578596)],[135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,845785119845,0,7918109399894,[(135, 16418781483830),(15, 2027558223245)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6671481155442,0,44840440203564,[(133, -11333795376744),(21, 1622046578596)],[149,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6962990260797,0,46297985730339,[(149, -1457545526775),(135, -14167244220930),(23, 2027558223245)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3679233964031,0,26595447949743,[(151, 19702537780596),(143, -17000693065116),(31, 2433069867894)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3288731215085,0,22575785971334,[(135, 4204051007630),(39, 2027558223245)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4974918319,0,2873248190738,[(167, 19702537780596),(143, 5044861209156),(47, 2433069867894)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6122180059271,0,45693684177402,[(167, -17000693065116),(151, 5044861209156),(55, 2433069867894)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2838423762505,0,22707390100040,[(183, 22986294077362),(175, -19834141909302),(159, 5885671410682),(63, 2838581512543)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,840810201526,0,6726481612208,[(159, 19868966337535),(95, 2838581512543)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 6726481612208),(191, 22707390100040),(127, 3244093157192)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,133,135,143,149,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(28, 170, 333693658321445),(27, 37, -205613943750116),(26, 100, -1968075975696112),(25, 24, -860748491732582),(24, 24, -171044514163464),(23, 7, -161630698404881),(22, 28, -691617525787640),(21, 10, -388793529968776),(20, 2, -71686937676805),(19, 9, -119591172648213),(18, 4, -108524174957578),(17, 1, -26129153706076),(16, 33, -119290326075359),(15, 9, -95874709026343),(14, 24, -553241851845994),(13, 7, -258799513069931),(12, 8, -92608717400098),(11, 3, -76005402147558),(10, 9, -249149592201613),(9, 4, -157108582290103),(8, 1, -35846035172581),(7, 5, -86879914742180),(6, 2, -32119886104238),(5, 3, -86095124565870),(4, 1, -27345688640023),(3, 2, -51822423884834),(2, 1, -25470854326475),(1, 1, -25470854326475),(0, 1, -25473341785635)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[]⟩]
def batchB001 : List Choice := [⟨2,62,[]⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩]
def batchB005 : List Choice := [⟨11,47,[]⟩,⟨15,22,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩]
def batchB016 : List Choice := [⟨133,7,[]⟩,⟨135,6,[]⟩,⟨143,4,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB016)))⟩
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB016)))
end NOTTKernel.R06953

namespace NOTTKernel.R06953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06953
