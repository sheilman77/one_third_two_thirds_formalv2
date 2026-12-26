import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,47,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038052970101,[],[[37798959230810000,7,6,7],[31610002039820000,7,7,8],[305910387293700000,6,8],[42281077890000000,1,0],[42281077890000000,1,1],[42281077890000000,1,2],[42281077890000000,1,3],[42281077890000000,1,4],[42281077890000000,1,5],[42281077890000000,1,6],[42281077890000000,1,7],[42281077890000000,1,8]]⟩
def wire : List Int := (([9,7,-30013304396446,29,0,0,0,3097156843036,0,0,1,1,0,3092928735247,0,1,0,4228107789,2,1,0,3092928735247,0,1,0,4228107789,3,2,1,4158863888341,0,2,2,-2131870306188,1,-2131870306188,5,2,1,3088700627458,0,1,1,8456215578,7,3,1,4154635780552] ++ ([0,2,5,-3197805459282,3,12684323367,11,3,1,4154635780552,0,1,3,12684323367,15,4,1,4150407672763,0,2,11,16912431156,7,16912431156,21,3,1,3084472519669,0,1,5,12684323367,23,4,1,4150407672763,0,2,21,-4263740612376,7,16912431156,31,5,1,4146179564974,0,2] ++ [23,21140538945,15,21140538945,47,5,1,5085672696656,0,1,15,-4676325119465,63,6,1,5081444588867,0,2,47,25368646734,31,-5611590143358,127,7,1,357827426316,0,1,63,33065320137857,175,6,1,4914673707267,0,1,47,1025993936334,191,7,1,4910445599478,0,2,175,29596754523,63,1196992925723])) ++ ([255,8,1,186828436927,0,2,191,37788937300408,127,1367991915112,259,3,1,3972035451414,0,1,3,560485310781,263,4,1,3967807343625,0,2,259,16912431156,7,747313747708,267,4,1,3967807343625,0,2,259,16912431156,11,747313747708,271,5,1,3963579235836,0,3,267,21140538945,263,21140538945] ++ ([15,934142184635,279,5,1,3963579235836,0,2,263,21140538945,23,934142184635,287,6,1,3959351128047,0,3,279,25368646734,271,25368646734,31,1120970621562,303,6,1,4898844259729,0,2,271,-5611590143358,47,1120970621562,319,7,1,4894616151940,0,3,303,29596754523,287,-6546855167251,63,1307799058489,383,8] ++ [1,170998989389,0,2,319,37788937300408,127,1494627495416,431,7,1,4727845270340,0,2,303,1196992925723,175,1307799058489,447,8,1,4723617162551,0,3,431,33824862312,319,1367991915112,191,1494627495416,511,9,1,0,0,3,447,42512554462959,383,1538990904501,255,1681455932343])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447,511],29,511,-30013304396446,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3097156843036,0,26270116967719,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3092928735247,0,26265888859930,[(0, 4228107789)],[1,3,5,7,11,15,21,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447,511]⟩] [⟨2,3092928735247,0,28406215381696,[(0, 4228107789)],[2,3,7,11,15,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,4158863888341,0,30538085687884,[(2, -2131870306188),(1, -2131870306188)],[3,7,11,15,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3088700627458,0,26257432644352,[(1, 8456215578)],[5,7,15,21,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4154635780552,0,30525401364517,[(5, -3197805459282),(3, 12684323367)],[7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4154635780552,0,30525401364517,[(3, 12684323367)],[11,15,31,47,63,127,175,191,255,267,271,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4150407672763,0,30508488933361,[(11, 16912431156),(7, 16912431156)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3084472519669,0,26244748320985,[(5, 12684323367)],[21,23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4150407672763,0,30508488933361,[(21, -4263740612376),(7, 16912431156)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4146179564974,0,30487348394416,[(23, 21140538945),(15, 21140538945)],[31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5085672696656,0,36124307184508,[(15, -4676325119465)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5081444588867,0,36098938537774,[(47, 25368646734),(31, -5611590143358)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,357827426316,0,3033618399917,[(63, 33065320137857)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,4914673707267,0,39499989987274,[(47, 1025993936334)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4910445599478,0,39470393232751,[(175, 29596754523),(63, 1196992925723)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,186828436927,0,1681455932343,[(191, 37788937300408),(127, 1367991915112)],[255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3972035451414,0,32844494654493,[(3, 560485310781)],[259,263,267,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3967807343625,0,32827582223337,[(259, 16912431156),(7, 747313747708)],[263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3967807343625,0,32827582223337,[(259, 16912431156),(11, 747313747708)],[267,271,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3963579235836,0,32806441684392,[(267, 21140538945),(263, 21140538945),(15, 934142184635)],[271,287,303,319,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3963579235836,0,32806441684392,[(263, 21140538945),(23, 934142184635)],[279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3959351128047,0,32781073037658,[(279, 25368646734),(271, 25368646734),(31, 1120970621562)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4898844259729,0,39357524959432,[(271, -5611590143358),(47, 1120970621562)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,4894616151940,0,39327928204909,[(303, 29596754523),(287, -6546855167251),(63, 1307799058489)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,170998989389,0,1538990904501,[(319, 37788937300408),(127, 1494627495416)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,4727845270340,0,42546379325271,[(303, 1196992925723),(175, 1307799058489)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4723617162551,0,42512554462959,[(431, 33824862312),(319, 1367991915112),(191, 1494627495416)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 42512554462959),(383, 1538990904501),(255, 1681455932343)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,175,191,255,259,263,267,271,279,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(28, 220, 882039635389464),(27, 108, -3850516177887784),(26, 24, -849557692436164),(25, 79, -15994804004539),(24, 65, -2427636452524586),(23, 19, -698960984939198),(22, 32, -1009569084515844),(21, 9, -286153724248681),(20, 14, -440995037980178),(19, 4, -125888994753356),(18, 5, -158340106538009),(17, 2, -63160922568128),(16, 33, -19873591940683),(15, 19, -691451226517706),(14, 5, -179878568378148),(13, 14, -65564060942297),(12, 14, -528478542872295),(11, 5, -185008538059818),(10, 9, -293092536755925),(9, 4, -131655889143937),(8, 1, -29987935749712),(7, 5, -161626912462493),(6, 2, -64256524542956),(5, 3, -97454950075317),(4, 1, -30000620073079),(3, 2, -64281893189690),(2, 1, -30009076288657),(1, 1, -30009076288657),(0, 1, -30013304396446)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09649

namespace NOTTKernel.R09649
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,47,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09649
