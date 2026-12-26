import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003485364211,[],[[239043335952100000,0,2,3],[345297467723900000,0,3,4],[373467132262800000,0,4,5],[2109603203060000,7,2,3],[10548016015300000000,25,6,20,157],[4979091730000000,1,0],[4979091730000000,1,1],[4979091730000000,1,2],[4979091730000000,1,3],[4979091730000000,1,4],[4979091730000000,1,5],[4979091730000000,1,6]]⟩
def wire : List Int := (([7,4,-4800643728095,20,0,0,0,214445684516,0,0,1,1,1,266381962956,0,1,0,-51936278440,2,1,1,213947775343,0,1,0,497909173,3,2,1,265884053783,0,2,2,-103872556880,1,995818346,5,2,1,2489545865,0,1,1,527784834182,7,3,1,1991636692] ++ [0,2,5,1493727519,3,791677251273,9,2,1,476844374089,0,1,1,1969508537255,11,3,1,476346464916,0,2,9,1493727519,3,1759046126122,13,3,1,212951956998,0,2,9,791677251273,5,-631387233399,15,4,1,212454047825,0,3,13,1991636692,11,1055569668364,7,-841849644532,19,3]) ++ ([1,265386144610,0,1,3,3454468404758,23,4,1,1493727519,0,2,19,1055569668364,7,3454966313931,27,4,1,475848555743,0,2,19,1548583714989,11,1991636692,31,5,1,211956138652,0,3,27,1319462085455,23,-1052312055665,15,2489545865,39,4,1,1493727519,0,1,7,3736662959320,47,5] ++ [1,211956138652,0,2,39,-1052312055665,15,3737160868493,55,5,1,995818346,0,2,39,3455464223104,23,2489545865,63,6,1,211458229479,0,3,55,-1262774466798,47,2987455038,31,2987455038,111,6,1,497909173,0,1,47,1268749376874,127,7,1,0,0,2,111,3485364211,63,1480207606353]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127],20,127,-4800643728095,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,214445684516,0,1121177245985,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩] [⟨1,266381962956,0,1173113524425,[(0, -51936278440)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,213947775343,0,1331639657117,[(0, 497909173)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] [⟨3,265884053783,0,1435512213997,[(2, -103872556880),(1, 995818346)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2489545865,0,645328690243,[(1, 527784834182)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1991636692,0,643834962724,[(5, 1493727519),(3, 791677251273)],[7,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,476844374089,0,2279353495221,[(1, 1969508537255)],[9,11,13,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,476346464916,0,2541254275620,[(9, 1493727519),(3, 1759046126122)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,212951956998,0,1487676243948,[(9, 791677251273),(5, -631387233399)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,212454047825,0,1485684607256,[(13, 1991636692),(11, 1055569668364),(7, -841849644532)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,265386144610,0,1275492353784,[(3, 3454468404758)],[19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,1493727519,0,219922685420,[(19, 1055569668364),(7, 3454966313931)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,475848555743,0,2802657146846,[(19, 1548583714989),(11, 1991636692)],[27,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,211956138652,0,1483195061391,[(27, 1319462085455),(23, -1052312055665),(15, 2489545865)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,1493727519,0,219922685420,[(7, 3736662959320)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,211956138652,0,1272234741085,[(39, -1052312055665),(15, 3737160868493)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,995818346,0,217433139555,[(39, 3455464223104),(23, 2489545865)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,211458229479,0,1480207606353,[(55, -1262774466798),(47, 2987455038),(31, 2987455038)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨18,497909173,0,3485364211,[(47, 1268749376874)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 3485364211),(63, 1480207606353)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(19, 48, 21459052691769),(18, 11, 11393962459578),(17, 37, -44740930209191),(16, 8, 6227102788085),(15, 11, -2562280686036),(14, 3, -1285560628319),(13, 18, -38390192772958),(12, 5, -8862611467929),(11, 5, -2866176982233),(10, 2, -2846665754475),(9, 8, -28017070838666),(8, 2, -7047576623759),(7, 3, -9119088053508),(6, 1, -2883071469280),(5, 3, -12495549506279),(4, 1, -4324795172353),(3, 2, -9755602563991),(2, 1, -4800145818922),(1, 1, -4852580006535),(0, 1, -4800643728095)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,146,[]⟩]
def batchB001 : List Choice := [⟨2,56,[]⟩,⟨3,35,[]⟩]
def batchB003 : List Choice := [⟨5,78,[]⟩]
def batchB004 : List Choice := [⟨7,24,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨19,7,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 18, 6805570003508513265570354325771165058639805675124957818235297392978812250921169571527809450578849483117083513986610967423622506362286695030941437433594796831353775109639462119932402166248446223962687131129349021012897947215308491007867823335169233893213258933341212271860181390314555743412791856014222116840836094082497652973271748864541919568844019974989867942554334907797145999762847450627842875315625427802414993115444827706199344076527456393976541494161042347899166502923167956728335043699586008116518847634316521548682496887947375779501887752168240580197298359886773530269895064031251)] 13 212418644156991925480859066273948458031105)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 10, 51598304541480726957060905259466150571970754830322745985428009963631942463402985449370486571821966775305558643048375695718449810494735359562506265711020358666903324289580860576134337680144191068592699418630612014695865426551722342908385951067401272599194031999633689476541319297925170434675411725183437253603273087661309756063863959571)] 3 163641367),(Sparse.frame 126 [(1125899906842624, 12, 829152785869668153507736905620831289012185996525041716944578886851947639722278213287889268760872176732603185727759227755262093241372879933573035546957009031348943333417927243976720430696414540129482153534558850709736002614723656068134042222212200110758973871413830843955996923665127847436584214648410497940318459753795707201678243645830638116271917324865831782152530805426894490900723113246298131)] 5 686361640204301),(Sparse.frame 127 [(562949953421312, 18, 6805570003508513265570354325771165058639805675124957818235297392978812250921169571527809450578849483117083513986610967423622506362286695030941437433594796831353775109639462119932402166248446223962687131129349021012897947215308491007867823335169233893213258933341212271860181390314555743412791856014222116840836094082497652973271748864541919568844019974989867942554334907797145999762847450627842875315625427802414993115444827706199344076527456393976541494161042347899166502923167956728335043699586008116518847634316521548682496887947375779501887752168240580197298359886773530269895064031251)] 10 24728784821577361491608790386695)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 146 :=
  Sparse.segment view sB000P00000_1 96 [] [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R00689

namespace NOTTKernel.R00689
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00689
