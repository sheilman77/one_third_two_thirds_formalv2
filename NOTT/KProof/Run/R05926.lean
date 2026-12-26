import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,15,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042495889428,[],[[360346463142300000,4,6,7],[627450254019000000000,5,3,7],[990045857628000000000,5,7,8],[901512439763000,12,5,7],[3877526817167000000,27,9418],[47217654920000000,1,0],[47217654920000000,1,1],[47217654920000000,1,2],[47217654920000000,1,3],[47217654920000000,1,4],[47217654920000000,1,5],[47217654920000000,1,6],[47217654920000000,1,7],[47217654920000000,1,8]]⟩
def wire : List Int := (([9,6,-34157230160423,32,0,0,0,3920022706593,-23265160903002,0,1,1,0,4542751195120,-23265160903002,1,0,-622728488527,2,1,1,3915300941101,0,1,0,4721765492,3,2,1,4538029429628,0,2,2,-1245456977054,1,9443530984,5,2,1,4538029429628,-23265160903002,1,1,9443530984,7,3,1,4533307664136] ++ ([0,2,5,14165296476,3,14165296476,9,2,1,3283128921590,-23265160903002,1,1,2519244547060,11,3,1,3278407156098,0,2,9,14165296476,3,3778866820590,13,3,1,3278407156098,-23265160903002,2,9,14165296476,5,3778866820590,15,4,1,4526063473402,0,3,13,-4990625269216,11,-4990625269216,7,28976762936,23,4] ++ [1,4790918123812,0,1,7,-1030441838704,31,5,1,4783673933078,0,2,23,36220953670,15,-1288052298380,39,4,1,3627073458881,0,1,7,3624936821020,47,5,1,3619829268147,0,2,39,36220953670,15,4531171026275,55,5,1,3884683918557,0,2,39,-1288052298380,23,4531171026275,63,6,1,3877439727823])) ++ (([0,3,55,43465144404,47,-1545662758056,31,5437405231530,87,5,1,920399501730,0,1,23,19352593110410,95,6,1,913155310996,0,2,87,43465144404,31,23223111732492,119,6,1,14165296475,0,2,87,5437405231530,55,23223111732492,127,7,1,6921105741,0,3,119,50709335138,95,6343639436785,63,27093630354574] ++ [143,5,1,7411345092692,0,1,15,-14426408096450,159,6,1,7668955552368,0,2,143,-1545662758056,31,-17311689715740,175,6,1,6505110887437,0,2,143,5437405231530,47,-17311689715740,191,7,1,6762721347113,0,3,175,-1803273217732,159,6343639436785,63,-20196971335030,223,7,1,3798436930286,0,2,159,27093630354574]) ++ ([95,-20196971335030,255,8,1,2892202725031,0,3,223,7249873642040,191,30964148976656,127,-23082252954320,399,6,1,4519142367661,0,1,143,17353216350186,415,7,1,4776752827337,0,2,399,-1803273217732,159,20245419075217,431,7,1,3612908162406,0,2,399,6343639436785,175,20245419075217,447,8,1,3870518622082,0,3] ++ [431,-2060883677408,415,7249873642040,191,23137621800248,479,8,1,906234205255,0,2,415,30964148976656,223,23137621800248,511,9,1,0,0,3,479,8156107847295,447,34834667598738,255,26029824525279])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511],32,511,-34157230160423,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3920022706593,-23265160903002,25531267494247,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,4542751195120,-23265160903002,26781446236793,[(0, -622728488527)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,3915300941101,0,25526545728755,[(0, 4721765492)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4538029429628,0,26772002705809,[(2, -1245456977054),(1, 9443530984)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4538029429628,-23265160903002,26772002705809,[(1, 9443530984)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4533307664136,0,26757837409333,[(5, 14165296476),(3, 14165296476)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3283128921590,-23265160903002,26249810469116,[(1, 2519244547060)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,3278407156098,0,26235645172640,[(9, 14165296476),(3, 3778866820590)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3278407156098,-23265160903002,26235645172640,[(9, 14165296476),(5, 3778866820590)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4526063473402,0,31226270441856,[(13, -4990625269216),(11, -4990625269216),(7, 28976762936)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4790918123812,0,27788279248037,[(7, -1030441838704)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4783673933078,0,32514322740236,[(23, 36220953670),(15, -1288052298380)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3627073458881,0,24933340340209,[(7, 3624936821020)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3619829268147,0,28495539167477,[(39, 36220953670),(15, 4531171026275)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3884683918557,0,26221392638589,[(39, -1288052298380),(23, 4531171026275)],[55,63,119,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3877439727823,0,30041201925533,[(55, 43465144404),(47, -1545662758056),(31, 5437405231530)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,920399501730,0,8435686137627,[(23, 19352593110410)],[87,95,119,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,913155310996,0,9291211007744,[(87, 43465144404),(31, 23223111732492)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,14165296475,0,2998280906097,[(87, 5437405231530),(55, 23223111732492)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6921105741,0,2947571570959,[(119, 50709335138),(95, 6343639436785),(63, 27093630354574)],[127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7411345092692,0,54670199956405,[(15, -14426408096450)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,7668955552368,0,58387360002117,[(143, -1545662758056),(31, -17311689715740)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6505110887437,0,53019202996547,[(143, 5437405231530),(47, -17311689715740)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,6762721347113,0,56993973501935,[(175, -1803273217732),(159, 6343639436785),(63, -20196971335030)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3798436930286,0,31293729647543,[(159, 27093630354574),(95, -20196971335030)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2892202725031,0,26029824525279,[(223, 7249873642040),(191, 30964148976656),(127, -23082252954320)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨26,4519142367661,0,37316983606219,[(143, 17353216350186)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4776752827337,0,39120256823951,[(399, -1803273217732),(159, 20245419075217)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,3612908162406,0,32773783921330,[(399, 6343639436785),(175, 20245419075217)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,3870518622082,0,34834667598738,[(431, -2060883677408),(415, 7249873642040),(191, 23137621800248)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,906234205255,0,8156107847295,[(415, 30964148976656),(223, 23137621800248)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 8156107847295),(447, 34834667598738),(255, 26029824525279)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(31, 330, 1532599117294815),(30, 60, -287209439767895),(29, 120, -3251726391149420),(28, 27, -724752289621636),(27, 27, -906312057350872),(26, 8, -264443722502848),(25, 150, -3502465313265980),(24, 33, -980470924194919),(23, 66, -3287847812038344),(22, 19, -895720645042191),(21, 19, -1012105111535291),(20, 8, -403269453304336),(19, 51, -339831339009013),(18, 9, -86559318120174),(17, 14, -200387190706114),(16, 3, -49930045903371),(15, 28, -900773816242029),(14, 6, -192280158306345),(13, 11, -345521846716955),(12, 3, -94021689255429),(11, 11, -406041769293367),(10, 3, -107987825234601),(9, 8, -287858188532736),(8, 2, -109768518908794),(7, 3, -94857295654185),(6, 1, -55525875004892),(5, 3, -104896499718489),(4, 1, -58035676020968),(3, 2, -70168480489951),(2, 1, -34152508394931),(1, 1, -58045119551952),(0, 1, -57422391063425)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB002 : List Choice := [⟨5,77,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,32,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,18,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨87,18,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB008))
end NOTTKernel.R05926

namespace NOTTKernel.R05926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,15,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05926
