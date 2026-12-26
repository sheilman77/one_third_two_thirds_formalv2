import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,5,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003692212461,[],[[581741344589200000,0,0,1],[387474054468900000,0,3,4],[1957994156600000,4,3,4],[14413303392650000000,25,6,20,157],[5274589230000000,1,0],[5274589230000000,1,1],[5274589230000000,1,2],[5274589230000000,1,3],[5274589230000000,1,4],[5274589230000000,1,5],[5274589230000000,1,6]]⟩
def wire : List Int := (([7,1,-5509336048823,24,0,0,0,291958280312,0,0,1,1,1,291430821389,0,1,0,527458923,2,1,1,292856241136,0,1,0,5816515485068,3,2,1,292328782213,0,2,2,1054917846,1,-1795921648,5,2,1,292328782213,0,1,1,-1795921648,7,3,1,293226743037] ++ [0,2,5,-2693882472,3,-2693882472,10,2,1,271323420901,0,1,2,43065640470,11,3,1,270795961978,0,2,10,1582376769,3,64598460705,15,4,1,271693922802,0,2,11,-3591843296,7,86131280940,21,3,1,309955845110,0,1,5,3821859355998,23,4,1,310853805934,0,2]) ++ ([21,-3591843296,7,3804232293101,31,5,1,289320985699,0,2,23,107664101175,15,-88135314485,37,3,1,291801323290,0,1,5,1582376769,39,4,1,292699284114,0,2,37,-3591843296,7,2109835692,47,5,1,271166463879,0,2,39,107664101175,15,2637294615,53,4,1,309428386187,0,2] ++ ([37,3804232293101,21,2109835692,55,5,1,310326347011,0,3,53,-4489804120,39,3786605230204,23,2637294615,63,6,1,288793526776,0,3,55,129196921410,47,-105762377382,31,3164753538,85,4,1,21162318334,0,1,21,1155174107104,87,5,1,22060279158,0,2,85,-4489804120,23,1443967633880,95,6] ++ [1,527458923,0,2,87,129196921410,31,1732761160656,117,5,1,20634859411,0,2,85,2637294615,53,1443967633880,119,6,1,21532820235,0,3,117,-5387764944,87,3164753538,55,1732761160656,127,7,1,0,0,3,119,150729741645,95,3692212461,63,2021554687432])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127],24,127,-5509336048823,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,291958280312,0,1708056213316,[],[0,1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩] [⟨1,291430821389,0,1707528754393,[(0, 527458923)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩]) (HAppend.hAppend [⟨2,292856241136,0,1689374232575,[(0, 5816515485068)],[2,3,7,10,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨3,292328782213,0,1709324676041,[(2, 1054917846),(1, -1795921648)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,292328782213,0,1731755457100,[(1, -1795921648)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,293226743037,0,1734449339572,[(5, -2693882472),(3, -2693882472)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨6,271323420901,0,1646308592105,[(2, 43065640470)],[10,11,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,270795961978,0,1644726215336,[(10, 1582376769),(3, 64598460705)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,271693922802,0,1648318058632,[(11, -3591843296),(7, 86131280940)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨9,309955845110,0,1283573436855,[(5, 3821859355998)],[21,23,31,53,55,63,85,87,95,117,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,310853805934,0,1576856767751,[(21, -3591843296),(7, 3804232293101)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,289320985699,0,1736453373117,[(23, 107664101175),(15, -88135314485)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,291801323290,0,2019864567929,[(5, 1582376769)],[37,39,47,53,55,63,117,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,292699284114,0,2023456411225,[(37, -3591843296),(7, 2109835692)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,271166463879,0,1915792310050,[(39, 107664101175),(15, 2637294615)],[47,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,309428386187,0,1589309610581,[(37, 3804232293101),(21, 2109835692)],[53,55,63,117,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,310326347011,0,1883490902301,[(53, -4489804120),(39, 3786605230204),(23, 2637294615)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,288793526776,0,2021554687432,[(55, 129196921410),(47, -105762377382),(31, 3164753538)],[63,127]⟩] (List.replicate 21 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,21162318334,0,128399329751,[(21, 1155174107104)],[85,87,95,117,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,22060279158,0,132889133871,[(85, -4489804120),(23, 1443967633880)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,527458923,0,3692212461,[(87, 129196921410),(31, 1732761160656)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨21,20634859411,0,145341976701,[(85, 2637294615),(53, 1443967633880)],[117,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,21532820235,0,150729741645,[(117, -5387764944),(87, 3164753538),(55, 1732761160656)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 150729741645),(95, 3692212461),(63, 2021554687432)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119]⟩
def initial : Sparse.Cells := [(23, 63, 31915963677244),(22, 18, 15058489784917),(21, 3, -1034423647607),(20, 15, 5917073756374),(19, 5, 4237113246990),(18, 1, -533571048446),(17, 30, -52474759023532),(16, 10, -5471471893884),(15, 2, -3391425161536),(14, 10, -30975644401082),(13, 4, -16227340787420),(12, 1, -5509022134779),(11, 10, -16293635704226),(10, 4, -1000696435964),(9, 1, -1688745155550),(8, 6, -15194783786052),(7, 3, -4721345782563),(6, 1, 350245076715),(5, 3, -10721056316421),(4, 1, -5510604511548),(3, 2, -5202370157457),(2, 1, 307179436245),(1, 1, -5508808589900),(0, 1, -5509336048823)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [85,90]
def batchB000 : List Choice := [⟨1,106,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,8,[]⟩,⟨3,16,[]⟩,⟨5,45,[40]⟩,⟨7,10,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨21,10,[3,4]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨53,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,21,[1,2,3,4,5,16,18]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,3,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 21, 2116764611546111717934244885533437901597816596766404389320104564849340060213983652854489143209837292659060883782778927443481148407122470280709217080694132650340552816111684816916822236988534509966407530455411866392006057229780845044893068274141155899981470194900994382720707800421089185219956107175388878689392458057531376555414213985372795095056270093613877730367904140877135196019302488132785341242166186891140160242361483577680120672416677317132198444087415756145932239901191256222447387696974420047011683225811657910256798044454590690069927592908742164690449790366764451690469995106876854597790737829272847849360314566269165540535488554095852492257400600270861568547246178395202666519)] 11 110366110108478665512511280804534273)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 9, 8331139231649700811968457094583473793395969962744307229563861749015608823436384220884273974996958492804542117888818423303120630702833258781396010400650778811000015222016764146972134841159898735331156472677810070522750878469801451962381849624354063780464252716474918085539715726029396259937493991447)] 2 96295),(Sparse.frame 127 [(562949953421312, 21, 2116764611546111717934244885533437901597816596766404389320104564849340060213983652854489143209837292659060883782778927443481148407122470280709217080694132650340552816111684816916822236988534509966407530455411866392006057229780845044893068274141155899981470194900994382720707800421089185219956107175388878689392458057531376555414213985372795095056270093613877730367904140877135196019302488132785341242166186891140160242361483577680120672416677317132198444087415756145932239901191256222447387696974420047011683225811657910256798044454590690069927592908742164690449790366764451690469995106876854597790737829272847849360314566269165540535488554095852492257400600270861568547246178395202666519)] 3 356612135)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 106 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 10 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R06623

namespace NOTTKernel.R06623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,5,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06623
