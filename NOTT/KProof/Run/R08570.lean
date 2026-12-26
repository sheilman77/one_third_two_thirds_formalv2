import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029941915081,[],[[237671335509400000,4,4,5],[395706547879900000,4,5,6],[18368533224390000000,1,7],[1833110583054000000000,5,6,7],[37427393850000000,1,0],[37427393850000000,1,1],[37427393850000000,1,2],[37427393850000000,1,3],[37427393850000000,1,4],[37427393850000000,1,5],[37427393850000000,1,6]]⟩
def wire : List Int := (([8,7,-14870168101284,23,0,0,0,1863052498131,0,0,1,1,0,1859309758746,0,1,0,3742739385,2,1,0,1859309758746,0,1,0,3742739385,3,2,1,1855567019361,0,2,2,7485478770,1,7485478770,5,2,1,4149776701523,0,1,1,-4580933885554,7,3,1,4146033962138] ++ [0,2,5,11228218155,3,-6871400828331,11,3,1,2312923379084,0,1,3,-1372069079169,15,4,1,4603390321861,0,2,11,-9161867771108,7,-1829425438892,21,3,1,1596295874794,0,1,5,7660442480187,23,4,1,1592553135409,0,2,21,14970957540,7,10213923306916,31,5,1,2049909495132,0,2]) ++ ([23,-2286781798615,15,12767404133645,43,4,1,267729416887,0,1,11,8180775848788,47,5,1,2558196359664,0,2,43,-11452334713885,15,10225969810985,63,6,1,4715532935,0,2,47,15320884960374,31,12271163773182,69,3,1,4148803907973,0,1,5,2918380650,71,4,1,4145061168588,0,2,69,14970957540] ++ ([7,3891174200,79,5,1,4602417528311,0,2,71,-2286781798615,15,4863967750,85,4,1,1595323081244,0,2,69,10213923306916,21,3891174200,87,5,1,1591580341859,0,3,85,18713696925,71,12767404133645,23,4863967750,95,6,1,2048936701582,0,3,87,-2744138158338,79,15320884960374,31,5836761300,111,6] ++ [1,2557223566114,0,2,79,12271163773182,47,5836761300,127,7,1,3742739385,0,3,111,17874365787103,95,14316357735379,63,6809554850,255,8,1,0,0,1,127,29941915080])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255],23,255,-14870168101284,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1863052498131,0,10725236704193,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255]⟩] [⟨1,1859309758746,0,10721493964808,[(0, 3742739385)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,1859309758746,0,10721493964808,[(0, 3742739385)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend [⟨3,1855567019361,0,10714008486038,[(2, 7485478770),(1, 7485478770)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4149776701523,0,17696546882224,[(1, -4580933885554)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4146033962138,0,20235056751413,[(5, 11228218155),(3, -6871400828331)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2312923379084,0,12086077565207,[(3, -1372069079169)],[11,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4603390321861,0,25075319376757,[(11, -9161867771108),(7, -1829425438892)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1596295874794,0,10036104402037,[(5, 7660442480187)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1592553135409,0,10021133444497,[(21, 14970957540),(7, 10213923306916)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2049909495132,0,12307915243112,[(23, -2286781798615),(15, 12767404133645)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,267729416887,0,3905301716419,[(11, 8180775848788)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2558196359664,0,15357636430304,[(43, -11452334713885),(15, 10225969810985)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4715532935,0,36751469930,[(47, 15320884960374),(31, 12271163773182)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,4148803907973,0,21834798495962,[(5, 2918380650)],[69,71,79,85,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4145061168588,0,24369565625766,[(69, 14970957540),(7, 3891174200)],[71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4602417528311,0,29667184610833,[(71, -2286781798615),(15, 4863967750)],[79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1595323081244,0,11620875189046,[(69, 10213923306916),(21, 3891174200)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,1591580341859,0,11602161492121,[(85, 18713696925),(71, 12767404133645),(23, 4863967750)],[87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2048936701582,0,14346299650459,[(87, -2744138158338),(79, 15320884960374),(31, 5836761300)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2557223566114,0,17904307702183,[(79, 12271163773182),(47, 5836761300)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3742739385,0,29941915080,[(111, 17874365787103),(95, 14316357735379),(63, 6809554850)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 29941915080)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127]⟩
def initial : Sparse.Cells := [(22, 60, 178867161575730),(21, 60, 177070646670930),(20, 16, -207173055978130),(19, 28, -304845722155348),(18, 10, -96228640533600),(17, 2, -21013543152953),(16, 9, -210608258430297),(15, 4, -82314608838881),(14, 1, -19444440866803),(13, 16, 2132602742548),(12, 7, -107046128835571),(11, 2, -16100466227020),(10, 9, -108507937103137),(9, 4, -44026988341196),(8, 1, -11786916767266),(7, 5, -119170842235706),(6, 2, -32462017924596),(5, 3, -62896812452218),(4, 1, -19447359247453),(3, 2, -29717879766258),(2, 1, -14866425361899),(1, 1, -14866425361899),(0, 1, -14870168101284)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08570

namespace NOTTKernel.R08570
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08570
