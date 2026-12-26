import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000150081760,[],[[888103568156500000,0,0,1],[33644297986400000,0,4,5],[48307134479600000,0,6,7],[14972499688750000000,25,7,20,173],[187602200000000,1,0],[187602200000000,1,1],[187602200000000,1,2],[187602200000000,1,3],[187602200000000,1,4],[187602200000000,1,5],[187602200000000,1,6],[187602200000000,1,7]]⟩
def wire : List Int := (([8,1,-5828195472345,21,0,0,0,299600075535,0,0,1,1,1,299581315315,0,1,0,18760220,2,1,1,299581315315,0,1,0,8881054441785,3,2,1,299562555095,0,2,2,37520440,1,37520440,5,2,1,299562555095,0,1,1,37520440,7,3,1,299543794875] ++ [0,2,5,56280660,3,56280660,11,3,1,299543794875,0,1,3,56280660,15,4,1,299525034655,0,2,11,75040880,7,75040880,21,3,1,299543794875,0,1,5,56280660,23,4,1,299525034655,0,2,21,75040880,7,75040880,31,5,1,299506274435,0,2]) ++ ([23,93801100,15,93801100,47,5,1,299506274435,0,1,15,336536780964,63,6,1,299487514215,0,2,47,112561320,31,112561320,79,5,1,299506274435,0,1,15,93801100,95,6,1,299487514215,0,2,79,112561320,31,112561320,111,6,1,299487514215,0,2,79,336555541184] ++ ([47,112561320,127,7,1,299468753995,0,3,111,131321540,95,131321540,63,131321540,175,6,1,37520440,0,1,47,2279883868766,191,7,1,18760220,0,2,175,131321540,63,2579352622761,239,7,1,18760220,0,2,175,131321540,111,2096281277965,255,8,1,0,0,3] ++ [239,150081760,191,150081760,127,2395750031960])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255],21,255,-5828195472345,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299600075535,0,2396275318120,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨1,299581315315,0,2396256557900,[(0, 18760220)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,299581315315,0,2396256557900,[(0, 8881054441785)],[2,3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] [⟨3,299562555095,0,2396219037460,[(2, 37520440),(1, 37520440)],[3,7,11,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,299562555095,0,2396219037460,[(1, 37520440)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,299543794875,0,2396162756800,[(5, 56280660),(3, 56280660)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,299543794875,0,2396162756800,[(3, 56280660)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,299525034655,0,2396087715920,[(11, 75040880),(7, 75040880)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,299543794875,0,2396162756800,[(5, 56280660)],[21,23,31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,299525034655,0,2396087715920,[(21, 75040880),(7, 75040880)],[23,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,299506274435,0,2395993914820,[(23, 93801100),(15, 93801100)],[31,63,95,127,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,299506274435,0,2096543921045,[(15, 336536780964)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,299487514215,0,2395881353500,[(47, 112561320),(31, 112561320)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,299506274435,0,2395993914820,[(15, 93801100)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,299487514215,0,2395881353500,[(79, 112561320),(31, 112561320)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,299487514215,0,2096431359725,[(79, 336555541184),(47, 112561320)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,299468753995,0,2395750031960,[(111, 131321540),(95, 131321540),(63, 131321540)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,37520440,0,281403300,[(47, 2279883868766)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,18760220,0,150081760,[(175, 131321540),(63, 2579352622761)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,18760220,0,150081760,[(175, 131321540),(111, 2096281277965)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 150081760),(191, 150081760),(127, 2395750031960)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(20, 72, 4565344041619),(19, 15, 3278162096055),(18, 19, 2313900786404),(17, 5, 1704135261055),(16, 38, -92070322835160),(15, 10, -19389442552350),(14, 14, -37184042700325),(13, 5, -11377498982095),(12, 14, -35501827801005),(11, 5, -9695284082775),(10, 9, -25808119576710),(9, 4, -14430995799015),(8, 1, -5828082911025),(7, 5, -11377967987595),(6, 2, -2775130140485),(5, 3, -8603213051510),(4, 1, -5828139191685),(3, 2, -2775242701805),(2, 1, 3052858969440),(1, 1, -5828176712125),(0, 1, -5828195472345)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [93]
def batchB000 : List Choice := [⟨1,118,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,48,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,22,[1]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def batchB014 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB014))⟩
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 19, 100580945810886778004540217205176457163868302968305100312792360735251520036218718107538025244845661470126279144744540410092557203932047118782845334660929331148553876342462750389932234962032936245396444047875509036146716697523465824836211911871067855191585007822054058009005371808862753596011043823722660192156807961143229413130808543289596173381015915263029477264572071551237219086776981186337134904781086161711768492676225236444474991598066465704147427486309228513307215170041105233171476507146733390297241101971222233729976816938632211046256555813584315287142047651369554254275251889534973587932227951494270406571949059123435499016529322856468)] 15 2901405520376326479530182035948511420405438748673)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 107943843887428109621872597819779618622327197258715804527745361076019021865662429840593189393387606052908014199032255666008590796510509780426063292780558130241178614725350981759127919947764485799256909895632213704002486546027259940179471978569238124059918279086454796308)] 3 398587935),(Sparse.frame 126 [(4503599627370496, 8, 61745339348357463652848030491812860572028265535750346371296970116959191538906411681284841075489370731486879813088636142514093778096607784561581061265233451538619528270137068851752798750545823080400751561078177527254671606036907059533912395569249843098734987171054028145819668)] 5 2235023935731735),(Sparse.frame 127 [(2251799813685248, 19, 100580945810886778004540217205176457163868302968305100312792360735251520036218718107538025244845661470126279144744540410092557203932047118782845334660929331148553876342462750389932234962032936245396444047875509036146716697523465824836211911871067855191585007822054058009005371808862753596011043823722660192156807961143229413130808543289596173381015915263029477264572071551237219086776981186337134904781086161711768492676225236444474991598066465704147427486309228513307215170041105233171476507146733390297241101971222233729976816938632211046256555813584315287142047651369554254275251889534973587932227951494270406571949059123435499016529322856468)] 8 19199891164877006051538967)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB014))
end NOTTKernel.R07148

namespace NOTTKernel.R07148
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07148
