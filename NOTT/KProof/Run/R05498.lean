import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038357540952,[],[[43863764414080000,7,4,5],[61362355859200000,4,6,7],[277814490166000000000,5,5,7],[4722185509834000000,27,8688],[47946926190000000,1,0],[47946926190000000,1,1],[47946926190000000,1,2],[47946926190000000,1,3],[47946926190000000,1,4],[47946926190000000,1,5],[47946926190000000,1,6],[47946926190000000,1,7]]⟩
def wire : List Int := (([8,6,-39551163396064,27,0,0,0,4760543050783,-28333113059004,0,1,1,0,4755748358164,-28333113059004,1,0,4794692619,2,1,1,4755748358164,0,1,0,4794692619,3,2,1,4750953665545,0,2,2,9589385238,1,9589385238,5,2,1,6119002020223,-28333113059004,1,1,-2726507324118,7,3,1,6114207327604] ++ ([0,2,5,14384077857,3,-4089760986177,9,2,1,4750953665545,-28333113059004,1,1,9589385238,11,3,1,4790830767992,0,2,9,-119631307341,3,-119631307341,13,3,1,6114207327604,-28333113059004,2,9,-4089760986177,5,14384077857,15,4,1,6154084430051,0,3,13,-159508409788,11,-5453014648236,7,-159508409788,23,4] ++ [1,632802329066,0,1,7,21925619994152,31,5,1,672679431513,0,2,23,-199385512235,15,27407024992690,37,3,1,9944954788680,-28333113059004,1,5,-11477858305371,39,4,1,9940160096061,0,2,37,19178770476,7,-15303811073828,45,4,1,9940160096061,-28333113059004,2,37,19178770476,13,-15303811073828,47,5,1,10024708993574])) ++ ([0,3,45,-422744487565,39,-422744487565,15,-19353122817615,55,5,1,4458755097523,0,2,39,27407024992690,23,-19129763842285,63,6,1,4543303995036,0,3,55,-507293385078,47,32888429991228,31,-23223747381138,75,4,1,4127740721716,0,1,11,2652360185104,79,5,1,5490994383775,0,2,75,-6816268310295,15,3315450231380] ++ ([95,6,1,9589385237,0,2,79,32888429991228,31,3978540277656,111,6,1,9361618947298,0,2,79,-23223747381138,47,3978540277656,127,7,1,3880213948760,0,3,111,38369834989766,95,-27094371944661,63,4641630323932,175,6,1,6144495044814,0,1,47,23281283692560,191,7,1,663090046276,0,2,175,38369834989766] ++ [63,27161497641320,239,7,1,5481404998538,0,2,175,4641630323932,111,27161497641320,255,8,1,0,0,3,239,43851239988304,191,5304720370208,127,31041711590080])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,175,191,239,255],27,255,-39551163396064,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4760543050783,-28333113059004,25576737496672,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4755748358164,-28333113059004,25571942804053,[(0, 4794692619)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,175,191,239,255]⟩] [⟨2,4755748358164,0,25571942804053,[(0, 4794692619)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,4750953665545,0,25562353418815,[(2, 9589385238),(1, 9589385238)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6119002020223,-28333113059004,29666498482849,[(1, -2726507324118)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6114207327604,0,29652114404992,[(5, 14384077857),(3, -4089760986177)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4750953665545,-28333113059004,29760258960188,[(1, 9589385238)],[9,11,13,15,31,45,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4790830767992,0,29879890267529,[(9, -119631307341),(3, -119631307341)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6114207327604,-28333113059004,35173396505977,[(9, -4089760986177),(5, 14384077857)],[13,15,31,45,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6154084430051,0,35332904915765,[(13, -159508409788),(11, -5453014648236),(7, -159508409788)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,632802329066,0,7726494410840,[(7, 21925619994152)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,672679431513,0,7925879923075,[(23, -199385512235),(15, 27407024992690)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9944954788680,-28333113059004,59385128389616,[(5, -11477858305371)],[37,39,45,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,9940160096061,0,59365949619140,[(37, 19178770476),(7, -15303811073828)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9940160096061,-28333113059004,64931903515191,[(37, 19178770476),(13, -15303811073828)],[45,47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,10024708993574,0,65354648002756,[(45, -422744487565),(39, -422744487565),(15, -19353122817615)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4458755097523,0,31958924626450,[(39, 27407024992690),(23, -19129763842285)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4543303995036,0,32466218011528,[(55, -507293385078),(47, 32888429991228),(31, -23223747381138)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,4127740721716,0,30019501326352,[(11, 2652360185104)],[75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,5490994383775,0,36835769636647,[(75, -6816268310295),(15, 3315450231380)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,9589385237,0,3947339645419,[(79, 32888429991228),(31, 3978540277656)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,9361618947298,0,69411546579846,[(79, -23223747381138),(47, 3978540277656)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,3880213948760,0,31041711590080,[(111, 38369834989766),(95, -27094371944661),(63, 4641630323932)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6144495044814,0,43674555359974,[(47, 23281283692560)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,663090046276,0,5304720370208,[(175, 38369834989766),(63, 27161497641320)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,5481404998538,0,43851239988304,[(175, 4641630323932),(111, 27161497641320)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 43851239988304),(191, 5304720370208),(127, 31041711590080)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(26, 170, 657767158487848),(25, 41, -1344571021076713),(24, 48, -199209955836484),(23, 15, -559466132554951),(22, 81, -2365357920685883),(21, 26, -1560928282055062),(20, 22, -247522195980368),(19, 11, -456459777084033),(18, 3, -111012151321332),(17, 33, -1111620770291583),(16, 7, -240650465474529),(15, 15, -908685387943351),(14, 3, -255223549141216),(13, 4, -229154561342416),(12, 1, -82083847391938),(11, 11, -196599091854059),(10, 3, -63734712576018),(9, 8, -351522422682856),(8, 2, -142551258372098),(7, 3, -118969231876644),(6, 1, -67869892377211),(5, 3, -129511572558474),(4, 1, -70605989086567),(3, 2, -79073558636414),(2, 1, -39546368703445),(1, 1, -67879481762449),(0, 1, -67884276455068)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,35,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,42,[]⟩,⟨11,8,[]⟩,⟨13,19,[]⟩,⟨15,6,[]⟩,⟨23,15,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB009))
end NOTTKernel.R05498

namespace NOTTKernel.R05498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05498
