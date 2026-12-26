import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,27],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002828404341,[],[[210367847752900000,0,1,2],[298491234758500000,0,2,3],[461029885121700000,0,3,4],[15055516183450000000,25,6,20,157],[4040577630000000,1,0],[4040577630000000,1,1],[4040577630000000,1,2],[4040577630000000,1,3],[4040577630000000,1,4],[4040577630000000,1,5],[4040577630000000,1,6]]⟩
def wire : List Int := (([7,4,-5615395783064,24,0,0,0,303938728010,0,0,1,1,1,303534670247,0,1,0,404057763,2,1,1,303534670247,0,1,0,404057763,3,2,1,303130612484,0,2,2,808115526,1,808115526,5,2,1,303130612484,0,1,1,2104486593055,7,3,1,302726554721] ++ [0,2,5,1212173289,3,1212173289,9,2,1,303130612484,0,1,1,2985720463111,11,3,1,302726554721,0,2,9,1212173289,3,2986124520874,13,3,1,302726554721,0,2,9,2104890650818,5,1212173289,15,4,1,302322496958,0,3,13,1616231052,11,1616231052,7,1616231052,18,2]) ++ ([1,303130612484,0,1,2,4611106966743,19,3,1,302726554721,0,2,18,1212173289,3,4611511024506,23,4,1,302322496958,0,2,19,1616231052,7,4611915082269,27,4,1,302322496958,0,2,19,2986528578637,11,1616231052,31,5,1,301918439195,0,3,27,2020288815,23,2020288815,15,2020288815] ++ ([37,3,1,302726554721,0,1,5,1212173289,39,4,1,302322496958,0,2,37,1616231052,7,1616231052,45,4,1,302322496958,0,2,37,1616231052,13,1616231052,47,5,1,301918439195,0,3,45,2020288815,39,2020288815,15,2020288815,55,5,1,301918439195,0,2,39,4612319140032] ++ [23,2020288815,63,6,1,301514381432,0,3,55,2424346578,47,2424346578,31,2424346578,91,5,1,808115526,0,1,27,1507571907160,95,6,1,404057763,0,2,91,2424346578,31,1809086288592,127,7,1,0,0,2,95,2828404341,63,2110600670024])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95,127],24,127,-5615395783064,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,303938728010,0,1817975559378,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95,127]⟩] [⟨1,303534670247,0,1817571501615,[(0, 404057763)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127]⟩]) (HAppend.hAppend [⟨2,303534670247,0,1817571501615,[(0, 404057763)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,91,95,127]⟩] (HAppend.hAppend [⟨3,303130612484,0,1816763386089,[(2, 808115526),(1, 808115526)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,303130612484,0,1816763386089,[(1, 2104486593055)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,302726554721,0,1815551212800,[(5, 1212173289),(3, 1212173289)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,303130612484,0,1515653062420,[(1, 2985720463111)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,302726554721,0,1514440889131,[(9, 1212173289),(3, 2986124520874)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,302726554721,0,1815551212800,[(9, 2104890650818),(5, 1212173289)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,302322496958,0,1813934981748,[(13, 1616231052),(11, 1616231052),(7, 1616231052)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,303130612484,0,1816763386089,[(2, 4611106966743)],[18,19,23,27,31,55,63,91,95,127]⟩])) (HAppend.hAppend [⟨11,302726554721,0,1815551212800,[(18, 1212173289),(3, 4611511024506)],[19,23,27,31,55,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,302322496958,0,1813934981748,[(19, 1616231052),(7, 4611915082269)],[23,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,302322496958,0,1512824658079,[(19, 2986528578637),(11, 1616231052)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,301918439195,0,1811914692933,[(27, 2020288815),(23, 2020288815),(15, 2020288815)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,302726554721,0,2116661536469,[(5, 1212173289)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,302322496958,0,2115045305417,[(37, 1616231052),(7, 1616231052)],[39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,302322496958,0,2115045305417,[(37, 1616231052),(13, 1616231052)],[45,47,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,301918439195,0,2113025016602,[(45, 2020288815),(39, 2020288815),(15, 2020288815)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,301918439195,0,2113025016602,[(39, 4612319140032),(23, 2020288815)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,301514381432,0,2110600670024,[(55, 2424346578),(47, 2424346578),(31, 2424346578)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) (HAppend.hAppend [⟨21,808115526,0,5252750919,[(27, 1507571907160)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,404057763,0,2828404341,[(91, 2424346578),(31, 1809086288592)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(95, 2828404341),(63, 2110600670024)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,91,95]⟩
def initial : Sparse.Cells := [(23, 71, 17547904977298),(22, 26, 10883771415364),(21, 6, 7117670849517),(20, 45, -88386435102012),(19, 10, -3679325221433),(18, 15, -52386034191128),(17, 3, -7538117836130),(16, 4, -18238063866678),(15, 1, -3509292958957),(14, 20, -32430171285461),(13, 6, -1927760593443),(12, 6, -3902659647773),(11, 3, -3008017755807),(10, 1, -1003884758558),(9, 8, -26640156820545),(8, 2, -4033673570329),(7, 3, -7884177266703),(6, 1, -2629271262190),(5, 3, -14735235831929),(4, 1, -3510505132246),(3, 2, -11228367219550),(2, 1, -5614991725301),(1, 1, -5614991725301),(0, 1, -5615395783064)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,75,[]⟩]
def batchB001 : List Choice := [⟨2,67,[]⟩]
def batchB002 : List Choice := [⟨3,34,[]⟩,⟨5,31,[]⟩,⟨7,13,[]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩]
def batchB007 : List Choice := [⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,10,[]⟩,⟨39,4,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R00484

namespace NOTTKernel.R00484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,27],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00484
