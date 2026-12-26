import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,45],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001260375816,[],[[289136712785500000,0,1,2],[685521982672700000,0,2,3],[2535705923950000000,1,7],[1575469770000000,1,0],[1575469770000000,1,1],[1575469770000000,1,2],[1575469770000000,1,3],[1575469770000000,1,4],[1575469770000000,1,5],[1575469770000000,1,6]]⟩
def wire : List Int := (([8,6,-5631767984140,22,0,0,0,254673421234,0,0,1,1,0,254515874257,0,1,0,157546977,2,1,1,254515874257,0,1,0,157546977,3,2,1,254358327280,0,2,2,315093954,1,315093954,5,2,1,254358327280,0,1,1,2891682221809,7,3,1,254200780303] ++ [0,2,5,472640931,3,472640931,9,2,1,254358327280,0,1,1,6855534920681,11,3,1,254200780303,0,2,9,472640931,3,6855692467658,13,3,1,254200780303,0,2,9,2891839768786,5,472640931,15,4,1,254043233326,0,3,13,630187908,11,630187908,7,630187908,23,4]) ++ ([1,254043233326,0,1,7,630187908,31,5,1,253885686349,0,2,23,787734885,15,787734885,45,4,1,254043233326,0,1,13,630187908,47,5,1,253885686349,0,2,45,787734885,15,787734885,63,6,1,253728139372,0,2,47,945281862,31,945281862,87,5,1,253885686349] ++ ([0,1,23,787734885,95,6,1,253728139372,0,2,87,945281862,31,945281862,127,7,1,253570592395,0,2,95,1102828839,63,1102828839,173,5,1,472640931,0,1,45,1267852961975,175,6,1,315093954,0,2,173,945281862,47,1521423554370,191,7,1,157546977,0,2] ++ [175,1102828839,63,1774994146765,255,8,1,0,0,2,191,1260375816,127,2028564739160])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,173,175,191,255],22,255,-5631767984140,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,254673421234,0,1526149963680,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,173,175,191,255]⟩] [⟨1,254515874257,0,1525992416703,[(0, 157546977)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,173,175,191,255]⟩]) (HAppend.hAppend [⟨2,254515874257,0,1525992416703,[(0, 157546977)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,254358327280,0,1525677322749,[(2, 315093954),(1, 315093954)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,254358327280,0,1272264277331,[(1, 2891682221809)],[5,7,13,15,23,31,45,47,63,87,95,127,173,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,254200780303,0,1525204681818,[(5, 472640931),(3, 472640931)],[7,15,23,31,47,63,87,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,254358327280,0,1525677322749,[(1, 6855534920681)],[9,11,13,15,31,45,47,63,95,127,173,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,254200780303,0,1525204681818,[(9, 472640931),(3, 6855692467658)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,254200780303,0,1271791636400,[(9, 2891839768786),(5, 472640931)],[13,15,31,45,47,63,95,127,173,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,254043233326,0,1524574493910,[(13, 630187908),(11, 630187908),(7, 630187908)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,254043233326,0,1777987539328,[(7, 630187908)],[23,31,63,87,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,253885686349,0,1777199804443,[(23, 787734885),(15, 787734885)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,254043233326,0,1271161448492,[(13, 630187908)],[45,47,63,127,173,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,253885686349,0,1523786759025,[(45, 787734885),(15, 787734885)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,253728139372,0,1776254522581,[(47, 945281862),(31, 945281862)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,253885686349,0,2030612849861,[(23, 787734885)],[87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,253728139372,0,2029667567999,[(87, 945281862),(31, 945281862)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,253570592395,0,2028564739160,[(95, 1102828839),(63, 1102828839)],[127,255]⟩]) (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨18,472640931,0,3308486517,[(45, 1267852961975)],[173,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,315093954,0,2363204655,[(173, 945281862),(47, 1521423554370)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,157546977,0,1260375816,[(175, 1102828839),(63, 1774994146765)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 1260375816),(127, 2028564739160)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,173,175,191]⟩
def initial : Sparse.Cells := [(21, 68, 22058904634928),(20, 33, 18378032232419),(19, 12, 11568288063131),(18, 2, 3913274977647),(17, 35, -67360485870019),(16, 14, -36920718020539),(15, 3, -13996847210600),(14, 21, -30478366858845),(13, 10, -7561113021940),(12, 2, 1377569053697),(11, 11, -22937104756007),(10, 3, -13999210415255),(9, 8, -8946559424487),(8, 2, 1376308677881),(7, 3, 3673191373347),(6, 1, 1223924483518),(5, 3, -14001100978979),(4, 1, -2739928215354),(3, 2, -11262590686418),(2, 1, -5631610437163),(1, 1, -5631610437163),(0, 1, -5631767984140)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [109,110,111,112,142,161,162,182,192]
def hB000P00000_3 : List Nat := [193,194,219]
def batchB000 : List Choice := [⟨2,225,(HAppend.hAppend [] (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨3,79,[30,31,62]⟩]
def batchB002 : List Choice := [⟨5,32,[]⟩]
def batchB003 : List Choice := [⟨7,77,[1,2,3,33,52,53,71]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,26,[1,2,20]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,7,[1]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 15668256302210895249990380729348513731443999785406705057307329372276132291697130426001368167193798760144859536292689110934437858717152126284512227553712866807296015061587673526743604760705446050142791792194267354315780047806982514366528235183250455117547878916682339542865955945333278850452757629404834911369968475868313328537585738357825863100451185840843690247560005036675308454515894413124363341138684384628177304271678511938802962917289830571746552977019576519093306034380062390615657786826727445)] 9 29414225289541282069859014658)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 114953069462593329352801291908182838661077888285885440371486663128968109260643957981030916909810306517143991806704650568406270409640785296682675997129128418007370097289334621352752785724880020327792828459663081529641521698824906517373374050766118252665799503416698454906304289440964208046629505915658153288432011548209075669929141335880513345974761239306848449230260781732195469405105421978312961374685909727493155240596283150093447016538785831802429028348029300261488500757)] 6 3424266503371913227),(Sparse.frame 127 [(1125899906842624, 15, 15668256302210895249990380729348513731443999785406705057307329372276132291697130426001368167193798760144859536292689110934437858717152126284512227553712866807296015061587673526743604760705446050142791792194267354315780047806982514366528235183250455117547878916682339542865955945333278850452757629404834911369968475868313328537585738357825863100451185840843690247560005036675308454515894413124363341138684384628177304271678511938802962917289830571746552977019576519093306034380062390615657786826727445)] 7 7012897798905678288903)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 8, 4842605976998774299442902843804334909717773211523638877949029590480382266409834760083439993786481949917187088164730828008766708830169291092674015886993335749183074709264902421401444353525589195652087145600259216130394766846331283718786319342445352873329503202721502265365)] 6 4577329226671257623),(Sparse.frame 127 [(1125899906842624, 15, 15668256302210895249990380729348513731443999785406705057307329372276132291697130426001368167193798760144859536292689110934437858717152126284512227553712866807296015061587673526743604760705446050142791792194267354315780047806982514366528235183250455117547878916682339542865955945333278850452757629404834911369968475868313328537585738357825863100451185840843690247560005036675308454515894413124363341138684384628177304271678511938802962917289830571746552977019576519093306034380062390615657786826727445)] 3 398637087)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 225 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R06317

namespace NOTTKernel.R06317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,45],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06317
