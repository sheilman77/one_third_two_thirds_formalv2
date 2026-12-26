import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[208727386845000000000,5,1,3],[48956363065770000,7,5,6],[37868514270510000000,1,8],[1118885889628000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-38074334912339,33,0,0,0,4076386894703,0,0,1,1,0,4066285884602,0,1,0,10101010101,2,1,0,3648831110912,0,1,0,427555783791,3,2,1,3638730100811,0,2,2,20202020202,1,855111567582,5,2,1,6391881168129,0,1,1,-4651190567054,7,3,1,5964325384338] ++ ([0,2,5,1282667351373,3,-6976785850581,11,3,1,3837356477555,0,1,3,-595879130232,15,4,1,6162951761082,0,2,11,-9302381134108,7,-794505506976,21,3,1,6381780158028,0,1,5,30303030303,23,4,1,5954224374237,0,2,21,1710223135164,7,40404040404,31,5,1,6152850750981,0,2] ++ [23,-993131883720,15,50505050505,47,5,1,40404040405,0,1,15,30612738603385,63,6,1,30303030304,0,2,47,60606060606,31,36735286324062,69,3,1,9039644685349,0,1,5,-7943290551660,71,4,1,8612088901558,0,2,69,1710223135164,7,-10591054068880,79,5,1,8810715278302,0,2,71,-993131883720])) ++ (([15,-13238817586100,85,4,1,9029543675248,0,2,69,40404040404,21,-10591054068880,87,5,1,8601987891457,0,3,85,2137778918955,71,50505050505,23,-13238817586100,95,6,1,8800614268201,0,3,87,-1191758260464,79,60606060606,31,-15886581103320,111,6,1,2688167557625,0,2,79,36735286324062,47,-15886581103320,127,7] ++ [1,2678066547524,0,3,111,70707070707,95,42857834044739,63,-18534344620540,151,5,1,5944123364136,0,1,23,50505050505,159,6,1,6142749740880,0,2,151,-1191758260464,31,60606060606,191,7,1,20202020203,0,2,159,42857834044739,63,70707070707,215,6,1,8591886881356,0,2,151,-15886581103320,87,60606060606]) ++ ([223,7,1,8790513258100,0,3,215,-1390384637208,159,-18534344620540,95,70707070707,255,8,1,2667965537423,0,3,223,48980381765416,191,-21182108137760,127,80808080808,343,6,1,5934022354034,0,1,87,16007793224538,351,7,1,6132648730778,0,2,343,-1390384637208,95,18675758761961,383,8,1,10101010101,0,2] ++ [351,48980381765416,127,21343724299384,471,7,1,5923921343933,0,2,343,70707070707,215,18675758761961,479,8,1,6122547720677,0,3,471,-1589011013952,351,80808080808,223,21343724299384,511,9,1,0,0,3,479,55102929486093,383,90909090909,255,24011689836807])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511],33,511,-38074334912339,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4076386894703,0,24123130973397,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (HAppend.hAppend [⟨1,4066285884602,0,24530484736986,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] [⟨2,3648831110912,0,23695575189606,[(0, 427555783791)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3638730100811,0,23675373169404,[(2, 20202020202),(1, 855111567582)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6391881168129,0,34061795278141,[(1, -4651190567054)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5964325384338,0,32779127926768,[(5, 1282667351373),(3, -6976785850581)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3837356477555,0,24271252299636,[(3, -595879130232)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6162951761082,0,33573633433744,[(11, -9302381134108),(7, -794505506976)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6381780158028,0,40352666345259,[(5, 30303030303)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5954224374237,0,38642443210095,[(21, 1710223135164),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6152850750981,0,39635575093815,[(23, -993131883720),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,40404040405,0,2960894830359,[(15, 30612738603385)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,30303030304,0,2900288769753,[(47, 60606060606),(31, 36735286324062)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,9039644685349,0,58957718036506,[(5, -7943290551660)],[69,71,79,85,87,95,111,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,8612088901558,0,57247494901342,[(69, 1710223135164),(7, -10591054068880)],[71,79,87,95,111,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,8810715278302,0,58240626785062,[(71, -993131883720),(15, -13238817586100)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,9029543675248,0,65238488093523,[(69, 40404040404),(21, -10591054068880)],[85,87,95,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,8601987891457,0,63100709174568,[(85, 2137778918955),(71, 50505050505),(23, -13238817586100)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8800614268201,0,64292467435032,[(87, -1191758260464),(79, 60606060606),(31, -15886581103320)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2688167557625,0,21505340461000,[(79, 36735286324062),(47, -15886581103320)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2678066547524,0,21434633390293,[(111, 70707070707),(95, 42857834044739),(63, -18534344620540)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,5944123364136,0,44495657483322,[(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6142749740880,0,45687415743786,[(151, -1191758260464),(31, 60606060606)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,20202020203,0,2829581699047,[(159, 42857834044739),(63, 70707070707)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,8591886881356,0,71601686965015,[(151, -15886581103320),(87, 60606060606)],[215,223,255,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,8790513258100,0,72992071602223,[(215, -1390384637208),(159, -18534344620540),(95, 70707070707)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2667965537423,0,24011689836807,[(223, 48980381765416),(191, -21182108137760),(127, 80808080808)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨27,5934022354034,0,47680906219117,[(87, 16007793224538)],[343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6132648730778,0,49071290856325,[(343, -1390384637208),(95, 18675758761961)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,10101010101,0,90909090909,[(351, 48980381765416),(127, 21343724299384)],[383,511]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨30,5923921343933,0,53513918472141,[(343, 70707070707),(215, 18675758761961)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,6122547720677,0,55102929486093,[(471, -1589011013952),(351, 80808080808),(223, 21343724299384)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 55102929486093),(383, 90909090909),(255, 24011689836807)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479]⟩
def initial : Sparse.Cells := [(32, 349, 3443383609541996),(31, 117, -4408823758942014),(30, 24, -880351483614180),(29, 94, 457861886835162),(28, 38, -1464420722021374),(27, 10, -374313643346714),(26, 138, -2374855920248845),(25, 55, -3202890832508436),(24, 14, -768205533641990),(23, 27, -164273958649241),(22, 13, -577128754220822),(21, 4, -170873694242676),(20, 56, -1134220458994776),(19, 14, -331337462912394),(18, 28, -1599124477637488),(17, 10, -534391575592094),(16, 2, -103894486488417),(15, 9, -508348062574584),(14, 4, -210943682354511),(13, 1, -50658715020952),(12, 14, -145286945999924),(11, 5, -74174071737768),(10, 9, -402033481481744),(9, 4, -171075714444696),(8, 1, -42685121438989),(7, 5, -227237764754693),(6, 2, -76027457703466),(5, 3, -130222028262083),(4, 1, -42715424469292),(3, 2, -74835699443002),(2, 1, -37646779128548),(1, 1, -38064233902238),(0, 1, -38074334912339)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,59,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,36,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩]
def batchB010 : List Choice := [⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB010))
end NOTTKernel.R09030

namespace NOTTKernel.R09030
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09030
