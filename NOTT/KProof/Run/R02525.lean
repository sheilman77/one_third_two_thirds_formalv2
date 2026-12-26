import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042041765792,[],[[245813692158000000,4,4,5],[36810683815920000,7,5,6],[26431184575400000000,1,7],[1043205144776000000000,5,6,7],[179726315236000,13,3,5,6],[52552207240000000,1,0],[52552207240000000,1,1],[52552207240000000,1,2],[52552207240000000,1,3],[52552207240000000,1,4],[52552207240000000,1,5],[52552207240000000,1,6]]⟩
def wire : List Int := (([8,2,-22509192744281,33,0,0,0,2679905002605,0,0,1,1,0,2674649781881,0,1,0,5255220724,2,1,1,2674649781881,0,1,0,5255220724,3,2,1,2848346929049,0,2,2,-347394294336,1,-347394294336,5,2,1,4627529252178,0,1,1,-3905758940594,7,3,1,4980178767238] ++ ([0,2,5,-1057948545180,3,-6395495514567,9,2,1,2489668245921,0,1,1,369963071920,11,3,1,2663365393089,0,2,9,-521091441504,3,554944607880,13,3,1,4442547716218,0,2,9,-5858638410891,5,554944607880,15,4,1,4795197231278,0,3,13,-1410598060240,11,-8527327352756,7,739926143840,19,3] ++ [1,206002418854,0,1,3,7927033530585,23,4,1,2337834257043,0,2,19,-8527327352756,7,10569378040780,27,4,1,21020882894,0,2,19,739926143840,11,10569378040780,31,5,1,2152852721083,0,3,27,-10659159190945,23,924907679800,15,13211722550975,39,4,1,2837836487603,0,1,7,8569369118540,47,5])) ++ (([1,2652854951643,0,2,39,924907679800,15,10711711398175,55,5,1,195491977408,0,2,39,13211722550975,23,10711711398175,63,6,1,10510441448,0,3,55,1109889215760,47,15854067061170,31,12854053677810,69,3,1,6216932123494,0,1,5,-4768208613948,71,4,1,6569581638554,0,2,69,-1410598060240,7,-6357611485264] ++ [77,4,1,6031950587534,0,2,69,739926143840,13,-6357611485264,79,5,1,6384600102594,0,3,77,-1763247575300,71,924907679800,15,-7947014356580,87,5,1,3927237128359,0,2,71,13211722550975,23,-7947014356580,95,6,1,3742255592399,0,3,87,1109889215760,79,15854067061170,31,-9536417227896,103,5,1,4427239358919]) ++ ([0,2,71,10711711398175,39,-7947014356580,111,6,1,4242257822959,0,3,103,1109889215760,79,12854053677810,47,-9536417227896,119,6,1,1784894848724,0,3,103,15854067061170,87,12854053677810,55,-9536417227896,127,7,1,1599913312764,0,4,119,1294870751720,111,18496411571365,95,14996395957445,63,-11125820099212,205,5,1,4432037274770] ++ [0,1,77,7999566563820,207,6,1,4784686789830,0,2,205,-2115897090360,79,9599479876584,223,7,1,2142342279635,0,2,207,18496411571365,95,11199393189348,239,7,1,2642344510195,0,2,207,14996395957445,111,11199393189348,255,8,1,0,0,3,239,21138756081560,223,17138738237080,127,12799306502112])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255],33,255,-22509192744281,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2679905002605,0,12193201490578,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2674649781881,0,12187946269854,[(0, 5255220724)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] [⟨2,2674649781881,0,12187946269854,[(0, 5255220724)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2848346929049,0,12535340564190,[(2, -347394294336),(1, -347394294336)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4627529252178,0,23006516512435,[(1, -3905758940594)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4980178767238,0,24064465057615,[(5, -1057948545180),(3, -6395495514567)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2489668245921,0,13916667489041,[(1, 369963071920)],[9,11,13,15,27,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2663365393089,0,14437758930545,[(9, -521091441504),(3, 554944607880)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4442547716218,0,26328664571445,[(9, -5858638410891),(5, 554944607880)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4795197231278,0,27739262631685,[(13, -1410598060240),(11, -8527327352756),(7, 739926143840)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,206002418854,0,4608307033605,[(3, 7927033530585)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2337834257043,0,13495087016835,[(19, -8527327352756),(7, 10569378040780)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,21020882894,0,3868380889765,[(19, 739926143840),(11, 10569378040780)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2152852721083,0,14527540080710,[(27, -10659159190945),(23, 924907679800),(15, 13211722550975)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2837836487603,0,15995098169635,[(7, 8569369118540)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2652854951643,0,17527553464070,[(39, 924907679800),(15, 10711711398175)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,195491977408,0,2783375618660,[(39, 13211722550975),(23, 10711711398175)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,10510441448,0,1673486402900,[(55, 1109889215760),(47, 15854067061170),(31, 12854053677810)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,6216932123494,0,38749355422377,[(5, -4768208613948)],[69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6569581638554,0,40159953482617,[(69, -1410598060240),(7, -6357611485264)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6031950587534,0,41518819281905,[(69, 739926143840),(13, -6357611485264)],[77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6384600102594,0,43649769520727,[(77, -1763247575300),(71, 924907679800),(15, -7947014356580)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3927237128359,0,26948230931642,[(71, 13211722550975),(23, -7947014356580)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,3742255592399,0,27795702459557,[(87, 1109889215760),(79, 15854067061170),(31, -9536417227896)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4427239358919,0,29948244315002,[(71, 10711711398175),(39, -7947014356580)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4242257822959,0,31295718073477,[(103, 1109889215760),(79, 12854053677810),(47, -9536417227896)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1784894848724,0,14094177253832,[(103, 15854067061170),(87, 12854053677810),(55, -9536417227896)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1599913312764,0,12799306502112,[(119, 1294870751720),(111, 18496411571365),(95, 14996395957445),(63, -11125820099212)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨28,4432037274770,0,33519252718085,[(77, 7999566563820)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,4784686789830,0,35635149808445,[(205, -2115897090360),(79, 9599479876584)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2142342279635,0,17138738237080,[(207, 18496411571365),(95, 11199393189348)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,2642344510195,0,21138756081560,[(207, 14996395957445),(111, 11199393189348)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 21138756081560),(223, 17138738237080),(127, 12799306502112)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(32, 247, 1000396557033121),(31, 51, -650116197422173),(30, 60, -688911094060097),(29, 18, -468386695259199),(28, 3, -73001866932126),(27, 136, -1507682690156201),(26, 24, -322379532545032),(25, 33, -821244604645468),(24, 7, -178870027064053),(23, 42, -1023834321038084),(22, 9, -225667235679421),(21, 15, -533029335204753),(20, 3, -97000566623586),(19, 4, -137622637268382),(18, 1, -31177905078099),(17, 37, -199875998365788),(16, 8, -68215884506870),(15, 11, -205024682547276),(14, 3, -60253192318631),(13, 18, -341282248911172),(12, 5, -63908450477763),(11, 5, -101156416832039),(10, 2, -29848596574616),(9, 8, -233239904453445),(8, 2, -53847364718799),(7, 3, -67247840313167),(6, 1, -22133974451637),(5, 3, -85961299674251),(4, 1, -26409696464151),(3, 2, -45702663635786),(2, 1, -22503937523557),(1, 1, -22503937523557),(0, 1, -22509192744281)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,61,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨9,16,[]⟩]
def batchB005 : List Choice := [⟨11,11,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,42,[]⟩,⟨23,14,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩]
def batchB012 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB005 batchB012))⟩
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB005 passB012))
end NOTTKernel.R02525

namespace NOTTKernel.R02525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02525
