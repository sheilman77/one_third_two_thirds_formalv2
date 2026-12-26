import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004010511372,[],[[469233767581900000,0,2,3],[245605656743500000,0,4,5],[231569875162300000,0,5,6],[1533027706500000,4,5,6],[26028836402900000000,25,6,20,157],[5729301960000000,1,0],[5729301960000000,1,1],[5729301960000000,1,2],[5729301960000000,1,3],[5729301960000000,1,4],[5729301960000000,1,5],[5729301960000000,1,6]]⟩
def wire : List Int := (([7,4,-7260229553854,32,0,0,0,524587239428,0,0,1,1,1,524014309232,0,1,0,572930196,2,1,1,524014309232,0,1,0,572930196,3,2,1,524557423207,0,2,2,-1086227950,1,-1086227950,5,2,1,523441379036,0,1,1,1145860392,7,3,1,523984493011] ++ ([0,2,5,-1629341925,3,1718790588,9,2,1,524557423207,0,1,1,4691251447869,11,3,1,525100537182,0,2,9,-1629341925,3,4690708333894,13,3,1,523984493011,0,2,9,1718790588,5,-1629341925,15,4,1,524527606986,0,3,13,-2172455900,11,2291720784,7,-2172455900,19,3] ++ [1,523984493011,0,1,3,1718790588,23,4,1,523411562815,0,2,19,2291720784,7,2291720784,27,4,1,524527606986,0,2,19,4690165219919,11,2291720784,31,5,1,523954676790,0,3,27,2864650980,23,-2715569875,15,2864650980,35,3,1,507538171776,0,1,3,2507114321728,39,4])) ++ (([1,506965241580,0,2,35,2291720784,7,2524133573159,43,4,1,508081285751,0,2,35,4690165219919,11,2524133573159,47,5,1,507508355555,0,3,43,2864650980,39,-2715569875,15,2541152824590,51,4,1,506965241580,0,2,35,2291720784,19,68077005724,55,5,1,506392311384,0,3,51,2864650980] ++ [39,2864650980,23,85096257155,59,5,1,507508355555,0,3,51,4689622105944,43,2864650980,27,85096257155,63,6,1,506935425359,0,4,59,3437581176,55,-3258683850,47,3437581176,31,102115508586,73,3,1,17621997848,0,1,9,3836505027700,75,4,1,18165111823,0,2,73,-2172455900,11,4343440453059]) ++ ([77,4,1,17049067652,0,2,73,2291720784,13,4343440453059,79,5,1,17592181627,0,3,77,-2715569875,75,2864650980,15,4850375878418,91,5,1,17592181627,0,2,75,2864650980,27,4850375878418,95,6,1,17019251431,0,3,91,3437581176,79,3437581176,31,5357311303777,107,5,1,1145860392] ++ [0,2,75,2541152824590,43,2534677126795,111,6,1,572930196,0,3,107,3437581176,79,2558172076021,47,3041612552154,123,6,1,572930196,0,3,107,3437581176,91,102115508586,59,3041612552154,127,7,1,0,0,4,123,4010511372,111,4010511372,95,119134760017,63,3548547977513])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127],32,127,-7260229553854,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,524587239428,0,3617436443201,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,524014309232,0,3616863513005,[(0, 572930196)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123,127]⟩] [⟨2,524014309232,0,3616863513005,[(0, 572930196)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,524557423207,0,3617949740955,[(2, -1086227950),(1, -1086227950)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,523441379036,0,3631047929677,[(1, 1145860392)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,523984493011,0,3632677271602,[(5, -1629341925),(3, 1718790588)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,524557423207,0,3131381699540,[(1, 4691251447869)],[9,11,13,15,27,31,43,47,59,63,73,75,77,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,525100537182,0,3133011041465,[(9, -1629341925),(3, 4690708333894)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,523984493011,0,3651355681179,[(9, 1718790588),(5, -1629341925)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,524527606986,0,3653528137079,[(13, -2172455900),(11, 2291720784),(7, -2172455900)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,523984493011,0,3616230950367,[(3, 1718790588)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,523411562815,0,3630385550818,[(19, 2291720784),(7, 2291720784)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,524527606986,0,3130719320681,[(19, 4690165219919),(11, 2291720784)],[27,31,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,523954676790,0,3650663486099,[(27, 2864650980),(23, -2715569875),(15, 2864650980)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,507538171776,0,3045199214435,[(3, 2507114321728)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,506965241580,0,3042907493651,[(35, 2291720784),(7, 2524133573159)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,508081285751,0,2542125219343,[(35, 4690165219919),(11, 2524133573159)],[43,47,59,63,107,111,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,507508355555,0,3045623063526,[(43, 2864650980),(39, -2715569875),(15, 2541152824590)],[47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,506965241580,0,3548153944643,[(35, 2291720784),(19, 68077005724)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,506392311384,0,3545289293663,[(51, 2864650980),(39, 2864650980),(23, 85096257155)],[55,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,507508355555,0,3045623063526,[(51, 4689622105944),(43, 2864650980),(27, 85096257155)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,506935425359,0,3548547977513,[(59, 3437581176),(55, -3258683850),(47, 3437581176),(31, 102115508586)],[63,127]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,17621997848,0,106818215038,[(9, 3836505027700)],[73,75,77,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,18165111823,0,108990670938,[(73, -2172455900),(11, 4343440453059)],[75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,17049067652,0,119856771318,[(73, 2291720784),(13, 4343440453059)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,17592181627,0,122572341193,[(77, -2715569875),(75, 2864650980),(15, 4850375878418)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨26,17592181627,0,106126019958,[(75, 2864650980),(27, 4850375878418)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,17019251431,0,119134760017,[(91, 3437581176),(79, 3437581176),(31, 5357311303777)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,1145860392,0,7448092548,[(75, 2541152824590),(43, 2534677126795)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,572930196,0,4010511372,[(107, 3437581176),(79, 2558172076021),(47, 3041612552154)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨30,572930196,0,4010511372,[(107, 3437581176),(91, 102115508586),(59, 3041612552154)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,0,0,0,[(123, 4010511372),(111, 4010511372),(95, 119134760017),(63, 3548547977513)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,73,75,77,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(31, 180, 192475848671857),(30, 32, 72908753052960),(29, 42, 85553634749457),(28, 9, 29159512680794),(27, 42, 32305280672576),(26, 9, 18008537125064),(25, 15, 6203804724193),(24, 3, 130445988421),(23, 4, 6586145202046),(22, 1, 1268099851911),(21, 64, -230699328126210),(20, 14, -17791850290912),(19, 14, -83426543455486),(18, 4, -23884567728784),(17, 18, -42962227965201),(16, 5, -264629453587),(15, 5, -23708461125946),(14, 2, -9507257059760),(13, 18, -88421166592891),(12, 5, -12840946072992),(11, 5, -36284777745351),(10, 2, -14518048122040),(9, 8, -39319105387913),(8, 2, -9826826490392),(7, 3, -7710103553142),(6, 1, -2568405175789),(5, 3, -21778188227231),(4, 1, -7258510763266),(3, 2, -14521485703216),(2, 1, -7259656623658),(1, 1, -7259656623658),(0, 1, -7260229553854)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,70,[]⟩]
def batchB001 : List Choice := [⟨2,53,[]⟩,⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,70,[1,31,32,52,55,62]⟩,⟨7,20,[17]⟩,⟨9,0,[]⟩]
def batchB006 : List Choice := [⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,14,[]⟩,⟨23,10,[7]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,4,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,2,[]⟩,⟨55,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R00599

namespace NOTTKernel.R00599
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00599
