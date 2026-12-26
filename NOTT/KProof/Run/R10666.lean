import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026231167926,[],[[214285714285700000,2,5,6],[28571428571430000000,32,8,200,1849,9245,3],[29145742140000000,1,0],[29145742140000000,1,1],[29145742140000000,1,2],[29145742140000000,1,3],[29145742140000000,1,4],[29145742140000000,1,5],[29145742140000000,1,6],[29145742140000000,1,7],[29145742140000000,1,8]]⟩
def wire : List Int := ([9,7,-50146901666610,16,0,0,0,5740516882212,0,0,1,1,0,5737602307998,0,1,0,2914574214,2,1,0,5737602307998,0,1,0,2914574214,3,2,1,5734687733784,0,2,2,5829148428,1,5829148428,5,2,1,5734687733784,0,1,1,5829148428,7,3,1,5731773159570] ++ ([0,2,5,8743722642,3,8743722642,15,4,1,5728858585356,0,1,7,11658296856,31,5,1,5725944011142,0,1,15,14572871070,47,5,1,1440229725428,0,1,15,21443144299640,63,6,1,1437315151214,0,2,47,17487445284,31,25731773159568,95,6,1,10008743722642,0,1,31,-25696798269000] ++ [127,7,1,5720114862714,0,2,95,30020402019496,63,-29979597980500,223,7,1,10005829148428,0,1,95,20402019498,255,8,1,5717200288500,0,2,223,34309030879424,127,23316593712,479,8,1,4288628859928,0,1,223,45737602308000,511,9,1,0,0,2,479,38597659739352,255,51454802596500]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,479,511],16,511,-50146901666610,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5740516882212,0,42988298696776,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,479,511]⟩] (HAppend.hAppend [⟨1,5737602307998,0,42985384122562,[(0, 2914574214)],[1,3,5,7,15,31,47,63,95,127,223,255,479,511]⟩] [⟨2,5737602307998,0,42985384122562,[(0, 2914574214)],[2,3,7,15,31,47,63,95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5734687733784,0,42979554974134,[(2, 5829148428),(1, 5829148428)],[3,7,15,31,47,63,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5734687733784,0,42979554974134,[(1, 5829148428)],[5,7,15,31,47,63,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5731773159570,0,42970811251492,[(5, 8743722642),(3, 8743722642)],[7,15,31,47,63,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5728858585356,0,42959152954636,[(7, 11658296856)],[15,31,47,63,95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5725944011142,0,47230294369280,[(15, 14572871070)],[31,63,95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,1440229725428,0,21516008654996,[(15, 21443144299640)],[47,63,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1437315151214,0,21498521209712,[(47, 17487445284),(31, 25731773159568)],[63,127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,10008743722642,0,81498521209708,[(31, -25696798269000)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,5720114862714,0,51478119190212,[(95, 30020402019496),(63, -29979597980500)],[127,255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,10005829148428,0,84335262047352,[(95, 20402019498)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5717200288500,0,51454802596500,[(223, 34309030879424),(127, 23316593712)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨14,4288628859928,0,38597659739352,[(223, 45737602308000)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(479, 38597659739352),(255, 51454802596500)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,479]⟩
def initial : Sparse.Cells := [(15, 15, 42620955452478),(14, 3, -90125930984706),(13, 12, -600503723938872),(12, 3, -227338737908706),(11, 9, -476301928011846),(10, 3, -227399943967200),(9, 6, -159085602220134),(8, 3, -86023834874490),(7, 3, -150309549160200),(6, 3, -150353267773410),(5, 3, -150388242663978),(4, 1, -50138157943968),(3, 2, -100276315887936),(2, 1, -50143987092396),(1, 1, -50143987092396),(0, 1, -50146901666610)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨31,2,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10666

namespace NOTTKernel.R10666
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10666
