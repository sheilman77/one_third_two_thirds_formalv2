import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨86940000000000,869557945859192520,[1,1,1,2,1,3,2,5,1,4,9,5,14,9,23,23,23,46],[[26803828119037914000000,0,5,6],[18450801620966862000000,15],[210344655131944200000,7,7,8],[268032046674205800000000,32,8,100,953,9530,5],[175495399102800000000,1,0],[175495399102800000000,1,1],[175495399102800000000,1,2],[175495399102800000000,1,3],[175495399102800000000,1,4],[175495399102800000000,1,5],[175495399102800000000,1,6],[175495399102800000000,1,7],[175495399102800000000,1,8],[1,33,5,0,553524048629005860000000000],[1,34,5,1,553524048629005860000000000],[1,33,7,0,553524048629005860000000000],[1,34,7,1,184508016209668620000000000],[1,33,15,0,553524048629005860000000000],[1,34,15,1,110704809725801172000000000],[1,33,21,0,553524048629005860000000000],[1,34,21,1,553524048629005860000000000],[1,33,23,0,1107048097258011720000000000],[1,34,23,1,276762024314502930000000000],[1,33,31,0,1660572145887017580000000000],[1,34,31,1,184508016209668620000000000],[1,33,47,0,553524048629005860000000000],[1,34,47,1,110704809725801172000000000],[1,33,63,0,2214096194516023440000000000],[1,34,63,1,158149728179715960000000000],[1,33,95,0,1660572145887017580000000000],[1,34,95,1,184508016209668620000000000],[1,33,127,0,3874668340403041020000000000],[1,34,127,1,168463840887088740000000000],[1,33,255,0,3874668340403041020000000000],[1,34,255,1,168463840887088740000000000],[1,33,383,0,3874668340403041020000000000],[1,34,383,1,168463840887088740000000000],[1,33,511,0,7749336680806082040000000000],[1,34,511,1,168463840887088740000000000]]⟩
def wire : List Int := (([9,7,-1780236032759,18,0,0,0,310112152364,0,0,1,1,0,309910294302,0,1,0,201858062,2,1,0,309910294302,0,1,0,201858062,3,2,1,309708436240,0,2,2,403716124,1,403716124,5,2,1,309708436240,-6366736239119,1,1,403716124,7,3,1,309506578178] ++ [-2122245413040,2,5,605574186,3,605574186,11,3,1,309506578178,0,1,3,605574186,15,4,1,309304720116,-1273347247824,2,11,807432248,7,807432248,21,3,1,309506578178,-6366736239119,1,5,605574186,23,4,1,309304720116,-3183368119560,2,21,807432248,7,807432248,31,5,1,309102862054,-2122245413040,2]) ++ ([23,1009290310,15,1009290310,47,5,1,309102862054,-1273347247824,1,15,1009290310,63,6,1,308901003992,-1819067496892,2,47,1211148372,31,1211148372,95,6,1,308901003992,-2122245413040,1,31,3084237157003,127,7,1,368833910174,-1937702333645,2,95,-419530343274,63,-419530343274,255,8,1,66554965426,-1937702333645,1,127,2418231557984] ++ [383,8,1,302278944748,-1937702333645,1,127,532439723408,511,9,1,0,-1937702333645,2,383,2720510502732,255,598994688834]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,383,511],18,511,-1780236032759,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,310112152364,0,2601934922846,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255,383,511]⟩] [⟨1,309910294302,0,2601733064784,[(0, 201858062)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255,383,511]⟩]) (HAppend.hAppend [⟨2,309910294302,0,2601733064784,[(0, 201858062)],[2,3,7,11,15,23,31,47,63,95,127,255,383,511]⟩] [⟨3,309708436240,0,2601329348660,[(2, 403716124),(1, 403716124)],[3,7,11,15,23,31,47,63,95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,309708436240,-6366736239119,2601329348660,[(1, 403716124)],[5,7,15,21,23,31,47,63,95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,309506578178,-2122245413040,2600723774474,[(5, 605574186),(3, 605574186)],[7,15,23,31,47,63,95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,309506578178,0,2600723774474,[(3, 605574186)],[11,15,31,47,63,95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,309304720116,-1273347247824,2599916342226,[(11, 807432248),(7, 807432248)],[15,31,47,63,95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,309506578178,-6366736239119,2600723774474,[(5, 605574186)],[21,23,31,63,95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,309304720116,-3183368119560,2599916342226,[(21, 807432248),(7, 807432248)],[23,31,63,95,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,309102862054,-2122245413040,2598907051916,[(23, 1009290310),(15, 1009290310)],[31,63,95,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,309102862054,-1273347247824,2598907051916,[(15, 1009290310)],[47,63,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,308901003992,-1819067496892,2597695903544,[(47, 1211148372),(31, 1211148372)],[63,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,308901003992,-2122245413040,2597695903544,[(31, 3084237157003)],[95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,368833910174,-1937702333645,3017226246818,[(95, -419530343274),(63, -419530343274)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,66554965426,-1937702333645,598994688834,[(127, 2418231557984)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,302278944748,-1937702333645,2720510502732,[(127, 532439723408)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-1937702333645,0,[(383, 2720510502732),(255, 598994688834)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,255,383]⟩
def initial : Sparse.Cells := [(17, 46, 9579961276096),(16, 23, -55070935162585),(15, 23, -11697722967337),(14, 23, -67317048800969),(13, 9, -7336947760794),(12, 14, -50330903144886),(11, 5, -15252777048265),(10, 9, -35095082173821),(9, 4, -19846342286796),(8, 1, -8145761123506),(7, 5, -15257823499815),(6, 2, -3558049768774),(5, 3, -11703810892281),(4, 1, -8146366697692),(3, 2, -3559260917146),(2, 1, -1780034174697),(1, 1, -1780034174697),(0, 1, -1780236032759)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def batchB001 : List Choice := [⟨5,145,[]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,24,[]⟩,⟨23,8,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 3388011409476036931900498440303872044923493090336134198576831818574972805368690675703696045515783123081928184157676091083315573546878432102540900961288575403743820501677099815702330471208903246660815364033598113050345096576503801514168539757131438829923398902746223650340260477901481852858116338626152066879127253841833388399307119929537018940441356150329000383352163891092029215317229624852422256172802074941635966269155630896136209)] 8 9523759934648570464974853)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 11, 166538520561691977031127582942409629116716150823092902174289217500871107611201982495622842580944683614665173882874472360925434126939514758342536726621922477025457395757463426916311644957330608110487165739382352973315798990421527363371539166985563672087430964629704271633146503444758660904092542419396742680403800102365241974478412902197378073138203360523760154596502970385)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 13, 3388011409476036931900498440303872044923493090336134198576831818574972805368690675703696045515783123081928184157676091083315573546878432102540900961288575403743820501677099815702330471208903246660815364033598113050345096576503801514168539757131438829923398902746223650340260477901481852858116338626152066879127253841833388399307119929537018940441356150329000383352163891092029215317229624852422256172802074941635966269155630896136209)] 6 2270641311323301903)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 145 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 49 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09587

namespace NOTTKernel.R09587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09587
