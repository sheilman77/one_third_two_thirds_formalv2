import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,127,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042548347494,[],[[51249826657290000,7,7,8],[487501733427100000,6,8],[47275941660000000,1,0],[47275941660000000,1,1],[47275941660000000,1,2],[47275941660000000,1,3],[47275941660000000,1,4],[47275941660000000,1,5],[47275941660000000,1,6],[47275941660000000,1,7],[47275941660000000,1,8]]⟩
def wire : List Int := (([9,7,-48588007119708,25,0,0,0,4917565681763,0,0,1,1,0,4912838087597,0,1,0,4727594166,2,1,0,4912838087597,0,1,0,4727594166,3,2,1,4908110493431,0,2,2,9455188332,1,9455188332,5,2,1,6635301547086,0,1,1,-3444926918978,7,3,1,6630573952920] ++ [0,2,5,14182782498,3,-5167390378467,11,3,1,4903382899265,0,1,3,14182782498,15,4,1,6625846358754,0,2,11,-6889853837956,7,18910376664,21,3,1,6630573952920,0,1,5,14182782498,23,4,1,6625846358754,0,2,21,18910376664,7,18910376664,31,5,1,6621118764588,0,2]) ++ ([23,23637970830,15,23637970830,47,5,1,6621118764588,0,1,15,23637970830,63,6,1,6616391170422,0,2,47,28365564996,31,28365564996,127,7,1,6611663576256,0,1,63,33093159162,255,8,1,208138874795,0,1,127,51228197611688,261,3,1,6427162672291,0,1,5,624416624385,263,4] ++ ([1,6422435078125,0,2,261,18910376664,7,832555499180,271,5,1,6417707483959,0,2,263,23637970830,15,1040694373975,277,4,1,6422435078125,0,2,261,18910376664,21,832555499180,279,5,1,6417707483959,0,3,277,23637970830,263,23637970830,23,1040694373975,287,6,1,6412979889793,0,3,279,28365564996] ++ [271,28365564996,31,1248833248770,303,6,1,6412979889793,0,2,271,28365564996,47,1248833248770,319,7,1,6408252295627,0,3,303,33093159162,287,33093159162,63,1456972123565,383,8,1,6403524701461,0,2,319,37820753328,127,1665110998360,511,9,1,0,0,2,383,57631722313149,255,1873249873155])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,261,263,271,277,279,287,303,319,383,511],25,511,-48588007119708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4917565681763,0,46325055906871,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,255,261,263,271,277,279,287,303,319,383,511]⟩] [⟨1,4912838087597,0,46320328312705,[(0, 4727594166)],[1,3,5,7,11,15,21,23,31,47,63,127,255,261,263,271,277,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,4912838087597,0,46320328312705,[(0, 4727594166)],[2,3,7,11,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,4908110493431,0,46310873124373,[(2, 9455188332),(1, 9455188332)],[3,7,11,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6635301547086,0,53219637338993,[(1, -3444926918978)],[5,7,15,21,23,31,47,63,127,255,261,263,271,277,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6630573952920,0,53205454556495,[(5, 14182782498),(3, -5167390378467)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4903382899265,0,46296690341875,[(3, 14182782498)],[11,15,31,47,63,127,255,271,287,303,319,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6625846358754,0,53186544179831,[(11, -6889853837956),(7, 18910376664)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6630573952920,0,53205454556495,[(5, 14182782498)],[21,23,31,63,127,255,277,279,287,319,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6625846358754,0,53186544179831,[(21, 18910376664),(7, 18910376664)],[23,31,63,127,255,279,287,319,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6621118764588,0,53162906209001,[(23, 23637970830),(15, 23637970830)],[31,63,127,255,287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6621118764588,0,53162906209001,[(15, 23637970830)],[47,63,127,255,303,319,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6616391170422,0,53134540644005,[(47, 28365564996),(31, 28365564996)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6611663576256,0,53101447484843,[(63, 33093159162)],[127,255,383,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨14,208138874795,0,1873249873155,[(127, 51228197611688)],[255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,6427162672291,0,57773550138129,[(5, 624416624385)],[261,263,271,277,279,287,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,6422435078125,0,57754639761465,[(261, 18910376664),(7, 832555499180)],[263,271,279,287,303,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6417707483959,0,57731001790635,[(263, 23637970830),(15, 1040694373975)],[271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,6422435078125,0,57754639761465,[(261, 18910376664),(21, 832555499180)],[277,279,287,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6417707483959,0,57731001790635,[(277, 23637970830),(263, 23637970830),(23, 1040694373975)],[279,287,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6412979889793,0,57702636225639,[(279, 28365564996),(271, 28365564996),(31, 1248833248770)],[287,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6412979889793,0,57702636225639,[(271, 28365564996),(47, 1248833248770)],[303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6408252295627,0,57669543066477,[(303, 33093159162),(287, 33093159162),(63, 1456972123565)],[319,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,6403524701461,0,57631722313149,[(319, 37820753328),(127, 1665110998360)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 57631722313149),(255, 1873249873155)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,255,261,263,271,277,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(24, 84, 373199458513996),(23, 70, -3653520461177886),(22, 56, -2928029070324944),(21, 14, -737145421600588),(20, 28, -1461286959894452),(19, 10, -518080243573482),(18, 2, -102566347606313),(17, 9, -473424355034832),(16, 4, -208383666039307),(15, 1, -51403789820135),(14, 14, -33726140452718),(13, 14, -750920907016350),(12, 14, -751384211244618),(11, 5, -270220522894570),(10, 9, -481560806259992),(9, 4, -211434835248742),(8, 1, -52014023662022),(7, 5, -270338712748720),(6, 2, -97119283109424),(5, 3, -159496453093376),(4, 1, -52028206444520),(3, 2, -97147648674420),(2, 1, -48583279525542),(1, 1, -48583279525542),(0, 1, -48588007119708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09677

namespace NOTTKernel.R09677
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,127,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09677
