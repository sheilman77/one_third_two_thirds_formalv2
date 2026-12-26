import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,21],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003758435671,[],[[586989141667100000,0,1,2],[310888124834500000,0,3,4],[1386789267590000000,1,5],[5260509621400000000,1,7],[3574370550020000,7,6,7],[4698044590000000,1,0],[4698044590000000,1,1],[4698044590000000,1,2],[4698044590000000,1,3],[4698044590000000,1,4],[4698044590000000,1,6]]⟩
def wire : List Int := (([8,6,-8835819502506,30,0,0,0,667548715652,0,0,1,1,0,667078911193,0,1,0,469804459,2,1,1,667078911193,0,1,0,469804459,3,2,1,666609106734,0,2,2,939608918,1,939608918,5,2,1,666609106734,0,1,1,5870831025589,7,3,1,666139302275] ++ ([0,2,5,1409413377,3,1409413377,9,2,1,666609106734,0,1,1,939608918,11,3,1,666139302275,0,2,9,1409413377,3,1409413377,13,3,1,666139302275,0,2,9,5871300830048,5,1409413377,15,4,1,665669497816,0,3,13,1879217836,11,1879217836,7,1879217836,21,3] ++ [1,754980282296,0,1,5,2843767721659,23,4,1,754510477837,0,2,21,1879217836,7,2755396546097,29,4,1,754510477837,0,2,21,1879217836,13,-353484702248,31,5,1,754040673378,0,3,29,2349022295,23,2349022295,15,-441855877810,39,4,1,527460375516,0,1,7,554715707036,47,5])) ++ (([1,526990571057,0,2,39,2349022295,15,693394633795,55,5,1,615831551078,0,2,39,2667025370535,23,693394633795,63,6,1,615361746619,0,3,55,2818826754,47,-530227053372,31,832073560554,93,5,1,307762638356,0,1,29,2233739197405,95,6,1,307292833897,0,2,93,2818826754,31,2680487036886] ++ [127,7,1,168613907138,0,2,95,970752487313,63,3127234876367,149,4,1,586366375158,0,1,21,674455628552,151,5,1,585896570699,0,2,149,2349022295,23,843069535690,157,5,1,585896570699,0,2,149,2349022295,29,843069535690,159,6,1,585426766240,0,3,157,2818826754,151,2818826754]) ++ ([31,1011683442828,183,6,1,447217643940,0,2,151,832073560554,55,1011683442828,191,7,1,446747839481,0,3,183,3288631213,159,970752487313,63,1180297349966,221,6,1,139148731218,0,2,157,2680487036886,93,1011683442828,223,7,1,138678926759,0,3,221,3288631213,159,3127234876367,95,1180297349966,255,8] ++ [1,0,0,3,223,1109431414072,191,3573982715848,127,1348911257104])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,149,151,157,159,183,191,221,223,255],30,255,-8835819502506,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,667548715652,0,4505802636184,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,149,151,157,159,183,191,221,223,255]⟩] (HAppend.hAppend [⟨1,667078911193,0,4505332831725,[(0, 469804459)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,149,151,157,159,183,191,221,223,255]⟩] [⟨2,667078911193,0,4505332831725,[(0, 469804459)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,666609106734,0,4504393222807,[(2, 939608918),(1, 939608918)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,666609106734,0,4006067396647,[(1, 5870831025589)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,149,151,157,159,183,191,221,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,666139302275,0,4502983809430,[(5, 1409413377),(3, 1409413377)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,666609106734,0,4531648554327,[(1, 939608918)],[9,11,13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,666139302275,0,4530239140950,[(9, 1409413377),(3, 1409413377)],[11,15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,666139302275,0,4004657983270,[(9, 5871300830048),(5, 1409413377)],[13,15,29,31,47,63,93,95,127,157,159,191,221,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,665669497816,0,4528359923114,[(13, 1879217836),(11, 1879217836),(7, 1879217836)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,754980282296,0,4360021903354,[(5, 2843767721659)],[21,23,29,31,55,63,93,95,127,149,151,157,159,183,191,221,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,754510477837,0,4972564823219,[(21, 1879217836),(7, 2755396546097)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,754510477837,0,4358142685518,[(21, 1879217836),(13, -353484702248)],[29,31,63,93,95,127,157,159,191,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,754040673378,0,4970215800924,[(29, 2349022295),(23, 2349022295),(15, -441855877810)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,527460375516,0,3948268102394,[(7, 554715707036)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,526990571057,0,3945919080099,[(39, 2349022295),(15, 693394633795)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,615831551078,0,4478964960225,[(39, 2667025370535),(23, 693394633795)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,615361746619,0,4476146133471,[(55, 2818826754),(47, -530227053372),(31, 832073560554)],[63,127,191,255]⟩] (List.replicate 29 (default : Site))) (HAppend.hAppend [⟨18,307762638356,0,2124403488113,[(29, 2233739197405)],[93,95,127,221,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,307292833897,0,2289728764038,[(93, 2818826754),(31, 2680487036886)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,168613907138,0,1348911257104,[(95, 970752487313),(63, 3127234876367)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,586366375158,0,3795556104466,[(21, 674455628552)],[149,151,157,159,183,191,221,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,585896570699,0,4239485117193,[(149, 2349022295),(23, 843069535690)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨23,585896570699,0,3793207082171,[(149, 2349022295),(29, 843069535690)],[157,159,191,221,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,585426766240,0,4236666290439,[(157, 2818826754),(151, 2818826754),(31, 1011683442828)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,447217643940,0,3577271347061,[(151, 832073560554),(55, 1011683442828)],[183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,446747839481,0,3573982715848,[(183, 3288631213),(159, 970752487313),(63, 1180297349966)],[191,255]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨27,139148731218,0,1112720045285,[(157, 2680487036886),(93, 1011683442828)],[221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,138678926759,0,1109431414072,[(221, 3288631213),(159, 3127234876367),(95, 1180297349966)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 1109431414072),(191, 3573982715848),(127, 1348911257104)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,149,151,157,159,183,191,221,223]⟩
def initial : Sparse.Cells := [(29, 169, 111732613044161),(28, 49, -2076455624010),(27, 7, 10039359064119),(26, 69, -184752639802848),(25, 12, -17983410507832),(24, 24, -72811190768354),(23, 4, -3666797348503),(22, 5, -8553460862449),(21, 1, 553704677753),(20, 51, -71199712324325),(19, 18, -35626633670462),(18, 3, -50842063406),(17, 33, -156245374345608),(16, 7, -20672101547949),(15, 11, -66450056765547),(14, 3, -18964963489477),(13, 15, -75791553640608),(12, 3, -6752059655621),(11, 4, -12481792705257),(10, 1, -120750950799),(9, 8, -53039297413315),(8, 2, -5926218518162),(7, 3, -26499002027256),(6, 1, -8834410089129),(5, 3, -20629110610585),(4, 1, -2964518672458),(3, 2, -17668820178258),(2, 1, -8835349698047),(1, 1, -8835349698047),(0, 1, -8835819502506)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[60,72,88]⟩]
def batchB001 : List Choice := [⟨3,34,[]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨9,13,[]⟩,⟨11,16,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]
def batchB012 : List Choice := [⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨157,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R03524

namespace NOTTKernel.R03524
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,21],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03524
