import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨252000000000,2520134382053988,[1,1,1,2,1,3,3,3,6,3,9,3,12,9,21],[[34797871429347600000,0,3,4],[79286552771680800000,0,4,5],[41134842024192000000,0,6,7],[21974372838633600000000,11,1],[4441621210110000000000,25,7,20,173],[167977567800000000,1,0],[167977567800000000,1,1],[167977567800000000,1,2],[167977567800000000,1,3],[167977567800000000,1,4],[167977567800000000,1,5],[167977567800000000,1,6],[167977567800000000,1,7],[1,33,1,1,21974372838633600000000],[1,34,1,1,857000540706710400000000],[1,33,3,1,21974372838633600000000],[1,34,3,0,10987186419316800000000],[1,33,5,1,21974372838633600000000],[1,34,5,0,21974372838633600000000],[1,33,7,1,43948745677267200000000],[1,34,7,0,14649581892422400000000],[1,33,15,1,43948745677267200000000],[1,34,15,0,14649581892422400000000],[1,33,23,1,43948745677267200000000],[1,34,23,0,14649581892422400000000],[1,33,31,1,87897491354534400000000],[1,34,31,0,14649581892422400000000],[1,33,47,1,43948745677267200000000],[1,34,47,0,14649581892422400000000],[1,33,63,1,131846237031801600000000],[1,34,63,0,14649581892422400000000],[1,33,111,1,43948745677267200000000],[1,34,111,0,14649581892422400000000],[1,33,127,1,175794982709068800000000],[1,34,127,0,14649581892422400000000],[1,33,191,1,131846237031801600000000],[1,34,191,0,14649581892422400000000],[1,33,255,1,307641219740870400000000],[1,34,255,0,14649581892422400000000]]⟩
def wire : List Int := ([8,1,-5107756516273,15,0,0,0,353042881970,0,0,1,1,1,352976224205,-3400795796456,1,0,66657765,2,1,1,352976224205,0,1,0,66657765,3,2,1,352909566440,43599946108,2,2,133315530,1,133315530,5,2,1,352909566440,87199892216,1,1,133315530,7,3,1,352842908675] ++ ([58133261477,2,5,199973295,3,199973295,15,4,1,352776250910,58133261477,1,7,266631060,23,4,1,352776250910,58133261477,1,7,1381134544923,31,5,1,352709593145,58133261477,2,23,333288825,15,333288825,47,5,1,352709593145,58133261477,1,15,3146625065479,63,6,1,352642935380,58133261477,2,47,399946590] ++ [31,399946590,111,6,1,352642935380,58133261477,1,47,399946590,127,7,1,352576277615,58133261477,2,111,466604355,63,466604355,191,7,1,66657765,58133261477,1,63,4100368944265,255,8,1,0,58133261477,2,191,533262120,127,2820610220920]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255],15,255,-5107756516273,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,353042881970,0,2822476638340,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255]⟩] (HAppend.hAppend [⟨1,352976224205,-3400795796456,2822409980575,[(0, 66657765)],[1,3,5,7,15,23,31,47,63,111,127,191,255]⟩] [⟨2,352976224205,0,2822409980575,[(0, 66657765)],[2,3,7,15,23,31,47,63,111,127,191,255]⟩])) (HAppend.hAppend [⟨3,352909566440,43599946108,2822276665045,[(2, 133315530),(1, 133315530)],[3,7,15,23,31,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,352909566440,87199892216,2822276665045,[(1, 133315530)],[5,7,15,23,31,47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,352842908675,58133261477,2822076691750,[(5, 199973295),(3, 199973295)],[7,15,23,31,47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,352776250910,58133261477,2821810060690,[(7, 266631060)],[15,31,47,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,352776250910,58133261477,2821810060690,[(7, 1381134544923)],[23,31,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,352709593145,58133261477,2821476771865,[(23, 333288825),(15, 333288825)],[31,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,352709593145,58133261477,2821476771865,[(15, 3146625065479)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,352642935380,58133261477,2821076825275,[(47, 399946590),(31, 399946590)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,352642935380,58133261477,2821076825275,[(47, 399946590)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,352576277615,58133261477,2820610220920,[(111, 466604355),(63, 466604355)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,66657765,58133261477,533262120,[(63, 4100368944265)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,58133261477,0,[(191, 533262120),(127, 2820610220920)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,191]⟩
def initial : Sparse.Cells := [(14, 21, 1350182957478),(13, 9, 5050788594357),(12, 12, -37552727646999),(11, 3, -5705794995231),(10, 9, -31852531904028),(9, 3, -5706994835001),(8, 6, -26149136588337),(7, 3, -11004266289849),(6, 3, -15146870031438),(5, 3, -15147669924618),(4, 1, -5020356650762),(3, 2, -10127913193740),(2, 1, -5107689858508),(1, 1, -8508485654964),(0, 1, -5107756516273)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [171,182,184]
def batchB000 : List Choice := [⟨1,194,(HAppend.hAppend [] (HAppend.hAppend hB000P00000_2 []))⟩]
def batchB001 : List Choice := [⟨2,30,[]⟩,⟨3,23,[]⟩,⟨5,23,[]⟩]
def batchB004 : List Choice := [⟨7,17,[]⟩,⟨15,8,[]⟩,⟨23,12,[11]⟩,⟨31,7,[6]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 105078813005602408616491616752161596400597826131322886682252524195680517569343857079868407547294465776869972141759033715669767864987231727909727123070621310623229512501059242555428997168947300232455459217777791087445770993208049383759309103392194617376759436766747133779035570706103869653629134170823548140432010808314883029939572700412431798422963822454168800726187779657373869782680582892356018236850150488876419969123487758)] 11 164925799371453790097793015904999425)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 13, 5120463801887256594985762018863750818903168993744873915745893131722929492367047957065695552169511759381332836655118003392298000055272462025114901952016516337223602645850685518452476593455436016084312392520651563651180057511385801300691042410004072344870689341134099880532761180685431342065740361526890764957976365138885069777783682840205037265618201974278613966191943726003363295050701540123935185088250684640908448231599460209657722810382)] 3 532903999),(Sparse.frame 127 [(562949953421312, 13, 105078813005602408616491616752161596400597826131322886682252524195680517569343857079868407547294465776869972141759033715669767864987231727909727123070621310623229512501059242555428997168947300232455459217777791087445770993208049383759309103392194617376759436766747133779035570706103869653629134170823548140432010808314883029939572700412431798422963822454168800726187779657373869782680582892356018236850150488876419969123487758)] 10 80530175474342670946187996047363)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 105078813005602408616491616752161596400597826131322886682252524195680517569343857079868407547294465776869972141759033715669767864987231727909727123070621310623229512501059242555428997168947300232455459217777791087445770993208049383759309103392194617376759436766747133779035570706103869653629134170823548140432010808314883029939572700412431798422963822454168800726187779657373869782680582892356018236850150488876419969123487758)] 2 260207)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 194 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R07827

namespace NOTTKernel.R07827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07827
