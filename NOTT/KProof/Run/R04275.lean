import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,77],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048177807464,[],[[33379393746240000,7,4,5],[325573246659000000,4,5,6],[194946014245000000000,5,3,6],[30668086782790000000,1,7],[150595692195000000000,5,6,7],[60222259330000000,1,0],[60222259330000000,1,1],[60222259330000000,1,2],[60222259330000000,1,3],[60222259330000000,1,4],[60222259330000000,1,5],[60222259330000000,1,6]]⟩
def wire : List Int := (([8,2,-26553094296833,31,0,0,0,3108964259807,0,0,1,1,0,3297888048119,0,1,0,-188923788312,2,1,1,3102942033874,0,1,0,6022225933,3,2,1,4358527977317,0,2,2,-2511171886886,1,-2121279858396,5,2,1,3291865822186,0,1,1,12044451866,7,3,1,4352505751384] ++ ([0,2,5,-3181919787594,3,18066677799,9,2,1,3289586809459,0,1,1,16602477320,11,3,1,4350226738657,0,2,9,-3181919787594,3,24903715980,13,3,1,3283564583526,0,2,9,18066677799,5,24903715980,15,4,1,4344204512724,0,3,13,-4242559716792,11,24088903732,7,33204954640,23,4] ++ [1,178899319265,0,1,7,16694425728476,31,5,1,170598080605,0,2,23,41506193300,15,20868032160595,35,3,1,4197695335851,0,1,3,482497924398,39,4,1,4191673109918,0,2,35,24088903732,7,643330565864,43,4,1,4189394097191,0,2,35,33204954640,11,643330565864,47,5,1,4183371871258])) ++ (([0,3,43,30111129665,39,41506193300,15,804163207330,55,5,1,18066677799,0,2,39,20868032160595,23,804163207330,63,6,1,9765439139,0,3,55,49807431960,47,25041638592714,31,964995848796,73,3,1,6196034356404,0,1,9,-8719342640835,75,4,1,7256674285602,0,2,73,-4242559716792,11,-11625790187780] ++ [77,4,1,6190012130471,0,2,73,24088903732,13,-11625790187780,79,5,1,7250652059669,0,3,77,-5303199645990,75,30111129665,15,-14532237734725,95,6,1,3077045627550,0,2,79,25041638592714,31,-17438685281670,107,5,1,7095841644136,0,2,75,804163207330,43,-14532237734725,111,6,1,7089819418203,0,3]) ++ ([107,36133355598,79,964995848796,47,-17438685281670,127,7,1,2916212986084,0,3,111,29215245024833,95,1125828490262,63,-20345132828615,205,5,1,3273799144387,0,1,77,14581064930420,207,6,1,4334439073585,0,2,205,-6363839575188,79,17497277916504,223,7,1,160832641466,0,2,207,29215245024833,95,20413490902588,239,7] ++ [1,4173606432119,0,2,207,1125828490262,111,20413490902588,255,8,1,0,0,3,239,33388851456952,223,1286661131728,127,23329703888672])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,205,207,223,239,255],31,255,-26553094296833,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3108964259807,0,17174168303783,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3297888048119,0,17363092092095,[(0, -188923788312)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,205,207,223,239,255]⟩] [⟨2,3102942033874,0,18039862218736,[(0, 6022225933)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4358527977317,0,20551034105622,[(2, -2511171886886),(1, -2121279858396)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3291865822186,0,17351047640229,[(1, 12044451866)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4352505751384,0,20532967427823,[(5, -3181919787594),(3, 18066677799)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3289586809459,0,20593106030455,[(1, 16602477320)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4350226738657,0,24841687973180,[(9, -3181919787594),(3, 24903715980)],[11,15,31,43,47,63,75,79,95,107,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3283564583526,0,20575039352656,[(9, 18066677799),(5, 24903715980)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4344204512724,0,24817599069448,[(13, -4242559716792),(11, 24088903732),(7, 33204954640)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,178899319265,0,3838541699347,[(7, 16694425728476)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,170598080605,0,3949566908853,[(23, 41506193300),(15, 20868032160595)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4197695335851,0,23926499556344,[(3, 482497924398)],[35,39,43,47,55,63,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,4191673109918,0,23902410652612,[(35, 24088903732),(7, 643330565864)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,4189394097191,0,28056320782436,[(35, 33204954640),(11, 643330565864)],[43,47,63,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,4183371871258,0,28026209652771,[(43, 30111129665),(39, 41506193300),(15, 804163207330)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,18066677799,0,3034378492017,[(39, 20868032160595),(23, 804163207330)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,9765439139,0,2984571060057,[(55, 49807431960),(47, 25041638592714),(31, 964995848796)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,6196034356404,0,38743220415525,[(9, -8719342640835)],[73,75,77,79,95,107,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,7256674285602,0,46771901756695,[(73, -4242559716792),(11, -11625790187780)],[75,79,95,107,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,6190012130471,0,38719131511793,[(73, 24088903732),(13, -11625790187780)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7250652059669,0,46741790627030,[(77, -5303199645990),(75, 30111129665),(15, -14532237734725)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,3077045627550,0,21700152034316,[(79, 25041638592714),(31, -17438685281670)],[95,127,223,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7095841644136,0,52581082269103,[(75, 804163207330),(43, -14532237734725)],[107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,7089819418203,0,52544948913505,[(107, 36133355598),(79, 964995848796),(47, -17438685281670)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2916212986084,0,23329703888672,[(111, 29215245024833),(95, 1125828490262),(63, -20345132828615)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨26,3273799144387,0,24138066581373,[(77, 14581064930420)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4334439073585,0,30501906156561,[(205, -6363839575188),(79, 17497277916504)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,160832641466,0,1286661131728,[(207, 29215245024833),(95, 20413490902588)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4173606432119,0,33388851456952,[(207, 1125828490262),(111, 20413490902588)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 33388851456952),(223, 1286661131728),(127, 23329703888672)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(30, 209, 971207095196994),(29, 60, -1424546551386813),(28, 44, 19948089907006),(27, 18, -468751335550239),(26, 3, -68341473776553),(25, 105, -2133757528846911),(24, 42, -1833426746569986),(23, 9, -374527508548328),(22, 26, -567925748457037),(21, 15, -643777511795682),(20, 3, -112084668567813),(19, 4, -162343758393578),(18, 1, -35444758248660),(17, 37, -235946950950931),(16, 8, -73737052870286),(15, 18, -516025529088238),(14, 5, -142739214310445),(13, 5, -142775678514077),(12, 2, -56956546052531),(11, 11, -107947277453695),(10, 3, -37714024781174),(9, 8, -237302028537181),(8, 2, -53412418847325),(7, 3, -87779069864786),(6, 1, -26725415607825),(5, 3, -87797301966602),(4, 1, -26729973633279),(3, 2, -57921541901327),(2, 1, -26547072070900),(1, 1, -26742018085145),(0, 1, -26553094296833)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,33,[]⟩,⟨3,28,[]⟩]
def batchB002 : List Choice := [⟨5,37,[]⟩,⟨7,24,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,7,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨35,8,[]⟩,⟨39,6,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R04275

namespace NOTTKernel.R04275
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,77],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04275
