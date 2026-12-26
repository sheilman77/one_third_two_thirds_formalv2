import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002784270901,[],[[389469723316500000,0,2,3],[563309332344500000,0,3,4],[964257252700000,4,5,6],[23128343543100000000,25,6,20,157],[3977529860000000,1,0],[3977529860000000,1,1],[3977529860000000,1,2],[3977529860000000,1,3],[3977529860000000,1,4],[3977529860000000,1,5],[3977529860000000,1,6]]⟩
def wire : List Int := (([7,4,-6821747350590,21,0,0,0,465351141762,0,0,1,1,1,464953388776,0,1,0,397752986,2,1,1,464953388776,0,1,0,397752986,3,2,1,464555635790,0,2,2,795505972,1,795505972,5,2,1,464555635790,0,1,1,795505972,7,3,1,464859862084] ++ [0,2,5,-912678882,3,-912678882,9,2,1,464555635790,0,1,1,3895492739137,11,3,1,464157882804,0,2,9,1193258958,3,3895890492123,13,3,1,464157882804,0,2,9,1193258958,5,1193258958,15,4,1,464462109098,0,3,13,-1216905176,11,-1216905176,7,1591011944,18,2]) ++ ([1,464555635790,0,1,2,5633888829417,19,3,1,464157882804,0,2,18,1193258958,3,5634286582403,23,4,1,464462109098,0,2,19,-1216905176,7,5634684335389,27,4,1,463760129818,0,2,19,3896288245109,11,1591011944,31,5,1,464766335392,0,3,27,-5031027870,23,-1521131470,15,-1521131470] ++ ([39,4,1,454117557292,0,1,7,42969219168,47,5,1,453719804306,0,2,39,1988764930,15,53711523960,55,5,1,453719804306,0,2,39,5635082088375,23,53711523960,63,6,1,454024030600,0,3,55,-1825357764,47,-1825357764,31,64453828752,95,6,1,10742304792,0,1,31,2724144183600] ++ [127,7,1,0,0,2,95,75196133544,63,3178168214200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95,127],21,127,-6821747350590,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,465351141762,0,2798988798414,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95,127]⟩] [⟨1,464953388776,0,2798591045428,[(0, 397752986)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,464953388776,0,2799293024708,[(0, 397752986)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,95,127]⟩] [⟨3,464555635790,0,2798497518736,[(2, 795505972),(1, 795505972)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,464555635790,0,2797795539456,[(1, 795505972)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,464859862084,0,2799410197618,[(5, -912678882),(3, -912678882)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,464555635790,0,2797093560176,[(1, 3895492739137)],[9,11,13,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,464157882804,0,2795900301218,[(9, 1193258958),(3, 3895890492123)],[11,15,27,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,464157882804,0,2796602280498,[(9, 1193258958),(5, 1193258958)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,464462109098,0,2797819185674,[(13, -1216905176),(11, -1216905176),(7, 1591011944)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,464555635790,0,2797795539456,[(2, 5633888829417)],[18,19,23,27,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,464157882804,0,2796602280498,[(18, 1193258958),(3, 5634286582403)],[19,23,27,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,464462109098,0,2797819185674,[(19, -1216905176),(7, 5634684335389)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,463760129818,0,2794309289274,[(19, 3896288245109),(11, 1591011944)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,464766335392,0,2799340317144,[(27, -5031027870),(23, -1521131470),(15, -1521131470)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,454117557292,0,3178331621366,[(7, 42969219168)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,453719804306,0,3176342856436,[(39, 1988764930),(15, 53711523960)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,453719804306,0,3176342856436,[(39, 5635082088375),(23, 53711523960)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,454024030600,0,3178168214200,[(55, -1825357764),(47, -1825357764),(31, 64453828752)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,10742304792,0,75196133544,[(31, 2724144183600)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 75196133544),(63, 3178168214200)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(20, 60, 21657435049539),(19, 20, 7685718528255),(18, 40, -114658934717596),(17, 9, -10230777793743),(16, 11, -58883561199868),(15, 3, -20335492654038),(14, 20, -46797165143745),(13, 6, -639155555055),(12, 6, -7122800548590),(11, 3, -3558802527687),(10, 1, -1187460768187),(9, 8, -38983727032300),(8, 2, -9744024432183),(7, 3, -8773990798527),(6, 1, -2925856858467),(5, 3, -20464400311542),(4, 1, -6820554091632),(3, 2, -13641108183264),(2, 1, -6821349597604),(1, 1, -6821349597604),(0, 1, -6821747350590)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,18,[]⟩,⟨5,39,[23,24]⟩]
def batchB004 : List Choice := [⟨7,12,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R00526

namespace NOTTKernel.R00526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00526
