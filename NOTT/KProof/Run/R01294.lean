import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031392778216,[],[[243088237907700000,0,6,7],[116577049133150000,2,5,6],[26567439249990000,7,6,7],[258083271326100000,6,7],[39240972770000000,1,0],[39240972770000000,1,1],[39240972770000000,1,2],[39240972770000000,1,3],[39240972770000000,1,4],[39240972770000000,1,5],[39240972770000000,1,6],[39240972770000000,1,7]]⟩
def wire : List Int := (([8,3,-22497926092011,30,0,0,0,2612225491476,0,0,1,1,1,3508652539091,0,1,0,-896427047615,2,1,1,2608301394199,0,1,0,3924097277,3,2,1,3504728441814,0,2,2,-1792854095230,1,7848194554,5,2,1,3504728441814,0,1,1,7848194554,7,3,1,3500804344537] ++ ([0,2,5,11772291831,3,11772291831,9,2,1,3504728441814,0,1,1,7848194554,11,3,1,3500804344537,0,2,9,11772291831,3,11772291831,13,3,1,3500804344537,0,2,9,11772291831,5,11772291831,15,4,1,3496880247260,0,3,13,15696389108,11,15696389108,7,15696389108,23,4] ++ [1,3496880247260,0,1,7,15696389108,31,5,1,3492956149983,0,2,23,19620486385,15,19620486385,55,5,1,1161415167320,0,1,23,11677325399700,63,6,1,1157491070043,0,2,55,23544583662,31,14012790479640,95,6,1,2503495407812,0,1,31,5936764453026,127,7,1,168030327872,0,2])) ++ (([95,16348255559580,63,6926225195197,129,2,1,3340622211219,0,1,1,2766943034821,131,3,1,3336698113942,0,2,129,11772291831,3,2934973362693,133,3,1,3336698113942,0,2,129,11772291831,5,2934973362693,135,4,1,3332774016665,0,3,133,15696389108,131,15696389108,7,3103003690565,137,3,1,3336698113942] ++ [0,2,129,11772291831,9,2934973362693,139,4,1,3332774016665,0,3,137,15696389108,131,15696389108,11,3103003690565,141,4,1,3332774016665,0,3,137,15696389108,133,15696389108,13,3103003690565,143,5,1,3328849919388,0,4,141,19620486385,139,19620486385,135,19620486385,15,3271034018437,151,5,1,3328849919388]) ++ ([0,2,135,19620486385,23,3271034018437,159,6,1,3324925822111,0,3,151,23544583662,143,23544583662,31,3439064346309,183,6,1,993384839448,0,2,151,14012790479640,55,3439064346309,191,7,1,989460742171,0,3,183,27468680939,159,16348255559580,63,3607094674181,223,7,1,2335465079940,0,2,159,6926225195197] ++ [95,1176212295104,255,8,1,0,0,3,223,18683720639520,191,7915685937368,127,1344242622976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,129,131,133,135,137,139,141,143,151,159,183,191,223,255],30,255,-22497926092011,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2612225491476,0,18209876484521,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,129,131,133,135,137,139,141,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3508652539091,0,20006654677028,[(0, -896427047615)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,129,131,133,135,137,139,141,143,151,159,183,191,223,255]⟩] [⟨2,2608301394199,0,18205952387244,[(0, 3924097277)],[2,3,7,11,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3504728441814,0,19998806482474,[(2, -1792854095230),(1, 7848194554)],[3,7,11,15,23,31,55,63,95,127,131,135,139,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3504728441814,0,19998806482474,[(1, 7848194554)],[5,7,13,15,23,31,55,63,95,127,133,135,141,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3500804344537,0,19987034190643,[(5, 11772291831),(3, 11772291831)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3504728441814,0,22330347465137,[(1, 7848194554)],[9,11,13,15,31,63,95,127,137,139,141,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3500804344537,0,22318575173306,[(9, 11772291831),(3, 11772291831)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3500804344537,0,22318575173306,[(9, 11772291831),(5, 11772291831)],[13,15,31,63,95,127,141,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3496880247260,0,22302878784198,[(13, 15696389108),(11, 15696389108),(7, 15696389108)],[15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3496880247260,0,19971337801535,[(7, 15696389108)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3492956149983,0,22283258297813,[(23, 19620486385),(15, 19620486385)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1161415167320,0,8294012401835,[(23, 11677325399700)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1157491070043,0,8270467818173,[(55, 23544583662),(31, 14012790479640)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2503495407812,0,17692498182556,[(31, 5936764453026)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,168030327872,0,1344242622976,[(95, 16348255559580),(63, 6926225195197)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3340622211219,0,22003034265271,[(1, 2766943034821)],[129,131,133,135,137,139,141,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3336698113942,0,21991261973440,[(129, 11772291831),(3, 2934973362693)],[131,135,139,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3336698113942,0,21991261973440,[(129, 11772291831),(5, 2934973362693)],[133,135,141,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3332774016665,0,21975565584332,[(133, 15696389108),(131, 15696389108),(7, 3103003690565)],[135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,3336698113942,0,24322802956103,[(129, 11772291831),(9, 2934973362693)],[137,139,141,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3332774016665,0,24307106566995,[(137, 15696389108),(131, 15696389108),(11, 3103003690565)],[139,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3332774016665,0,24307106566995,[(137, 15696389108),(133, 15696389108),(13, 3103003690565)],[141,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3328849919388,0,24287486080610,[(141, 19620486385),(139, 19620486385),(135, 19620486385),(15, 3271034018437)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3328849919388,0,21955945097947,[(135, 19620486385),(23, 3271034018437)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3324925822111,0,24263941496948,[(151, 23544583662),(143, 23544583662),(31, 3439064346309)],[159,191,223,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,993384839448,0,7943154618307,[(151, 14012790479640),(55, 3439064346309)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,989460742171,0,7915685937368,[(183, 27468680939),(159, 16348255559580),(63, 3607094674181)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2335465079940,0,18683720639520,[(159, 6926225195197),(95, 1176212295104)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 18683720639520),(191, 7915685937368),(127, 1344242622976)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,129,131,133,135,137,139,141,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(29, 168, 503202462229427),(28, 63, -882733071382072),(27, 80, -399498771422552),(26, 14, -97618267019481),(25, 52, -1061704898771842),(24, 11, -226130671596257),(23, 30, -614934635925222),(22, 6, -122615011159626),(21, 8, -165123277605357),(20, 2, -41067169395353),(19, 8, -165123277605357),(18, 2, -41067169395353),(17, 3, -62419052122624),(16, 1, -20627410104805),(15, 25, -58501035819549),(14, 11, -194130218006618),(13, 14, -141168781701069),(12, 3, -35945483738191),(11, 11, -259434626989904),(10, 3, -70977459937291),(9, 8, -188672992402848),(8, 2, -46749465306482),(7, 3, -71024549104615),(6, 1, -23386504945072),(5, 3, -71024549104615),(4, 1, -23386504945072),(3, 2, -47673361035036),(2, 1, -22494001994734),(1, 1, -23394353139626),(0, 1, -22497926092011)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨55,8,[3,4,5,6,7]⟩,⟨63,6,[2,3,4,5]⟩,⟨95,0,[]⟩,⟨127,5,[1,2,3,4]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01294

namespace NOTTKernel.R01294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01294
