import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,75],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017021611664,[],[[152708273945900000,4,5,6],[3345699503562000,12,4,6],[256360887848950000000,25,7,20,173],[21277014580000000,1,0],[21277014580000000,1,1],[21277014580000000,1,2],[21277014580000000,1,3],[21277014580000000,1,4],[21277014580000000,1,5],[21277014580000000,1,6],[21277014580000000,1,7]]⟩
def wire : List Int := (([8,1,-39290756232301,25,0,0,0,5144239368641,0,0,1,1,1,5142111667183,0,1,0,2127701458,2,1,1,5142111667183,0,1,0,2127701458,3,2,1,5139983965725,0,2,2,4255402916,1,4255402916,5,2,1,5139983965725,0,1,1,4255402916,7,3,1,5249027887700] ++ [0,2,5,-327131765925,3,-327131765925,11,3,1,5249027887700,0,1,3,-327131765925,15,4,1,5358071809675,0,2,11,-436175687900,7,-436175687900,21,3,1,1792156760705,0,1,5,10043481615060,23,4,1,1901200682680,0,2,21,-436175687900,7,13391308820080,31,5,1,2010244604655,0,2]) ++ ([23,-545219609875,15,16739136025100,39,4,1,3608645823351,0,1,7,6561528257396,47,5,1,3717689745326,0,2,39,-545219609875,15,8201910321745,55,5,1,260818618331,0,2,39,16739136025100,23,8201910321745,63,6,1,369862540306,0,3,55,-654263531850,47,20086963230120,31,9842292386094,75,4,1,10008510805831] ++ ([0,1,11,-19037931672524,79,5,1,10117554727806,0,2,75,-545219609875,15,-23797414590655,95,6,1,6769727522786,0,2,79,20086963230120,31,-28556897508786,111,6,1,8477172663457,0,2,79,9842292386094,47,-28556897508786,127,7,1,5129345458437,0,3,111,23434790435140,95,11482674450443,63,-33316380426917,203,5] ++ [1,4879165347394,0,1,75,25646727292185,207,6,1,4988209269369,0,2,203,-654263531850,79,30776072750622,223,7,1,1640382064349,0,2,207,23434790435140,95,35905418209059,239,7,1,3347827205020,0,2,207,11482674450443,111,35905418209059,255,8,1,0,0,3,239,26782617640160,223,13123056514792,127,41034763667496])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255],25,255,-39290756232301,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5144239368641,0,24879719062008,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨1,5142111667183,0,24877591360550,[(0, 2127701458)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,5142111667183,0,28334462487545,[(0, 2127701458)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨3,5139983965725,0,28330207084629,[(2, 4255402916),(1, 4255402916)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5139983965725,0,24873335957634,[(1, 4255402916)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5249027887700,0,28657338850554,[(5, -327131765925),(3, -327131765925)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,5249027887700,0,33863635963873,[(3, -327131765925)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5358071809675,0,34299811651773,[(11, -436175687900),(7, -436175687900)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1792156760705,0,14829854342574,[(5, 10043481615060)],[21,23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1901200682680,0,15266030030474,[(21, -436175687900),(7, 13391308820080)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2010244604655,0,17560675626673,[(23, -545219609875),(15, 16739136025100)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3608645823351,0,23803255733829,[(7, 6561528257396)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3717689745326,0,27805346470699,[(39, -545219609875),(15, 8201910321745)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,260818618331,0,7064119708729,[(39, 16739136025100),(23, 8201910321745)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,369862540306,0,7718383240579,[(55, -654263531850),(47, 20086963230120),(31, 9842292386094)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,10008510805831,0,61550310710267,[(11, -19037931672524)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,10117554727806,0,67333919700554,[(75, -545219609875),(15, -23797414590655)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,6769727522786,0,49028474723851,[(79, 20086963230120),(31, -28556897508786)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,8477172663457,0,62688035849219,[(79, 9842292386094),(47, -28556897508786)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5129345458437,0,41034763667496,[(111, 23434790435140),(95, 11482674450443),(63, -33316380426917)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend [⟨20,4879165347394,0,35903583418082,[(75, 25646727292185)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4988209269369,0,36557846949932,[(203, -654263531850),(79, 30776072750622)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1640382064349,0,13123056514792,[(207, 23434790435140),(95, 35905418209059)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,3347827205020,0,26782617640160,[(207, 11482674450443),(111, 35905418209059)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 26782617640160),(223, 13123056514792),(127, 41034763667496)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(24, 104, 168378231782842),(23, 24, -504759243003588),(22, 25, -285175799138675),(21, 9, -289496224572265),(20, 2, -66005418548382),(19, 55, -2269457964020815),(18, 15, -857188361621195),(17, 16, -781079379827614),(16, 7, -437614788214537),(15, 2, -117298873132752),(14, 24, -366841740060186),(13, 7, -124462535969171),(12, 8, -260014440039028),(11, 3, -99149929909368),(10, 9, -227061256644843),(9, 4, -108337655422083),(8, 1, -29240891512867),(7, 5, -200238402908760),(6, 2, -79223009787704),(5, 3, -118834514681556),(4, 1, -39284373127927),(3, 2, -78568746255854),(2, 1, -39288628530843),(1, 1, -39288628530843),(0, 1, -39290756232301)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[]⟩]
def batchB001 : List Choice := [⟨2,40,[]⟩,⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩,⟨7,30,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,35,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨39,10,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def batchB018 : List Choice := [⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB018)))⟩
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB018)))
end NOTTKernel.R06925

namespace NOTTKernel.R06925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,75],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06925
