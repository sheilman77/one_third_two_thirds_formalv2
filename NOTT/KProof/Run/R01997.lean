import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028384966393,[],[[42265720544270000,7,5,6],[24688870609520000000,1,7],[1761233114274000000000,5,6,7],[1546855891147000,13,3,5,6],[35481207990000000,1,0],[35481207990000000,1,1],[35481207990000000,1,2],[35481207990000000,1,3],[35481207990000000,1,4],[35481207990000000,1,5],[35481207990000000,1,6]]⟩
def wire : List Int := (([8,2,-19722986363927,31,0,0,0,2493723906544,0,0,1,1,0,2490175785745,0,1,0,3548120799,2,1,1,2490175785745,0,1,0,3548120799,3,2,1,2486627664946,0,2,2,7096241598,1,7096241598,5,2,1,5298375263348,0,1,1,-5616398955206,7,3,1,5294827142549] ++ ([0,2,5,10644362397,3,-8424598432809,9,2,1,939771773799,0,1,1,3100808023892,11,3,1,936223653000,0,2,9,10644362397,3,4651212035838,13,3,1,3747971251402,0,2,9,-8424598432809,5,4651212035838,15,4,1,3744423130603,0,3,13,14192483196,11,-11232797910412,7,6201616047784,18,2] ++ [1,2486627664946,0,1,2,7096241598,19,3,1,2483079544147,0,2,18,10644362397,3,10644362397,23,4,1,5291279021750,0,2,19,-11232797910412,7,14192483196,27,4,1,932675532201,0,2,19,6201616047784,11,14192483196,31,5,1,3740875009804,0,3,27,-14040997388015,23,7752020059730,15,17740603995])) ++ (([39,4,1,1561048374343,0,1,7,14935115072824,47,5,1,10644362397,0,2,39,7752020059730,15,18668893841030,55,5,1,1557500253544,0,2,39,17740603995,23,18668893841030,63,6,1,7096241598,0,3,55,9302424071676,47,21288724794,31,22402672609236,69,3,1,5998932968428,0,1,5,-2101673115240] ++ [71,4,1,5995384847629,0,2,69,14192483196,7,-2802230820320,77,4,1,4448528956482,0,2,69,6201616047784,13,-2802230820320,79,5,1,4444980835683,0,3,77,17740603995,71,7752020059730,15,-3502788525400,87,5,1,5991836726830,0,2,71,17740603995,23,-3502788525400,95,6,1,4441432714884,0,3]) ++ ([87,9302424071676,79,21288724794,31,-4203346230480,103,5,1,2261606079423,0,2,71,18668893841030,39,-3502788525400,111,6,1,711202067477,0,3,103,9302424071676,79,22402672609236,47,-4203346230480,119,6,1,2258057958624,0,3,103,21288724794,87,22402672609236,55,-4203346230480,127,7,1,707653946678,0,4,119,10852828083622] ++ [111,24836845593,95,26136451377442,63,-4903903935560,247,7,1,1550404011946,0,1,119,4953577626746,255,8,1,0,0,2,247,12403232095568,127,5661231573424])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255],31,255,-19722986363927,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2493723906544,0,11329712800364,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,2490175785745,0,11326164679565,[(0, 3548120799)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] [⟨2,2490175785745,0,12873020570712,[(0, 3548120799)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2486627664946,0,12865924329114,[(2, 7096241598),(1, 7096241598)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5298375263348,0,23476395857609,[(1, -5616398955206)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5294827142549,0,23465751495212,[(5, 10644362397),(3, -8424598432809)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,939771773799,0,8225356655673,[(1, 3100808023892)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,936223653000,0,8214712293276,[(9, 10644362397),(3, 4651212035838)],[11,15,27,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3747971251402,0,19461702686884,[(9, -8424598432809),(5, 4651212035838)],[13,15,31,47,63,77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3744423130603,0,19447510203688,[(13, 14192483196),(11, -11232797910412),(7, 6201616047784)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2486627664946,0,15331263269266,[(2, 7096241598)],[18,19,23,27,31,55,63,87,95,119,127,247,255]⟩] [⟨11,2483079544147,0,15320618906869,[(18, 10644362397),(3, 10644362397)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5291279021750,0,28728645550570,[(19, -11232797910412),(7, 14192483196)],[23,31,55,63,87,95,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,932675532201,0,9119002859085,[(19, 6201616047784),(11, 14192483196)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3740875009804,0,23160000247100,[(27, -14040997388015),(23, 7752020059730),(15, 17740603995)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1561048374343,0,8530636422388,[(7, 14935115072824)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,10644362397,0,778616362658,[(39, 7752020059730),(15, 18668893841030)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1557500253544,0,10059751709540,[(39, 17740603995),(23, 18668893841030)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7096241598,0,757327637864,[(55, 9302424071676),(47, 21288724794),(31, 22402672609236)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5998932968428,0,33671578814919,[(5, -2101673115240)],[69,71,77,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,5995384847629,0,33657386331723,[(69, 14192483196),(7, -2802230820320)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,4448528956482,0,28106481632248,[(69, 6201616047784),(13, -2802230820320)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,4444980835683,0,28088741028253,[(77, 17740603995),(71, 7752020059730),(15, -3502788525400)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5991836726830,0,38916732266282,[(71, 17740603995),(23, -3502788525400)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4441432714884,0,31797682950866,[(87, 9302424071676),(79, 21288724794),(31, -4203346230480)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2261606079423,0,14988492490693,[(71, 18668893841030),(39, -3502788525400)],[103,111,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,711202067477,0,5686068419017,[(103, 9302424071676),(79, 22402672609236),(47, -4203346230480)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2258057958624,0,16514059657046,[(103, 21288724794),(87, 22402672609236),(55, -4203346230480)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,707653946678,0,5661231573424,[(119, 10852828083622),(111, 24836845593),(95, 26136451377442),(63, -4903903935560)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨29,1550404011946,0,12403232095568,[(119, 4953577626746)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 12403232095568),(127, 5661231573424)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(30, 170, 457433299701416),(29, 26, -186738915474857),(28, 144, -493529165881551),(27, 26, -315531933770253),(26, 33, -164524838894858),(25, 7, -90055602694176),(24, 45, -1167800991538020),(23, 10, -312734835636035),(22, 15, -376080633798090),(21, 3, -72568209720971),(20, 4, -117429083995953),(19, 1, -27437510313574),(18, 40, -108648702319651),(17, 9, -99087126531640),(16, 11, -53308851507584),(15, 3, -36793728486143),(14, 20, -488262169082965),(13, 6, -87187913112682),(12, 6, -174359982903662),(11, 3, -59105092917399),(10, 1, -19712342001530),(9, 8, -189122333928871),(8, 2, -45727853814541),(7, 3, -46730245788223),(6, 1, -16618630219236),(5, 3, -81599073704615),(4, 1, -25335837198334),(3, 2, -39424684003060),(2, 1, -19719438243128),(1, 1, -19719438243128),(0, 1, -19722986363927)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨9,22,[]⟩,⟨11,10,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨18,3,[]⟩,⟨19,2,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,13,[]⟩,⟨47,5,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R01997

namespace NOTTKernel.R01997
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01997
