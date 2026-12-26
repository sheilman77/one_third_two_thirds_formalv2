import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨49896000000000,499025979085654944,[1,1,1,2,1,3,3,3,6,3,9,3,9,6,24,9,33,9,42],[[4276807981908739200000,0,4,5],[7396950425989370400000,0,6,7],[151360941623522400000,2,1,2],[4000253457216139200000,31],[95861929695479640000000,32,8,200,1849,9245,3],[73310095172160000000,1,0],[73310095172160000000,1,1],[73310095172160000000,1,2],[73310095172160000000,1,3],[73310095172160000000,1,4],[73310095172160000000,1,5],[73310095172160000000,1,6],[73310095172160000000,1,7],[73310095172160000000,1,8],[1,34,3,1,180011405574726264000000000],[1,34,5,1,360022811149452528000000000]]⟩
def wire : List Int := (([9,7,-4143480995482,19,0,0,0,385569284607,0,0,1,1,0,385422358811,0,1,0,146925796,2,1,0,324751787373,0,1,0,60817497234,3,2,1,324604861577,-3607732194459,2,2,293851592,1,121634994468,5,2,1,445946004453,-7215464388918,1,1,-121047291284,7,3,1,385128507219] ++ [0,2,5,182452491702,3,-181570936926,15,4,1,384981581423,0,1,7,587703184,23,4,1,384981581423,0,1,7,587703184,31,5,1,384834655627,0,2,23,734628980,15,734628980,47,5,1,384834655627,0,1,15,857879085832,63,6,1,384687729831,0,2,47,881554776]) ++ ([31,881554776,79,5,1,384834655627,0,1,15,734628980,95,6,1,384687729831,0,2,79,881554776,31,881554776,111,6,1,384687729831,0,2,79,858026011628,47,881554776,127,7,1,384540804035,0,3,111,1028480572,95,1028480572,63,1028480572,191,7,1,384540804035,0,1] ++ [63,1483502110921,255,8,1,384393878239,0,2,191,1175406368,127,1175406368,447,8,1,146925796,0,1,191,3075151025912,511,9,1,0,0,2,447,1322332164,255,3459544904151]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511],19,511,-4143480995482,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,385569284607,0,3343493089931,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,385422358811,0,3404016735573,[(0, 146925796)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,324751787373,0,3282675592697,[(0, 60817497234)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,324604861577,-3607732194459,3282381741105,[(2, 293851592),(1, 121634994468)],[3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,445946004453,-7215464388918,3646405169733,[(1, -121047291284)],[5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,385128507219,0,3463952678031,[(5, 182452491702),(3, -181570936926)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,384981581423,0,3463364974847,[(7, 587703184)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,384981581423,0,3463364974847,[(7, 587703184)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,384834655627,0,3462630345867,[(23, 734628980),(15, 734628980)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,384834655627,0,3462630345867,[(15, 857879085832)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,384687729831,0,3461748791091,[(47, 881554776),(31, 881554776)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,384834655627,0,3462630345867,[(15, 734628980)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,384687729831,0,3461748791091,[(79, 881554776),(31, 881554776)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,384687729831,0,3461748791091,[(79, 858026011628),(47, 881554776)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,384540804035,0,3460720310519,[(111, 1028480572),(95, 1028480572),(63, 1028480572)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,384540804035,0,3076473358076,[(63, 1483502110921)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,384393878239,0,3459544904151,[(191, 1175406368),(127, 1175406368)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,146925796,0,1322332164,[(191, 3075151025912)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 1322332164),(255, 3459544904151)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 42, 5881529594461),(17, 9, 5971728189531),(16, 33, -114267081421529),(15, 9, -21704631043677),(14, 24, -92601238787996),(13, 6, -19942188867236),(12, 9, -37627583412522),(11, 3, -12545172468502),(10, 9, -35056150041966),(9, 3, -9973739097946),(8, 6, -25090344937004),(7, 3, -12547376355442),(6, 3, -12547376355442),(5, 3, -12549139464994),(4, 1, -11479845749888),(3, 2, -15319533110792),(2, 1, -4082663498248),(1, 1, -4143334069686),(0, 1, -4143480995482)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,82,[]⟩]
def batchB001 : List Choice := [⟨5,118,[]⟩]
def batchB002 : List Choice := [⟨7,10,[]⟩,⟨15,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 15, 17261236416807496345799933782443103690340206656674315410120902294030917784154375721477081896954745374615491065656596149655588391521191331303468337135657020622879817189185918483152131481641186958930432385279845654473163064274214716547218528123844422061088315858030247912991501342005910343120429367570507236664705915928374020224965179400386778584686001878341508635020615709609518499895777131227624781480326069598366687884672735842487602483035926615318450610236549940981257378603156885784522557918989328024027154)] 11 164925809279812169707507907532175365)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 12, 31579280409657574730281785149502080523833697266557331227394517631564753087680831382154572803060916181294337278548476176025293150213030760464726815183420804947785044838123171553918681090928935099048551199353759142873578587500083995634550114285079799632980277159718792035741612572723449535804482762700481620496998981066479845770822122563757381489930563859808515441663872144810362607555958957414091277686848504668178)] 5 2235161509001279),(Sparse.frame 127 [(2251799813685248, 15, 17261236416807496345799933782443103690340206656674315410120902294030917784154375721477081896954745374615491065656596149655588391521191331303468337135657020622879817189185918483152131481641186958930432385279845654473163064274214716547218528123844422061088315858030247912991501342005910343120429367570507236664705915928374020224965179400386778584686001878341508635020615709609518499895777131227624781480326069598366687884672735842487602483035926615318450610236549940981257378603156885784522557918989328024027154)] 8 19199891164877006051538967)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10328

namespace NOTTKernel.R10328
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10328
