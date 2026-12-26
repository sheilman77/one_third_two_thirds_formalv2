import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025814065960,[],[[11822942401600000,3,3,4,3],[49408852879920000,7,4,5],[27884299825740000000,1,7],[2155682063663000000000,5,5,7],[32267582450000000,1,0],[32267582450000000,1,1],[32267582450000000,1,2],[32267582450000000,1,3],[32267582450000000,1,4],[32267582450000000,1,5],[32267582450000000,1,6]]⟩
def wire : List Int := (([8,2,-24522506568931,24,0,0,0,2811017290287,0,0,1,1,0,2818785868476,0,1,0,-7768578189,2,1,1,6191529634036,0,1,0,-3380512343749,3,2,1,6199298212225,0,2,2,-15537156378,1,-6761024687498,5,2,1,2815559110231,0,1,1,6453516490,7,3,1,6196071453980] ++ [0,2,5,-10141537031247,3,9680274735,9,2,1,2686334349782,0,1,1,264903037388,11,3,1,6066846693531,0,2,9,-10141537031247,3,397354556082,13,3,1,2683107591537,0,2,9,9680274735,5,397354556082,15,4,1,6063619935286,0,3,13,-13522049374996,11,12907032980,7,529806074776,23,4]) ++ ([1,142131793429,0,1,7,24215758642204,31,5,1,9680274735,0,2,23,662257593470,15,30269698302755,34,2,1,6817824036457,0,1,2,-1252588804842,35,3,1,6825592614646,0,2,34,-23305734567,3,-1878883207263,39,4,1,6822365856401,0,2,35,12907032980,7,-2505177609684,43,4,1,6693141095952] ++ ([0,2,35,529806074776,11,-2505177609684,47,5,1,6689914337707,0,3,43,16133791225,39,662257593470,15,-3131472012105,55,5,1,768426195850,0,2,39,30269698302755,23,-3131472012105,63,6,1,635974677156,0,3,55,794709112164,47,36323637963306,31,-3757766414526,95,6,1,6453516490,0,1,31,19360549470] ++ [127,7,1,632747918911,0,2,95,-4384060816947,63,22587307715,183,6,1,135678276939,0,1,55,3796487513466,191,7,1,3226758245,0,2,183,927160630858,63,4429235432377,255,8,1,0,0,2,191,25814065960,127,5061983351288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255],24,255,-24522506568931,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2811017290287,0,15432447226539,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255]⟩] [⟨1,2818785868476,0,15440215804728,[(0, -7768578189)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,6191529634036,0,25569442437842,[(0, -3380512343749)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,6199298212225,0,25584979594220,[(2, -15537156378),(1, -6761024687498)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2815559110231,0,15433762288238,[(1, 6453516490)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6196071453980,0,25575299319485,[(5, -10141537031247),(3, 9680274735)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2686334349782,0,17454612286305,[(1, 264903037388)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6066846693531,0,30979888419546,[(9, -10141537031247),(3, 397354556082)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2683107591537,0,17444932011570,[(9, 9680274735),(5, 397354556082)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6063619935286,0,30966981386566,[(13, -13522049374996),(11, 12907032980),(7, 529806074776)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,142131793429,0,1359540677281,[(7, 24215758642204)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,9680274735,0,697283083811,[(23, 662257593470),(15, 30269698302755)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6817824036457,0,35008761811452,[(2, -1252588804842)],[34,35,39,43,47,55,63,127,183,191,255]⟩] [⟨13,6825592614646,0,35032067546019,[(34, -23305734567),(3, -1878883207263)],[35,39,43,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6822365856401,0,35019160513039,[(35, 12907032980),(7, -2505177609684)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6693141095952,0,40794821252868,[(35, 529806074776),(11, -2505177609684)],[43,47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6689914337707,0,40778687461643,[(43, 16133791225),(39, 662257593470),(15, -3131472012105)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,768426195850,0,4749462210284,[(39, 30269698302755),(23, -3131472012105)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,635974677156,0,4455049498337,[(55, 794709112164),(47, 36323637963306),(31, -3757766414526)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,6453516490,0,677922534341,[(31, 19360549470)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,632747918911,0,5061983351288,[(95, -4384060816947),(63, 22587307715)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨21,135678276939,0,952974696818,[(55, 3796487513466)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,3226758245,0,25814065960,[(183, 927160630858),(63, 4429235432377)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 25814065960),(127, 5061983351288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(23, 100, 244904014751869),(22, 49, 123672338588953),(21, 9, -8295618204548),(20, 51, -138194363984812),(19, 11, -37327281127694),(18, 40, -53545906179301),(17, 9, -42464005825742),(16, 20, -665831363897505),(15, 6, -190894706307506),(14, 6, -193479201516486),(13, 3, -92146535770291),(12, 1, -29155607717522),(11, 11, -37540247171864),(10, 3, -21208578089471),(9, 8, -260476028284843),(8, 2, -48382158909545),(7, 3, -92822055932491),(6, 1, -24265372109732),(5, 3, -93855854016083),(4, 1, -24523821630630),(3, 2, -59209855903676),(2, 1, -27903018912680),(1, 1, -24530275147120),(0, 1, -24522506568931)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,13,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩]
def batchB008 : List Choice := [⟨23,61,[1,2,3,4,19,20,21,28,29,30,31,38,39,40,41,49,50,51,59,60]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04194

namespace NOTTKernel.R04194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04194
