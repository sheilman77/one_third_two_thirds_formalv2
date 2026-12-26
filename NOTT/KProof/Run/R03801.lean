import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052680344272,[],[[48778793260600000,7,4,5],[2508263909140000000,1,6],[25703488372960000000,1,7],[2314115531798000000000,5,5,7],[65850430340000000,1,0],[65850430340000000,1,1],[65850430340000000,1,2],[65850430340000000,1,3],[65850430340000000,1,4],[65850430340000000,1,5]]⟩
def wire : List Int := (([8,2,-24722328112579,25,0,0,0,2860685486413,0,0,1,1,0,2854100443379,0,1,0,6585043034,2,1,1,6380612881670,0,1,0,-3519927395257,3,2,1,6374027838636,0,2,2,13170086068,1,-7039854790514,5,2,1,2847515400345,0,1,1,13170086068,7,3,1,6367442795602] ++ ([0,2,5,-10559782185771,3,19755129102,9,2,1,2847515400345,0,1,1,13170086068,11,3,1,6367442795602,0,2,9,-10559782185771,3,19755129102,13,3,1,2840930357311,0,2,9,19755129102,5,19755129102,15,4,1,6360857752568,0,3,13,-14079709581028,11,26340172136,7,26340172136,23,4] ++ [1,270581520016,0,1,7,24387445102344,31,5,1,263996476982,0,2,23,32925215170,15,30484306377930,34,2,1,6623676101100,0,1,2,-486126438860,35,3,1,6617091058066,0,2,34,19755129102,3,-729189658290,39,4,1,6610506015032,0,2,35,26340172136,7,-972252877720,43,4,1,6610506015032])) ++ ([0,2,35,26340172136,11,-972252877720,47,5,1,6603920971998,0,3,43,32925215170,39,32925215170,15,-1215316097150,55,5,1,513644739446,0,2,39,30484306377930,23,-1215316097150,63,6,1,507059696412,0,3,55,39510258204,47,36581167653516,31,-1458379316580,79,5,1,6110031361654,0,1,15,1254131954570] ++ ([95,6,1,13170086068,0,2,79,36581167653516,31,1504958345484,111,6,1,6353094581084,0,2,79,-1458379316580,47,1504958345484,127,7,1,256233305498,0,3,111,42678028929102,95,-1701442536010,63,1755784736398,191,7,1,250826390914,0,1,63,1793633138486,255,8,1,0,0,2,191,2006611127312] ++ [127,2049866443984])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,191,255],25,255,-24722328112579,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2860685486413,0,15733725514303,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,191,255]⟩] [⟨1,2854100443379,0,15727140471269,[(0, 6585043034)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,6380612881670,0,26306677786142,[(0, -3519927395257)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,6374027838636,0,26293507700074,[(2, 13170086068),(1, -7039854790514)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2847515400345,0,15713970385201,[(1, 13170086068)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6367442795602,0,26273752570972,[(5, -10559782185771),(3, 19755129102)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2847515400345,0,18277734179462,[(1, 13170086068)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6367442795602,0,32364028803524,[(9, -10559782185771),(3, 19755129102)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2840930357311,0,18257979050360,[(9, 19755129102),(5, 19755129102)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6360857752568,0,32337688631388,[(13, -14079709581028),(11, 26340172136),(7, 26340172136)],[15,31,47,63,79,95,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,270581520016,0,1886307468628,[(7, 24387445102344)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,263996476982,0,1853382253458,[(23, 32925215170),(15, 30484306377930)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6623676101100,0,34370156203170,[(2, -486126438860)],[34,35,39,43,47,55,63,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6617091058066,0,34350401074068,[(34, 19755129102),(3, -729189658290)],[35,39,43,47,55,63,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6610506015032,0,34324060901932,[(35, 26340172136),(7, -972252877720)],[39,47,55,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6610506015032,0,40414337134484,[(35, 26340172136),(11, -972252877720)],[43,47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6603920971998,0,40381411919314,[(43, 32925215170),(39, 32925215170),(15, -1215316097150)],[47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,513644739446,0,3839754524002,[(39, 30484306377930),(23, -1215316097150)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,507059696412,0,3800244265798,[(55, 39510258204),(47, 36581167653516),(31, -1458379316580)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6110031361654,0,36929591561490,[(15, 1254131954570)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,13170086068,0,348423907974,[(79, 36581167653516),(31, 1504958345484)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6353094581084,0,44727895373086,[(79, -1458379316580),(47, 1504958345484)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,256233305498,0,2049866443984,[(111, 42678028929102),(95, -1701442536010),(63, 1755784736398)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,250826390914,0,2006611127312,[(63, 1793633138486)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 2006611127312),(127, 2049866443984)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(24, 127, 647211624396865),(23, 40, 57342395505122),(22, 87, 331266403172655),(21, 28, -892820290080272),(20, 19, 5600832000659),(19, 8, -257749014587172),(18, 40, -14402930034318),(17, 9, -30982258635333),(16, 20, -653503407870140),(15, 6, -188196955725624),(14, 6, -188196955725624),(13, 3, -90151689416001),(12, 1, -28728381946696),(11, 11, -45854036440621),(10, 3, -22045192885839),(9, 8, -267782070223732),(8, 2, -49365635708750),(7, 3, -95207528192871),(6, 1, -24702572983477),(5, 3, -95207528192871),(4, 1, -24702572983477),(3, 2, -59984683281827),(2, 1, -28242255507836),(1, 1, -24715743069545),(0, 1, -24722328112579)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,30,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03801

namespace NOTTKernel.R03801
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03801
