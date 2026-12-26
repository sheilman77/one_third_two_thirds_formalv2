import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005537677586,[],[[372838595533300000,0,1,2],[534136597501500000,0,3,4],[20865597272600000,0,5,6],[18039802423150000,2,1,2],[18039802423150000000,25,6,20,157],[7910967980000000,1,0],[7910967980000000,1,1],[7910967980000000,1,2],[7910967980000000,1,3],[7910967980000000,1,4],[7910967980000000,1,5],[7910967980000000,1,6]]⟩
def wire : List Int := (([7,1,-5718332565946,17,0,0,0,366333726049,0,0,1,1,1,365542629251,0,1,0,791096798,2,1,1,4746580788,0,1,0,361587145261,3,2,1,3955483990,0,2,2,1582193596,1,723174290522,5,2,1,725547580916,0,1,1,3008376052003,7,3,1,363960435655] ++ [0,2,5,1084761435783,3,-1080014854995,13,3,1,724756484118,0,1,5,2373290394,15,4,1,363169338857,0,2,13,1446348581044,7,3164387192,19,3,1,3164387192,0,1,3,5343739265409,23,4,1,363169338857,0,2,19,-1440019806660,7,5344530362207,31,5,1,362378242059,0,2]) ++ ([23,3955483990,15,3955483990,45,4,1,723965387320,0,1,13,3164387192,47,5,1,362378242059,0,2,45,1807935726305,15,3955483990,63,6,1,361587145261,0,2,47,4746580788,31,4746580788,87,5,1,1582193596,0,1,23,2016591699031,95,6,1,791096798,0,2,87,4746580788] ++ [31,2378178844292,127,7,1,0,0,2,95,5537677586,63,2531110016827]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,87,95,127],17,127,-5718332565946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,366333726049,0,1673990876922,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,365542629251,0,2033995828587,[(0, 791096798)],[1,3,5,7,13,15,19,23,31,45,47,63,87,95,127]⟩] [⟨2,4746580788,0,1312403731661,[(0, 361587145261)],[2,3,7,15,19,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3955483990,0,1310821538065,[(2, 1582193596),(1, 723174290522)],[3,7,15,19,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,725547580916,0,3475597828843,[(1, 3008376052003)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,363960435655,0,2390836393060,[(5, 1084761435783),(3, -1080014854995)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,724756484118,0,3834020586912,[(5, 2373290394)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,363169338857,0,2387672005868,[(13, 1446348581044),(7, 3164387192)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,3164387192,0,586856150745,[(3, 5343739265409)],[19,23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,363169338857,0,2026875957405,[(19, -1440019806660),(7, 5344530362207)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,362378242059,0,2383716521878,[(23, 3955483990),(15, 3955483990)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,723965387320,0,4343792323920,[(13, 3164387192)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,362378242059,0,2535856597615,[(45, 1807935726305),(15, 3955483990)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,361587145261,0,2531110016827,[(47, 4746580788),(31, 4746580788)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,1582193596,0,10284258374,[(23, 2016591699031)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,791096798,0,5537677586,[(87, 4746580788),(31, 2378178844292)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 5537677586),(63, 2531110016827)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,45,47,63,87,95]⟩
def initial : Sparse.Cells := [(16, 28, 18199012545480),(15, 14, 14876056875109),(14, 5, 9440493996492),(13, 14, -32190112051411),(12, 5, -16264784558492),(11, 1, -2703627739559),(10, 9, -15991779623951),(9, 5, -642464498663),(8, 2, 337948125103),(7, 4, -15384914481198),(6, 1, -2706792126751),(5, 3, -14133964097067),(4, 1, -2709165417145),(3, 2, -10349530405715),(2, 1, -5356745420685),(1, 1, -5717541469148),(0, 1, -5718332565946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩]
def hB001P00000_1 : List Nat := [1,68]
def hB001P00000_2 : List Nat := [98]
def batchB001 : List Choice := [⟨2,103,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,4,[]⟩,⟨7,8,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 106245500624781221568323489975532578093437480956720511016931979429951897671114776083450512510277885124677840077966390622746247485008713612335248209197818311893483060860497863340047127558935105253053932332496403772589927217972477700765206797927336836355597303076417072054479573267855610909774575951688321876125250886152224430497640698912824708032798218102340061916691963104725104808449029054480)] 5 826961622472706)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 9, 158559176319118706960321206088994969683794651208244882768863513824042429717696046774012359516969044360450114713419859721815366022073262768937708347556575402464566598635343758964622372140908596164382155862507966178037526608642069347300215663722300654468513833564388563233293315039160886785089552)] 1 47),(Sparse.frame 127 [(562949953421312, 12, 106245500624781221568323489975532578093437480956720511016931979429951897671114776083450512510277885124677840077966390622746247485008713612335248209197818311893483060860497863340047127558935105253053932332496403772589927217972477700765206797927336836355597303076417072054479573267855610909774575951688321876125250886152224430497640698912824708032798218102340061916691963104725104808449029054480)] 2 96271)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 103 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07454

namespace NOTTKernel.R07454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07454
