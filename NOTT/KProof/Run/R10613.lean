import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003205452934,[],[[209545983702000000,0,5,6],[419091967404000000,0,6,7],[323632130384200000,0,7,8],[2386495925495000000,32,8,200,1849,9245,3],[3561614370000000,1,0],[3561614370000000,1,1],[3561614370000000,1,2],[3561614370000000,1,3],[3561614370000000,1,4],[3561614370000000,1,5],[3561614370000000,1,6],[3561614370000000,1,7],[3561614370000000,1,8]]⟩
def wire : List Int := (([9,7,-7610742918831,22,0,0,0,480504638032,0,0,1,1,0,480148476595,0,1,0,356161437,2,1,0,480148476595,0,1,0,356161437,3,2,1,479792315158,0,2,2,712322874,1,712322874,5,2,1,479792315158,0,1,1,712322874,7,3,1,479436153721] ++ [0,2,5,1068484311,3,1068484311,15,4,1,479079992284,0,1,7,1424645748,31,5,1,478723830847,0,1,15,1780807185,47,5,1,478723830847,0,1,15,1780807185,63,6,1,478367669410,0,2,47,2136968622,31,2136968622,95,6,1,478367669410,0,1,31,2097596805642]) ++ ([127,7,1,478011507973,0,2,95,2493130059,63,2493130059,143,5,1,478723830847,0,1,15,4192700481225,159,6,1,478367669410,0,2,143,2136968622,31,4193056642662,175,6,1,478367669410,0,2,143,2136968622,47,4193056642662,191,7,1,478011507973,0,3,175,2493130059,159,2493130059] ++ ([63,4193412804099,223,7,1,478011507973,0,2,159,2097952967079,95,2493130059,255,8,1,477655346536,0,3,223,2849291496,191,2849291496,127,2849291496,351,7,1,712322874,0,1,95,6579908729594,383,8,1,356161437,0,2,351,2849291496,127,7057564076130,479,8,1,356161437,0,2] ++ [351,2849291496,223,3821242772288,511,9,1,0,0,3,479,3205452933,383,3205452933,255,4298898118824])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511],22,511,-7610742918831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,480504638032,0,4311719930556,[],[0,1,2,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] [⟨1,480148476595,0,4311363769119,[(0, 356161437)],[1,3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,480148476595,0,4311363769119,[(0, 356161437)],[2,3,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨3,479792315158,0,4310651446245,[(2, 712322874),(1, 712322874)],[3,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,479792315158,0,4310651446245,[(1, 712322874)],[5,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,479436153721,0,4309582961934,[(5, 1068484311),(3, 1068484311)],[7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,479079992284,0,4308158316186,[(7, 1424645748)],[15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,478723830847,0,4306377509001,[(15, 1780807185)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,478723830847,0,4306377509001,[(15, 1780807185)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,478367669410,0,4304240540379,[(47, 2136968622),(31, 2136968622)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,478367669410,0,3826941355280,[(31, 2097596805642)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,478011507973,0,4301747410320,[(95, 2493130059),(63, 2493130059)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,478723830847,0,4306377509001,[(15, 4192700481225)],[143,159,175,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,478367669410,0,4304240540379,[(143, 2136968622),(31, 4193056642662)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,478367669410,0,4304240540379,[(143, 2136968622),(47, 4193056642662)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,478011507973,0,4301747410320,[(175, 2493130059),(159, 2493130059),(63, 4193412804099)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,478011507973,0,3824448225221,[(159, 2097952967079),(95, 2493130059)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,477655346536,0,4298898118824,[(223, 2849291496),(191, 2849291496),(127, 2849291496)],[255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨18,712322874,0,6054744429,[(95, 6579908729594)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,356161437,0,3205452933,[(351, 2849291496),(127, 7057564076130)],[383,511]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,356161437,0,3205452933,[(351, 2849291496),(223, 3821242772288)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 3205452933),(383, 3205452933),(255, 4298898118824)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(21, 60, 24875850039960),(20, 12, 13213770929025),(19, 12, 4622385597243),(18, 3, 3216315113880),(17, 36, -147797569634364),(16, 9, -24402277009935),(15, 18, -61377313041990),(14, 6, -20474063127684),(13, 6, -20474063127684),(12, 3, -10243442469708),(11, 9, -62120554076295),(10, 3, -16523411074902),(9, 6, -45619581171924),(8, 3, -22816201491828),(7, 3, -22816201491828),(6, 3, -22821543913383),(5, 3, -22825817850627),(4, 1, -7609674434520),(3, 2, -15219348869040),(2, 1, -7610386757394),(1, 1, -7610386757394),(0, 1, -7610742918831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,99,[]⟩]
def batchB001 : List Choice := [⟨5,95,[]⟩]
def batchB002 : List Choice := [⟨7,56,[]⟩,⟨15,24,[]⟩,⟨31,10,[]⟩]
def batchB005 : List Choice := [⟨47,8,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 24981800887836552161859104029655679549846184779176984199554065699618614190258558214248535384068496680476615589751736916435535324491286077376378460117791766183051791978391567853446897376675237654584462327732493406407184794274022999308724346121709099123197129769470748219320128111133938427371908802790155912658891156415749547371383151531981284655593968499140714902760275249175688540317089317269752750430086232261369865989553619278193085137267736604698234126267188035873094028610623175605609858173435475416529877360734036104957983129020236103945493113554530844943687752224931507791252117387242508596780508724903957)] 8 19198709419771559067793411)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 6, 14919598237806790545318318883433731996775671668920663520220983993870477197668657567201220088639178053020094180429572576249129058772423810158655017413910954071200459622307327952525688394649506061668974613)] 1 127),(Sparse.frame 127 [(2251799813685248, 18, 24981800887836552161859104029655679549846184779176984199554065699618614190258558214248535384068496680476615589751736916435535324491286077376378460117791766183051791978391567853446897376675237654584462327732493406407184794274022999308724346121709099123197129769470748219320128111133938427371908802790155912658891156415749547371383151531981284655593968499140714902760275249175688540317089317269752750430086232261369865989553619278193085137267736604698234126267188035873094028610623175605609858173435475416529877360734036104957983129020236103945493113554530844943687752224931507791252117387242508596780508724903957)] 2 260191)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R10613

namespace NOTTKernel.R10613
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10613
