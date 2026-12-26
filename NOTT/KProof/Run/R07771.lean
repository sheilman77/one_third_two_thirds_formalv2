import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011224618461,[],[[36841086655540000,7,5,6],[2099538496414000000000,5,6,8],[1315891334446000,12,4,6],[145023075179300000000,26,8,20,177],[12471798290000000,1,0],[12471798290000000,1,1],[12471798290000000,1,2],[12471798290000000,1,3],[12471798290000000,1,4],[12471798290000000,1,5],[12471798290000000,1,6],[12471798290000000,1,7],[12471798290000000,1,8]]⟩
def wire : List Int := (([9,1,-22717446773245,19,0,0,0,2911686122046,0,0,1,1,1,2910438942217,0,1,0,1247179829,2,1,1,2910438942217,0,1,0,1247179829,3,2,1,2909191762388,0,2,2,2494359658,1,2494359658,5,2,1,2909191762388,0,1,1,2494359658,7,3,1,2907944582559] ++ [0,2,5,3741539487,3,3741539487,15,4,1,5921921107968,0,1,7,-12055906101636,23,4,1,1590806068284,0,1,7,5268554057100,31,5,1,4604782593693,0,2,23,-15069882627045,15,6585692571375,47,5,1,1320880053762,0,1,15,23005205271030,63,6,1,3741539487,0,2,47,7902831085650]) ++ ([31,27606246325236,79,5,1,6721596935311,0,1,15,-3998379136715,95,6,1,5404458421036,0,2,79,7902831085650,31,-4798054964058,111,6,1,2120555881105,0,2,79,27606246325236,47,-4798054964058,127,7,1,803417366830,0,3,111,9219969599925,95,32207287379442,63,-5597730791401,191,7,1,2494359658,0,1] ++ [63,8730258803,255,8,1,802170187001,0,2,191,-6397406618744,127,9977438632,383,8,1,1247179829,0,1,127,6417361496008,511,9,1,0,0,2,383,11224618461,255,7219531683009]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511],19,511,-22717446773245,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2911686122046,0,18643256157333,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨1,2910438942217,0,18642008977504,[(0, 1247179829)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,2910438942217,0,18642008977504,[(0, 1247179829)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨3,2909191762388,0,18639514617846,[(2, 2494359658),(1, 2494359658)],[3,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2909191762388,0,18639514617846,[(1, 2494359658)],[5,7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2907944582559,0,18635773078359,[(5, 3741539487),(3, 3741539487)],[7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5921921107968,0,31738891679748,[(7, -12055906101636)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1590806068284,0,13367219021259,[(7, 5268554057100)],[23,31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4604782593693,0,28437101648304,[(23, -15069882627045),(15, 6585692571375)],[31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1320880053762,0,8733686408718,[(15, 23005205271030)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3741539487,0,830855323068,[(47, 7902831085650),(31, 27606246325236)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6721596935311,0,43254802039630,[(15, -3998379136715)],[79,95,111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5404458421036,0,38635873493911,[(79, 7902831085650),(31, -4798054964058)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2120555881105,0,15648555714394,[(79, 27606246325236),(47, -4798054964058)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,803417366830,0,6428586114469,[(111, 9219969599925),(95, 32207287379442),(63, -5597730791401)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,2494359658,0,822125064265,[(63, 8730258803)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,802170187001,0,7219531683009,[(191, -6397406618744),(127, 9977438632)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨17,1247179829,0,11224618461,[(127, 6417361496008)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 11224618461),(255, 7219531683009)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(18, 57, 67658028699621),(17, 24, 34214913883131),(16, 33, -205070821565871),(15, 9, -27931858503282),(14, 24, -119801762021061),(13, 6, -83150166288963),(12, 9, -303446991791508),(11, 3, -116292746797866),(10, 9, -28010430832509),(9, 3, -35281993574631),(8, 6, -182074408466244),(7, 3, -52324228911513),(6, 3, -104297609387721),(5, 3, -68129891082813),(4, 1, -22713705233758),(3, 2, -45427410467516),(2, 1, -22716199593416),(1, 1, -22716199593416),(0, 1, -22717446773245)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07771

namespace NOTTKernel.R07771
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07771
