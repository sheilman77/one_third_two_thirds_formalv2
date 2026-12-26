import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060161807714,[],[[23591824928010000,7,4,5],[2359182492801000000000,5,5,6],[2087493493419000,12,2,5],[553324013781000,12,3,5],[132040875359950000000,25,6,20,157],[85945439590000000,1,0],[85945439590000000,1,1],[85945439590000000,1,2],[85945439590000000,1,3],[85945439590000000,1,4],[85945439590000000,1,5],[85945439590000000,1,6]]⟩
def wire : List Int := (([7,4,-14803933058524,26,0,0,0,2700979314911,0,0,1,1,1,2692384770952,0,1,0,8594543959,2,1,1,2692384770952,0,1,0,8594543959,3,2,1,5629347528380,0,2,2,-5873925514856,1,-5873925514856,5,2,1,596296733574,0,1,1,4192176074756,7,3,1,3533259491002] ++ ([0,2,5,-8810888272284,3,6288264112134,9,2,1,2130466213212,0,1,1,1123837115480,11,3,1,5067428970640,0,2,9,-8810888272284,3,1685755673220,13,3,1,34378175834,0,2,9,6288264112134,5,1685755673220,15,4,1,2971340933262,0,3,13,-11747851029712,11,8384352149512,7,2247674230960,19,3] ++ [1,2675195683035,0,1,3,8862455536035,23,4,1,579107645657,0,2,19,8384352149512,7,11816607381380,27,4,1,2113277125295,0,2,19,2247674230960,11,11816607381380,31,5,1,17189087917,0,3,27,10480440186890,23,2809592788700,15,14770759226725,35,3,1,5902387998820,0,1,3,-819121411320,39,4])) ++ ([1,3806299961442,0,2,35,8384352149512,7,-1092161881760,43,4,1,5340469441080,0,2,35,2247674230960,11,-1092161881760,47,5,1,3244381403702,0,3,43,10480440186890,39,2809592788700,15,-1365202352200,51,4,1,2948236153475,0,2,35,11816607381380,19,-1092161881760,55,5,1,852148116097,0,3,51,10480440186890] ++ ([39,14770759226725,23,-1365202352200,59,5,1,2386317595735,0,3,51,2809592788700,43,14770759226725,27,-1365202352200,63,6,1,290229558357,0,4,59,12576528224268,55,3371511346440,47,17724911072070,31,-1638242822640,103,5,1,3516070403085,0,1,39,1451147791785,111,6,1,2954151845345,0,2,103,3371511346440,47,1741377350142] ++ [119,6,1,561918557740,0,2,103,17724911072070,55,1741377350142,127,7,1,0,0,3,119,3933429904180,111,20679062917415,63,2031606908499])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127],26,127,-14803933058524,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2700979314911,0,9302798574807,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2692384770952,0,9294204030848,[(0, 8594543959)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,2692384770952,0,14575839045250,[(0, 8594543959)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5629347528380,0,20449764560106,[(2, -5873925514856),(1, -5873925514856)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,596296733574,0,5102027956092,[(1, 4192176074756)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3533259491002,0,15019564255939,[(5, -8810888272284),(3, 6288264112134)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2130466213212,0,9704536395006,[(1, 1123837115480)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5067428970640,0,22690411654129,[(9, -8810888272284),(3, 1685755673220)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,34378175834,0,3416272282872,[(9, 6288264112134),(5, 1685755673220)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2971340933262,0,15164123312584,[(13, -11747851029712),(11, 8384352149512),(7, 2247674230960)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2675195683035,0,11587309024071,[(3, 8862455536035)],[19,23,27,31,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,579107645657,0,3202956874559,[(19, 8384352149512),(7, 11816607381380)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2113277125295,0,10873804272749,[(19, 2247674230960),(11, 11816607381380)],[27,31,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,17189087917,0,393364085859,[(27, 10480440186890),(23, 2809592788700),(15, 14770759226725)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5902387998820,0,27700165823209,[(3, -819121411320)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3806299961442,0,20173877481664,[(35, 8384352149512),(7, -1092161881760)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5340469441080,0,29378894359492,[(35, 2247674230960),(11, -1092161881760)],[43,47,59,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3244381403702,0,19756517980569,[(43, 10480440186890),(39, 2809592788700),(15, -1365202352200)],[47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2948236153475,0,15883558441829,[(35, 11816607381380),(19, -1092161881760)],[51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,852148116097,0,5403118254939,[(51, 10480440186890),(39, 14770759226725),(23, -1365202352200)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,2386317595735,0,14608135132767,[(51, 2809592788700),(43, 14770759226725),(27, -1365202352200)],[59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,290229558357,0,2031606908499,[(59, 12576528224268),(55, 3371511346440),(47, 17724911072070),(31, -1638242822640)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,3516070403085,0,21658340976250,[(39, 1451147791785)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2954151845345,0,20679062917415,[(103, 3371511346440),(47, 1741377350142)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,561918557740,0,3933429904180,[(103, 17724911072070),(55, 1741377350142)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 3933429904180),(111, 20679062917415),(63, 2031606908499)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(25, 106, 556228930593682),(24, 19, 9175278833349),(23, 23, -263067609845378),(22, 5, -70404863815480),(21, 64, 129744804181810),(20, 14, -113200508554685),(19, 14, -33423695613509),(18, 4, -45141496869014),(17, 18, -240865095064654),(16, 5, -102207314448613),(15, 5, -77660602774405),(14, 2, -42976770881482),(13, 18, 4401520935006),(12, 5, -44117852764483),(11, 5, -19571141090275),(10, 2, -23613616986772),(9, 8, -116525723901986),(8, 2, -16300644053540),(7, 3, -60449406383771),(6, 1, -13671501399085),(5, 3, -48176050546667),(4, 1, -10603162439809),(3, 2, -41338528058842),(2, 1, -14795338514565),(1, 1, -14795338514565),(0, 1, -14803933058524)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00608

namespace NOTTKernel.R00608
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00608
