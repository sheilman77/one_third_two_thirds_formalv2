import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055559469720,[],[[176590521949300000,4,4,5],[36010098380980000,7,5,6],[18074498527640000000,1,7],[1800504919049000000000,5,6,7],[1032075104311000,13,3,5,6],[69449337150000000,1,0],[69449337150000000,1,1],[69449337150000000,1,2],[69449337150000000,1,3],[69449337150000000,1,4],[69449337150000000,1,5],[69449337150000000,1,6]]⟩
def wire : List Int := (([8,7,-13883497890148,30,0,0,0,1856064388766,0,0,1,1,0,1849119455051,0,1,0,6944933715,2,1,0,1849119455051,0,1,0,6944933715,3,2,1,1842174521336,0,2,2,13889867430,1,13889867430,5,2,1,4666268335625,0,1,1,-5634297761148,7,3,1,4787881301890] ++ ([0,2,5,-364838898795,3,-8837120341662,11,3,1,803154483310,0,1,3,3117060114078,15,4,1,3748861263864,0,2,11,-11782827122216,7,4156080152104,21,3,1,2764860282438,0,1,5,5704224159561,23,4,1,2886473248703,0,2,21,-486451865060,7,7605632212748,31,5,1,1847453210677,0,2] ++ [23,5195100190130,15,9507040265935,39,4,1,2954317958643,0,1,7,7334253372988,47,5,1,1915297920617,0,2,39,5195100190130,15,9167816716235,55,5,1,1052909905456,0,2,39,9507040265935,23,9167816716235,63,6,1,13889867430,0,3,55,6234120228156,47,11408448319122,31,11001380059482,69,3,1,4659323401910])) ++ (([0,1,5,20834801145,71,4,1,4780936368175,0,2,69,-486451865060,7,27779734860,79,5,1,3741916330149,0,2,71,5195100190130,15,34724668575,85,4,1,2757915348723,0,2,69,7605632212748,21,27779734860,87,5,1,2879528314988,0,3,85,-608064831325,71,9507040265935,23,34724668575,95,6] ++ [1,1840508276962,0,3,87,6234120228156,79,11408448319122,31,41669602290,103,5,1,2947373024928,0,2,71,9167816716235,39,34724668575,111,6,1,1908352986902,0,3,103,6234120228156,79,11001380059482,47,41669602290,119,6,1,1045964971741,0,3,103,11408448319122,87,11001380059482,55,41669602290,127,7,1,6944933715]) ++ ([0,4,119,7273140266182,111,13309856372309,95,12834943402729,63,48614536005,213,5,1,2750970415008,0,1,85,34724668575,215,6,1,2872583381273,0,2,213,-729677797590,87,41669602290,223,7,1,1833563343247,0,2,215,7273140266182,95,48614536005,247,7,1,1039020038026,0,2,215,12834943402729,119,48614536005] ++ [255,8,1,0,0,3,247,8312160304208,223,14668506745976,127,55559469720])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,213,215,223,247,255],30,255,-13883497890148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1856064388766,0,11967662124149,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,213,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1849119455051,0,11960717190434,[(0, 6944933715)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,213,215,223,247,255]⟩] [⟨2,1849119455051,0,11960717190434,[(0, 6944933715)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1842174521336,0,11946827323004,[(2, 13889867430),(1, 13889867430)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4666268335625,0,20723883244617,[(1, -5634297761148)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,213,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4787881301890,0,23111743162864,[(5, -364838898795),(3, -8837120341662)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,803154483310,0,8829767208926,[(3, 3117060114078)],[11,15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3748861263864,0,20612594331142,[(11, -11782827122216),(7, 4156080152104)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2764860282438,0,15019659085056,[(5, 5704224159561)],[21,23,31,55,63,85,87,95,119,127,213,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2886473248703,0,15506110950116,[(21, -486451865060),(7, 7605632212748)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1847453210677,0,11105554065207,[(23, 5195100190130),(15, 9507040265935)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2954317958643,0,15845334499816,[(7, 7334253372988)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1915297920617,0,11512622324847,[(39, 5195100190130),(15, 9167816716235)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1052909905456,0,6338294233881,[(39, 9507040265935),(23, 9167816716235)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,13889867430,0,104174005725,[(55, 6234120228156),(47, 11408448319122),(31, 11001380059482)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,4659323401910,0,25327647176807,[(5, 20834801145)],[69,71,79,85,87,95,103,111,119,127,213,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4780936368175,0,27837120061319,[(69, -486451865060),(7, 27779734860)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3741916330149,0,24298951191571,[(71, 5195100190130),(15, 34724668575)],[79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,2757915348723,0,17722014964059,[(69, 7605632212748),(21, 27779734860)],[85,87,95,119,127,213,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2879528314988,0,18330079795384,[(85, -608064831325),(71, 9507040265935),(23, 34724668575)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1840508276962,0,12890502872449,[(87, 6234120228156),(79, 11408448319122),(31, 41669602290)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,2947373024928,0,18737148055024,[(71, 9167816716235),(39, 34724668575)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1908352986902,0,13365415842029,[(103, 6234120228156),(79, 11001380059482),(47, 41669602290)],[111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1045964971741,0,7328699735902,[(103, 11408448319122),(87, 11001380059482),(55, 41669602290)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6944933715,0,55559469720,[(119, 7273140266182),(111, 13309856372309),(95, 12834943402729),(63, 48614536005)],[127,255]⟩] (List.replicate 85 (default : Site))) (HAppend.hAppend [⟨25,2750970415008,0,20417425909347,[(85, 34724668575)],[213,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2872583381273,0,21147103706937,[(213, -729677797590),(87, 41669602290)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1833563343247,0,14668506745976,[(215, 7273140266182),(95, 48614536005)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,1039020038026,0,8312160304208,[(215, 12834943402729),(119, 48614536005)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 8312160304208),(223, 14668506745976),(127, 55559469720)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,213,215,223,247]⟩
def initial : Sparse.Cells := [(29, 176, 956798865850250),(28, 36, -69046980058888),(27, 40, -282247484077556),(26, 12, -157268564530600),(25, 2, -25593781189698),(24, 100, 416559342224166),(23, 24, -66964485225156),(22, 24, -190471047181705),(21, 7, -91665440542699),(20, 28, -213617809749280),(19, 10, -130632123768622),(18, 2, -25663230526848),(17, 9, -162078237166903),(16, 4, -85168385054622),(15, 1, -19490015916436),(14, 24, 33075600915991),(13, 7, -34831546958539),(12, 8, -79711988422853),(11, 3, -43272496358742),(10, 9, -86299712388023),(9, 4, -56751438262542),(8, 1, -13806626558020),(7, 5, -97863876215676),(6, 2, -21491205949850),(5, 3, -65275256477706),(4, 1, -19510850717581),(3, 2, -27725326178006),(2, 1, -13876552956433),(1, 1, -13876552956433),(0, 1, -13883497890148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08451

namespace NOTTKernel.R08451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08451
