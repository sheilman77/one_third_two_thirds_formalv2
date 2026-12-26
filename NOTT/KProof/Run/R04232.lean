import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052694427255,[],[[35783333333330000,7,4,5],[333333333333300000,4,5,6],[17144801165020000000,1,7],[1380440020238000000000,5,6,7],[65868034070000000,1,0],[65868034070000000,1,1],[65868034070000000,1,2],[65868034070000000,1,3],[65868034070000000,1,4],[65868034070000000,1,5],[65868034070000000,1,6]]⟩
def wire : List Int := (([8,2,-13806215681009,29,0,0,0,1760587740348,0,0,1,1,0,1754000936941,0,1,0,6586803407,2,1,1,1754000936941,0,1,0,6586803407,3,2,1,2879475550201,0,2,2,-2250949226520,1,-2250949226520,5,2,1,3370520820439,0,1,1,-3233039766996,7,3,1,4495995433699] ++ ([0,2,5,-3376423839780,3,-4849559650494,9,2,1,1747414133534,0,1,1,13173606814,11,3,1,2872888746794,0,2,9,-3376423839780,3,19760410221,13,3,1,3363934017032,0,2,9,-4849559650494,5,19760410221,15,4,1,4489408630292,0,3,13,-4501898453040,11,-6466079533992,7,26347213628,23,4] ++ [1,21680546960,0,1,7,17897259546956,31,5,1,15093743553,0,2,23,32934017035,15,22371574433695,35,3,1,2875222080128,0,1,3,12760410219,39,4,1,4491741963626,0,2,35,-6466079533992,7,17013880292,43,4,1,2868635276721,0,2,35,26347213628,11,17013880292,47,5,1,4485155160219])) ++ (([0,3,43,-8082599417490,39,32934017035,15,21267350365,55,5,1,17427076887,0,2,39,22371574433695,23,21267350365,63,6,1,10840273480,0,3,55,39520820442,47,26845889320434,31,25520820438,69,3,1,3693720643223,0,1,5,-969599468352,71,4,1,4819195256483,0,2,69,-4501898453040,7,-1292799291136] ++ [77,4,1,3687133839816,0,2,69,26347213628,13,-1292799291136,79,5,1,4812608453076,0,3,77,-5627373066300,71,32934017035,15,-1615999113920,87,5,1,344880369744,0,2,71,22371574433695,23,-1615999113920,95,6,1,338293566337,0,3,87,39520820442,79,26845889320434,31,-1939198936704,103,5,1,4814941786410]) ++ ([0,2,71,21267350365,39,-1615999113920,111,6,1,4808354983003,0,3,103,39520820442,79,25520820438,47,-1939198936704,119,6,1,340626899671,0,3,103,26845889320434,87,25520820438,55,-1939198936704,127,7,1,334040096264,0,4,119,46107623849,111,31320204207173,95,29774290511,63,-2262398759488,255,8,1,0] ++ [0,1,127,2672320770112])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,255],29,255,-13806215681009,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1760587740348,0,11271714321446,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1754000936941,0,11265127518039,[(0, 6586803407)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] [⟨2,1754000936941,0,11265127518039,[(0, 6586803407)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,2879475550201,0,13516076744559,[(2, -2250949226520),(1, -2250949226520)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3370520820439,0,14989212555273,[(1, -3233039766996)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4495995433699,0,18365636395053,[(5, -3376423839780),(3, -4849559650494)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1747414133534,0,12964513890985,[(1, 13173606814)],[9,11,13,15,31,43,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2872888746794,0,16340937730765,[(9, -3376423839780),(3, 19760410221)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3363934017032,0,18305118811717,[(9, -4849559650494),(5, 19760410221)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4489408630292,0,22807017264757,[(13, -4501898453040),(11, -6466079533992),(7, 26347213628)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,21680546960,0,468376848097,[(7, 17897259546956)],[23,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,15093743553,0,435442831062,[(23, 32934017035),(15, 22371574433695)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2875222080128,0,16354937730769,[(3, 12760410219)],[35,39,43,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4491741963626,0,22821017264761,[(35, -6466079533992),(7, 17013880292)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2868635276721,0,19173211913568,[(35, 26347213628),(11, 17013880292)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4485155160219,0,27255811331058,[(43, -8082599417490),(39, 32934017035),(15, 21267350365)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,17427076887,0,449442831066,[(39, 22371574433695),(23, 21267350365)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,10840273480,0,409922010624,[(55, 39520820442),(47, 26845889320434),(31, 25520820438)],[63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3693720643223,0,20611291861720,[(5, -969599468352)],[69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4819195256483,0,25113190314760,[(69, -4501898453040),(7, -1292799291136)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3687133839816,0,23920611314757,[(69, 26347213628),(13, -1292799291136)],[77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4812608453076,0,29547984381057,[(77, -5627373066300),(71, 32934017035),(15, -1615999113920)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,344880369744,0,2741615881065,[(71, 22371574433695),(23, -1615999113920)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,338293566337,0,2702095060623,[(87, 39520820442),(79, 26845889320434),(31, -1939198936704)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4814941786410,0,29564317714395,[(71, 21267350365),(39, -1615999113920)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4808354983003,0,33992524977285,[(103, 39520820442),(79, 25520820438),(47, -1939198936704)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,340626899671,0,2718428393961,[(103, 26845889320434),(87, 25520820438),(55, -1939198936704)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,334040096264,0,2672320770112,[(119, 46107623849),(111, 31320204207173),(95, 29774290511),(63, -2262398759488)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨28,0,0,0,[(127, 2672320770112)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(28, 136, 697689657342099),(27, 136, 334254032606867),(26, 24, 6291821389242),(25, 42, -991653133547722),(24, 9, -203752979409672),(23, 33, 14424033879050),(22, 7, -12471221392730),(21, 15, -349886550627192),(20, 3, -56210442637253),(19, 4, -88591932433008),(18, 1, -18002268112950),(17, 37, 71362353726848),(16, 8, -3762035941696),(15, 18, -403846522340734),(14, 5, -81196413818044),(13, 5, -107166120808524),(12, 2, -32075635387806),(11, 11, -4851991346888),(10, 3, -8517589352742),(9, 8, -175405799514811),(8, 2, -35648923155659),(7, 3, -49224514498370),(6, 1, -13786455270788),(5, 3, -62209367993610),(4, 1, -17032668644598),(3, 2, -32101156208244),(2, 1, -13799628877602),(1, 1, -13799628877602),(0, 1, -13806215681009)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,5,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04232

namespace NOTTKernel.R04232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04232
