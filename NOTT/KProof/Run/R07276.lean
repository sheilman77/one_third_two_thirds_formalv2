import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001247684094,[],[[857418969599200000,0,0,1],[20414737371400000,0,5,6],[94635860797400000,0,7,8],[13765216116000000000,26,8,20,177],[1386315660000000,1,0],[1386315660000000,1,1],[1386315660000000,1,2],[1386315660000000,1,3],[1386315660000000,1,4],[1386315660000000,1,5],[1386315660000000,1,6],[1386315660000000,1,7],[1386315660000000,1,8]]⟩
def wire : List Int := (([9,1,-5689509481013,20,0,0,0,276552006414,0,0,1,1,1,276413374848,0,1,0,138631566,2,1,1,276413374848,0,1,0,8574328327558,3,2,1,276274743282,0,2,2,277263132,1,277263132,5,2,1,276274743282,0,1,1,277263132,7,3,1,276136111716] ++ [0,2,5,415894698,3,415894698,11,3,1,276136111716,0,1,3,415894698,15,4,1,275997480150,0,2,11,554526264,7,554526264,21,3,1,276136111716,0,1,5,415894698,23,4,1,275997480150,0,2,21,554526264,7,554526264,31,5,1,275858848584,0,2]) ++ ([23,693157830,15,693157830,47,5,1,275858848584,0,1,15,693157830,63,6,1,275720217018,0,2,47,831789396,31,831789396,95,6,1,275720217018,0,1,31,204979163110,127,7,1,275581585452,0,2,95,970420962,63,970420962,191,7,1,275581585452,0,1,63,970420962] ++ [255,8,1,275442953886,0,2,191,1109052528,127,1109052528,351,7,1,277263132,0,1,95,2874459285176,383,8,1,138631566,0,2,351,1109052528,127,3149902239062,511,9,1,0,0,2,383,1247684094,255,2478986584974]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,351,383,511],20,511,-5689509481013,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,276552006414,0,2483977321350,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨1,276413374848,0,2483838689784,[(0, 138631566)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,276413374848,0,2483838689784,[(0, 8574328327558)],[2,3,7,11,15,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨3,276274743282,0,2483561426652,[(2, 277263132),(1, 277263132)],[3,7,11,15,23,31,47,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,276274743282,0,2483561426652,[(1, 277263132)],[5,7,15,21,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,276136111716,0,2483145531954,[(5, 415894698),(3, 415894698)],[7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,276136111716,0,2483145531954,[(3, 415894698)],[11,15,31,47,63,95,127,191,255,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,275997480150,0,2482591005690,[(11, 554526264),(7, 554526264)],[15,31,47,63,95,127,191,255,351,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,276136111716,0,2483145531954,[(5, 415894698)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,275997480150,0,2482591005690,[(21, 554526264),(7, 554526264)],[23,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,275858848584,0,2481897847860,[(23, 693157830),(15, 693157830)],[31,63,95,127,191,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,275858848584,0,2481897847860,[(15, 693157830)],[47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,275720217018,0,2481066058464,[(47, 831789396),(31, 831789396)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,275720217018,0,2481066058464,[(31, 204979163110)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,275581585452,0,2480095637502,[(95, 970420962),(63, 970420962)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,275581585452,0,2480095637502,[(63, 970420962)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,275442953886,0,2478986584974,[(191, 1109052528),(127, 1109052528)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,277263132,0,2356736622,[(95, 2874459285176)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,138631566,0,1247684094,[(351, 1109052528),(127, 3149902239062)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 1247684094),(255, 2478986584974)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(19, 69, 9106811017387),(18, 32, 14369782622588),(17, 9, 2250645054843),(16, 37, -97025401140247),(15, 14, -36727840680350),(14, 23, -60338595403433),(13, 9, -23619488511741),(12, 14, -36741426573818),(11, 5, -11288770645631),(10, 9, -25464300979731),(9, 4, -14178302965420),(8, 1, -5688677691617),(7, 5, -11292236434781),(6, 2, -2803165687242),(5, 3, -8491843378859),(4, 1, -5689093586315),(3, 2, -2803997476638),(2, 1, 2884818846545),(1, 1, -5689370849447),(0, 1, -5689509481013)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,110,[]⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,47,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,14,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 9483005720215986218026840096700176619743894120753492415456699221029093100012167617275712019362673756278081538762054755504373466674209645684123309484918047090704354119156679919299180142904445335783313260113790924137201497345069302142568452987381001356840475569409373450467186063836318364163245718762429941125653140034264355480406697984250273277832188376228832458102311561934928858464632392145476364602634761518554180072857150241432429848024999173032284180893324534696079568286170347035436104226262458427012029358819176403835365532251788105384960155205882433638979035786345529439964161938564210866543691288629267)] 15 5825300999113180700248823731292704225171838343169)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 11, 233700260253606866891301001076482764438417262838800733699944298601913542978653513370131057455493170184430395064908375153436920733150344719784890868003541071861863852184171462943434314158866187644302302264218630643677391693997617778617135379346716721613748823608960040921301020860219328829608431149769790687824068508450445110128175156957805319688137050476116446951060999110430739)] 3 801306687),(Sparse.frame 127 [(2251799813685248, 18, 9483005720215986218026840096700176619743894120753492415456699221029093100012167617275712019362673756278081538762054755504373466674209645684123309484918047090704354119156679919299180142904445335783313260113790924137201497345069302142568452987381001356840475569409373450467186063836318364163245718762429941125653140034264355480406697984250273277832188376228832458102311561934928858464632392145476364602634761518554180072857150241432429848024999173032284180893324534696079568286170347035436104226262458427012029358819176403835365532251788105384960155205882433638979035786345529439964161938564210866543691288629267)] 8 38548608390017639486912535)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 110 :=
  Sparse.segment view sB000P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07276

namespace NOTTKernel.R07276
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07276
