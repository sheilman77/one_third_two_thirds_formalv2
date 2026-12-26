import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010610770805,[],[[31836090071240000,7,6,7],[33429932247580000,7,7,8],[347339776811700000,6,8],[11789745340000000,1,0],[11789745340000000,1,1],[11789745340000000,1,2],[11789745340000000,1,3],[11789745340000000,1,4],[11789745340000000,1,5],[11789745340000000,1,6],[11789745340000000,1,7],[11789745340000000,1,8]]⟩
def wire : List Int := (([9,7,-34424402192760,27,0,0,0,3484008538920,0,0,1,1,0,3482829564386,0,1,0,1178974534,2,1,0,3482829564386,0,1,0,1178974534,3,2,1,3481650589852,0,2,2,2357949068,1,2357949068,5,2,1,4635577548301,0,1,1,-2305495967830,7,3,1,4634398573767] ++ ([0,2,5,3536923602,3,-3458243951745,11,3,1,3480471615318,0,1,3,3536923602,15,4,1,4633219599233,0,2,11,-4610991935660,7,4715898136,21,3,1,4634398573767,0,1,5,3536923602,23,4,1,4633219599233,0,2,21,4715898136,7,4715898136,31,5,1,4632040624699,0,2] ++ [23,5894872670,15,5894872670,47,5,1,4632040624699,0,1,15,5894872670,63,6,1,5422147668886,0,2,47,-4740642265122,31,-4740642265122,127,7,1,1446073668508,0,1,63,27832518002646,191,7,1,4430683510705,0,1,63,6940249107267,255,8,1,454609510327,0,2,191,31808592003024,127,7931713265448])) ++ ([261,3,1,4180968037974,0,1,5,1363828530981,263,4,1,4179789063440,0,2,261,4715898136,7,1818438041308,271,5,1,4178610088906,0,2,263,5894872670,15,2273047551635,277,4,1,4179789063440,0,2,261,4715898136,21,1818438041308,279,5,1,4178610088906,0,3,277,5894872670,263,5894872670] ++ ([23,2273047551635,287,6,1,4177431114372,0,3,279,7073847204,271,7073847204,31,2727657061962,303,6,1,4177431114372,0,2,271,7073847204,47,2727657061962,319,7,1,4967538158559,0,3,303,-5530749309309,287,-5530749309309,63,3182266572289,383,8,1,991464158181,0,2,319,31808592003024,127,3636876082616,447,8] ++ [1,3976074000378,0,2,319,7931713265448,191,3636876082616,511,9,1,0,0,3,447,35784666003402,383,8923177423629,255,4091485592943])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,261,263,271,277,279,287,303,319,383,447,511],27,511,-34424402192760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3484008538920,0,30517051380129,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,261,263,271,277,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3482829564386,0,30515872405595,[(0, 1178974534)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,261,263,271,277,279,287,303,319,383,447,511]⟩] [⟨2,3482829564386,0,30515872405595,[(0, 1178974534)],[2,3,7,11,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,3481650589852,0,30513514456527,[(2, 2357949068),(1, 2357949068)],[3,7,11,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4635577548301,0,35129222290323,[(1, -2305495967830)],[5,7,15,21,23,31,47,63,127,191,255,261,263,271,277,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4634398573767,0,35125685366721,[(5, 3536923602),(3, -3458243951745)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3480471615318,0,30509977532925,[(3, 3536923602)],[11,15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4633219599233,0,35120969468585,[(11, -4610991935660),(7, 4715898136)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4634398573767,0,35125685366721,[(5, 3536923602)],[21,23,31,63,127,191,255,277,279,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4633219599233,0,35120969468585,[(21, 4715898136),(7, 4715898136)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4632040624699,0,35115074595915,[(23, 5894872670),(15, 5894872670)],[31,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4632040624699,0,35115074595915,[(15, 5894872670)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5422147668886,0,39855716861037,[(47, -4740642265122),(31, -4740642265122)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1446073668508,0,12023198858391,[(63, 27832518002646)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4430683510705,0,35900077595967,[(63, 6940249107267)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,454609510327,0,4091485592943,[(191, 31808592003024),(127, 7931713265448)],[255,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,4180968037974,0,35218704735354,[(5, 1363828530981)],[261,263,271,277,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4179789063440,0,35213988837218,[(261, 4715898136),(7, 1818438041308)],[263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4178610088906,0,35208093964548,[(263, 5894872670),(15, 2273047551635)],[271,287,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨19,4179789063440,0,35213988837218,[(261, 4715898136),(21, 1818438041308)],[277,279,287,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4178610088906,0,35208093964548,[(277, 5894872670),(263, 5894872670),(23, 2273047551635)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4177431114372,0,35201020117344,[(279, 7073847204),(271, 7073847204),(31, 2727657061962)],[287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4177431114372,0,35201020117344,[(271, 7073847204),(47, 2727657061962)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4967538158559,0,40731769426653,[(303, -5530749309309),(287, -5530749309309),(63, 3182266572289)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,991464158181,0,8923177423629,[(319, 31808592003024),(127, 3636876082616)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,3976074000378,0,35784666003402,[(319, 7931713265448),(191, 3636876082616)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 35784666003402),(383, 8923177423629),(255, 4091485592943)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255,261,263,271,277,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(26, 168, 171671262081054),(25, 70, -2276081710762170),(24, 70, -646484736922608),(23, 56, -2271809436272554),(22, 14, -498319806934992),(21, 28, -989221920345564),(20, 10, -352717340246970),(19, 2, -70266918978085),(18, 9, -321525337660704),(17, 4, -142388261337275),(16, 1, -35364890655075),(15, 28, -149872926728742),(14, 14, -499364482511328),(13, 14, -206872717976022),(12, 14, -596527970013066),(11, 5, -190496419208934),(10, 9, -339662559092424),(9, 4, -149189719374170),(8, 1, -36725182262454),(7, 5, -190525893572284),(6, 2, -68834656691112),(5, 3, -112483400704260),(4, 1, -36728719186056),(3, 2, -68841730538316),(2, 1, -34423223218226),(1, 1, -34423223218226),(0, 1, -34424402192760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,4,[2,3]⟩,⟨191,0,[]⟩,⟨255,2,[1]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09664

namespace NOTTKernel.R09664
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09664
