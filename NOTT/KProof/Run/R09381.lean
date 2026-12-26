import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002212733880,[],[[561728962141400000,0,3,4],[400389605326300000,0,6,7],[3788143253230000000,32,8,100,997,9970,5],[2458593200000000,1,0],[2458593200000000,1,1],[2458593200000000,1,2],[2458593200000000,1,3],[2458593200000000,1,4],[2458593200000000,1,5],[2458593200000000,1,6],[2458593200000000,1,7],[2458593200000000,1,8]]⟩
def wire : List Int := (([9,7,-7001441480590,22,0,0,0,381027059203,0,0,1,1,0,380781199883,0,1,0,245859320,2,1,0,380781199883,0,1,0,245859320,3,2,1,380535340563,0,2,2,491718640,1,491718640,5,2,1,380535340563,0,1,1,491718640,7,3,1,380289481243] ++ [0,2,5,737577960,3,737577960,11,3,1,380289481243,0,1,3,737577960,15,4,1,380043621923,0,2,11,983437280,7,983437280,21,3,1,380289481243,0,1,5,5618027199374,23,4,1,380043621923,0,2,21,983437280,7,5618273058694,31,5,1,379797762603,0,2]) ++ ([23,1229296600,15,1229296600,47,5,1,379797762603,0,1,15,1229296600,63,6,1,379551903283,0,2,47,1475155920,31,1475155920,85,4,1,380043621923,0,1,21,983437280,87,5,1,379797762603,0,2,85,1229296600,23,1229296600,95,6,1,379551903283,0,2,87,1475155920] ++ ([31,1475155920,127,7,1,379306043963,0,2,95,1721015240,63,1721015240,175,6,1,379551903283,0,1,47,4005371209183,191,7,1,379306043963,0,2,175,1721015240,63,4005617068503,255,8,1,379060184643,0,2,191,1966874560,127,1966874560,447,8,1,245859320,0,1,191,3032481477144] ++ [511,9,1,0,0,2,447,2212733880,255,3411541661787])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511],22,511,-7001441480590,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,381027059203,0,3420392597307,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩] [⟨1,380781199883,0,3420146737987,[(0, 245859320)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,380781199883,0,3420146737987,[(0, 245859320)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (HAppend.hAppend [⟨3,380535340563,0,3419655019347,[(2, 491718640),(1, 491718640)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,380535340563,0,3419655019347,[(1, 491718640)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,380289481243,0,3418917441387,[(5, 737577960),(3, 737577960)],[7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,380289481243,0,3418917441387,[(3, 737577960)],[11,15,31,47,63,95,127,175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,380043621923,0,3417934004107,[(11, 983437280),(7, 983437280)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,380289481243,0,3418917441387,[(5, 5618027199374)],[21,23,31,63,85,87,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,380043621923,0,3417934004107,[(21, 983437280),(7, 5618273058694)],[23,31,63,87,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,379797762603,0,3416704707507,[(23, 1229296600),(15, 1229296600)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,379797762603,0,3416704707507,[(15, 1229296600)],[47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,379551903283,0,3415229551587,[(47, 1475155920),(31, 1475155920)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨13,380043621923,0,3417934004107,[(21, 983437280)],[85,87,95,127,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,379797762603,0,3416704707507,[(85, 1229296600),(23, 1229296600)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,379551903283,0,3415229551587,[(87, 1475155920),(31, 1475155920)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,379306043963,0,3413508536347,[(95, 1721015240),(63, 1721015240)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,379551903283,0,3036415226264,[(47, 4005371209183)],[175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,379306043963,0,3034694211024,[(175, 1721015240),(63, 4005617068503)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,379060184643,0,3411541661787,[(191, 1966874560),(127, 1966874560)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨20,245859320,0,2212733880,[(191, 3032481477144)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 2212733880),(255, 3411541661787)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(21, 66, 26564433595873),(20, 19, 23263740590419),(19, 47, -157083807042255),(18, 19, -34353407475317),(17, 5, -14961911908035),(16, 28, -122822842671258),(15, 14, -47392291495454),(14, 5, -6902319846880),(13, 1, -1381693265976),(12, 14, -75478739602524),(11, 5, -34988767953950),(10, 9, -40510623831454),(9, 4, -5526773063904),(8, 1, -1382676703256),(7, 5, -34994914436950),(6, 2, -13999932649340),(5, 3, -20999898974010),(4, 1, -7000703902630),(3, 2, -14001407805260),(2, 1, -7001195621270),(1, 1, -7001195621270),(0, 1, -7001441480590)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,126,[]⟩]
def batchB001 : List Choice := [⟨5,48,[]⟩,⟨7,34,[]⟩]
def batchB003 : List Choice := [⟨11,74,[]⟩]
def batchB004 : List Choice := [⟨15,36,[]⟩,⟨21,4,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 215095547473199961773727240854916498611929168460302258727694709882050693541068700784457656317815658173955716168022679149086271336121183446032809931932858402509331895855660668237535741909456423950305497286415272147141309084760723747758592410883573397110596325120994735830159347457836504441672543780718334536157574437023669539110270433339444856897588252434254864044307942715739636388518395561948938731903389180542069482703692543325938592030344937210524228140484236984805408244538236013944313989028454462647279726172752816425642308835146473623573)] 11 164915665596711232494083849819535363)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 1500984543683584374589408360346877191756317607124447333285116400737399506274382698228139906628779143051363451620891577049534313628578089661216338773152536067272136557289998376233325665267995729191597292569358448895866318519409270321072620485534894186815999033088680212049200631235491345074075477120273708152425929435551411593770043104743966776771534173145326415760839822859239445)] 5 2235023935764511),(Sparse.frame 127 [(2251799813685248, 16, 215095547473199961773727240854916498611929168460302258727694709882050693541068700784457656317815658173955716168022679149086271336121183446032809931932858402509331895855660668237535741909456423950305497286415272147141309084760723747758592410883573397110596325120994735830159347457836504441672543780718334536157574437023669539110270433339444856897588252434254864044307942715739636388518395561948938731903389180542069482703692543325938592030344937210524228140484236984805408244538236013944313989028454462647279726172752816425642308835146473623573)] 7 9374370256222802737175)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 126 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R09381

namespace NOTTKernel.R09381
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09381
