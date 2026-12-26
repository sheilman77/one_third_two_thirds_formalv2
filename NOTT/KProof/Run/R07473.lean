import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006093591516,[],[[266509433962300000,0,1,2],[683962264150900000,0,3,4],[12382075471700000,2,1,2],[2486571080200000000,1,5],[10155985860000000,1,0],[10155985860000000,1,1],[10155985860000000,1,2],[10155985860000000,1,3],[10155985860000000,1,4]]⟩
def wire : List Int := ([6,1,-4859385501567,12,0,0,0,253735100950,0,0,1,1,1,252719502364,0,1,0,1015598586,2,1,1,5077992930,0,1,0,248657108020,3,2,1,4062394344,0,2,2,2031197172,1,497314216040,5,2,1,499345413212,0,1,1,2171842517927,7,3,1,250688305192] ++ ([0,2,5,745971324060,3,-739877732544,13,3,1,498329814626,0,1,5,3046795758,15,4,1,249672706606,0,2,13,994628432080,7,4062394344,19,3,1,3046795758,0,1,3,6842669437267,23,4,1,249672706606,0,2,19,-986503643392,7,6843685035853,31,5,1,248657108020,0,2] ++ [23,5077992930,15,5077992930,63,6,1,0,0,1,31,1491942648120]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,63],12,63,-4859385501567,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,253735100950,0,1011893608042,[],[0,1,2,3,5,7,13,15,19,23,31,63]⟩] [⟨1,252719502364,0,1258519518890,[(0, 1015598586)],[1,3,5,7,13,15,19,23,31,63]⟩]) (HAppend.hAppend [⟨2,5077992930,0,763236500022,[(0, 248657108020)],[2,3,7,15,19,23,31,63]⟩] (HAppend.hAppend [⟨3,4062394344,0,761205302850,[(2, 2031197172),(1, 497314216040)],[3,7,15,19,23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,499345413212,0,2247054359454,[(1, 2171842517927)],[5,7,13,15,23,31,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,250688305192,0,1501083035394,[(5, 745971324060),(3, -739877732544)],[7,15,23,31,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,498329814626,0,2491649073130,[(5, 3046795758)],[13,15,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,249672706606,0,1497020641050,[(13, 994628432080),(7, 4062394344)],[15,31,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,3046795758,0,510516997658,[(3, 6842669437267)],[19,23,31,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,249672706606,0,1497020641050,[(19, -986503643392),(7, 6843685035853)],[23,31,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,248657108020,0,1491942648120,[(23, 5077992930),(15, 5077992930)],[31,63]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,0,0,0,[(31, 1491942648120)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31]⟩
def initial : Sparse.Cells := [(11, 9, 10290025788463),(10, 9, -3137458044617),(9, 5, 10883569402595),(8, 2, 4715585991218),(7, 4, -14066729383582),(6, 1, -2683480589296),(5, 3, -12390064409398),(4, 1, -2686527385054),(3, 2, -8969752883316),(2, 1, -4610728393547),(1, 1, -4858369902981),(0, 1, -4859385501567)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[13,26,38,41]⟩]
def hB001P00000_1 : List Nat := [1,2,3,4,31,32,48,49,53,66,67,74,75,79,80,93,94]
def hB001P00000_2 : List Nat := [99,100,104,108,109,113,114,115,117,118,133,134,143,144,145,147,151,152,156,157,158]
def batchB001 : List Choice := [⟨2,159,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,36,[1,2,15,16,21,22,26,30,31,33,34,35]⟩,⟨5,14,[13]⟩,⟨7,6,[4,5]⟩,⟨13,6,[5]⟩,⟨15,4,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 8, 479852239751714138862937644363293159853910949365765860351870137497046126598030109657695072382668786849202400165330244482968340286958302393046723701503093438712487851445421852125401827319988715884587830734842906611181831242461324594270937399920490102795)] 4 128878385154)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 5, 735258266377505398661679698238433048250259551902837927102856217505603017853249982161878143188568630560979652656477325544674785575890765003663586521988795311412437003)] 2 30727),(Sparse.frame 125 [(1125899906842624, 7, 25607243241471191255424165379627570305560981236183981274826697981368553045073040742766082273753369710890548855405318043974122677814908178778331285166744361888299577028258709868011760050970336448957677547336836747267616780414017077259)] 1 15),(Sparse.frame 126 [(562949953421312, 8, 514669340444221451474521893576138395790693823852158964606424839991944215773988368820097444303143443054335940766173327060404586060004643101338643236294861551624533192967238885711538730732574738162918770196335370794122142430569491357559646038941987286909224247307)] 2 30727),(Sparse.frame 127 [(140737488355328, 8, 479852239751714138862937644363293159853910949365765860351870137497046126598030109657695072382668786849202400165330244482968340286958302393046723701503093438712487851445421852125401827319988715884587830734842906611181831242461324594270937399920490102795)] 3 62928899)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 159 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07473

namespace NOTTKernel.R07473
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07473
