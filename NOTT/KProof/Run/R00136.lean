import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,15],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009010786183,[],[[132904370607000000,4,1,2],[43354781469650000,7,2,3],[23619433323500000000,1,6],[1974822069784000000000,5,3,6],[12872551690000000,1,0],[12872551690000000,1,1],[12872551690000000,1,2],[12872551690000000,1,3],[12872551690000000,1,4],[12872551690000000,1,5]]⟩
def wire : List Int := (([7,3,-16919072889219,22,0,0,0,5518826408377,0,0,1,1,1,5614293535010,0,1,0,-95467126633,2,1,1,4091741065337,0,1,0,1427085343040,3,2,1,4187208191970,0,2,2,-190934253266,1,2854170686080,5,2,1,1432234363716,0,1,1,8364118342588,7,3,1,5149020676] ++ [0,2,5,4281256029120,3,12546177513882,8,1,1,5903373160605,0,1,0,-384546752228,9,2,1,5998840287238,0,2,8,-190934253266,1,-769093504456,10,2,1,4476287817565,0,2,8,2854170686080,2,-769093504456,11,3,1,4571754944198,0,3,10,-286401379899,9,4281256029120,3,-1153640256684,13,3]) ++ ([1,1816781115944,0,2,9,12546177513882,5,-1153640256684,15,4,1,389695772904,0,3,13,5708341372160,11,16728236685176,7,-1538187008912,23,4,1,3861765507,0,1,7,5149020676,31,5,1,388408517735,0,2,23,-1922733761140,15,6436275845,39,4,1,3861765507,0,1,7,5149020676,47,5] ++ ([1,388408517735,0,2,39,-1922733761140,15,6436275845,55,5,1,2574510338,0,2,39,6436275845,23,6436275845,63,6,1,387121262566,0,3,55,-2307280513368,47,7723531014,31,7723531014,79,5,1,2574510338,0,1,15,1935606312830,95,6,1,1287255169,0,2,79,7723531014,31,2322727575396] ++ [111,6,1,1287255169,0,2,79,7723531014,47,2322727575396,127,7,1,0,0,3,111,9010786183,95,9010786183,63,2709848837962])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,79,95,111,127],22,127,-16919072889219,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5518826408377,0,12964060866190,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨1,5614293535010,0,13059527992823,[(0, -95467126633)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,4091741065337,0,12769396881731,[(0, 1427085343040)],[2,3,7,10,11,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,4187208191970,0,12960331134997,[(2, -190934253266),(1, 2854170686080)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1432234363716,0,4695409650235,[(1, 8364118342588)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5149020676,0,414153621115,[(5, 4281256029120),(3, 12546177513882)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨6,5903373160605,0,20015925262803,[(0, -384546752228)],[8,9,10,11,13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5998840287238,0,20206859516069,[(8, -190934253266),(1, -769093504456)],[9,11,13,15,31,47,63,79,95,111,127]⟩] [⟨8,4476287817565,0,18394175935304,[(8, 2854170686080),(2, -769093504456)],[10,11,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨9,4571754944198,0,18680577315203,[(10, -286401379899),(9, 4281256029120),(3, -1153640256684)],[11,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1816781115944,0,7660682002187,[(9, 12546177513882),(5, -1153640256684)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,389695772904,0,1952340630027,[(13, 5708341372160),(11, 16728236685176),(7, -1538187008912)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3861765507,0,409004600439,[(7, 5149020676)],[23,31,55,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,388408517735,0,2331738361579,[(23, -1922733761140),(15, 6436275845)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3861765507,0,409004600439,[(7, 5149020676)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,388408517735,0,2331738361579,[(39, -1922733761140),(15, 6436275845)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2574510338,0,402568324594,[(39, 6436275845),(23, 6436275845)],[55,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,387121262566,0,2709848837962,[(55, -2307280513368),(47, 7723531014),(31, 7723531014)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2574510338,0,16734317197,[(15, 1935606312830)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1287255169,0,9010786183,[(79, 7723531014),(31, 2322727575396)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1287255169,0,9010786183,[(79, 7723531014),(47, 2322727575396)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 9010786183),(95, 9010786183),(63, 2709848837962)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(21, 90, 85119576882390),(20, 27, 30605865845883),(19, 27, 30605865845883),(18, 12, 16847583126792),(17, 36, -74133295429890),(16, 6, -18170691712068),(15, 15, -21175313284017),(14, 3, -9104654683569),(13, 15, -21175313284017),(12, 3, -9104654683569),(11, 12, -6379692627168),(10, 3, -19989894317205),(9, 6, -90149579765166),(8, 2, -30710530006002),(7, 2, -35278187415021),(6, 1, -17303619641447),(5, 3, -9120101745597),(4, 1, -8650421673264),(3, 2, -29843291129217),(2, 1, -15491987546179),(1, 1, -17014540015852),(0, 1, -16919072889219)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,20,[]⟩,⟨2,22,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,58,[28]⟩,⟨7,31,[1]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩]
def batchB010 : List Choice := [⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,5,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R00136

namespace NOTTKernel.R00136
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,15],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00136
