import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002138308767,[],[[155475328163800000,0,3,4],[489338621453600000,0,4,5],[327145046405000000,0,5,6],[2807155124570000000,1,6],[3054726810000000,1,0],[3054726810000000,1,1],[3054726810000000,1,2],[3054726810000000,1,3],[3054726810000000,1,4],[3054726810000000,1,5]]⟩
def wire : List Int := (([7,3,-5599116447248,22,0,0,0,282548348543,0,0,1,1,1,282242875862,0,1,0,305472681,2,1,1,282242875862,0,1,0,305472681,3,2,1,281937403181,0,2,2,610945362,1,610945362,5,2,1,281937403181,0,1,1,610945362,7,3,1,281631930500] ++ [0,2,5,916418043,3,916418043,11,3,1,281631930500,0,1,3,916418043,15,4,1,281326457819,0,2,11,1221890724,7,1221890724,21,3,1,281631930500,0,1,5,1555669699681,23,4,1,281326457819,0,2,21,1221890724,7,1555975172362,31,5,1,281020985138,0,2]) ++ ([23,1527363405,15,1527363405,33,2,1,281937403181,0,1,1,4893997159898,35,3,1,281631930500,0,2,33,916418043,3,4894302632579,37,3,1,281631930500,0,2,33,916418043,5,4894302632579,39,4,1,281326457819,0,3,37,1221890724,35,1221890724,7,4894608105260,43,4,1,281326457819] ++ ([0,2,35,1221890724,11,4894608105260,47,5,1,281020985138,0,3,43,1527363405,39,1527363405,15,4894913577941,53,4,1,281326457819,0,2,37,1555975172362,21,1221890724,55,5,1,281020985138,0,3,53,1527363405,39,1556280645043,23,1527363405,63,6,1,280715512457,0,3,55,1832836086] ++ [47,1832836086,31,1832836086,95,6,1,305472681,0,1,31,4955743538792,127,7,1,0,0,2,95,2138308767,63,1965008587199])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,95,127],22,127,-5599116447248,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,282548348543,0,1971423513500,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,95,127]⟩] [⟨1,282242875862,0,1971118040819,[(0, 305472681)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,282242875862,0,1971118040819,[(0, 305472681)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127]⟩] (HAppend.hAppend [⟨3,281937403181,0,1970507095457,[(2, 610945362),(1, 610945362)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,281937403181,0,1970507095457,[(1, 610945362)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,281631930500,0,1969590677414,[(5, 916418043),(3, 916418043)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,281631930500,0,1969590677414,[(3, 916418043)],[11,15,31,43,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,281326457819,0,1968368786690,[(11, 1221890724),(7, 1221890724)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,281631930500,0,1969590677414,[(5, 1555669699681)],[21,23,31,53,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,281326457819,0,1968368786690,[(21, 1221890724),(7, 1555975172362)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,281020985138,0,1966841423285,[(23, 1527363405),(15, 1527363405)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,281937403181,0,1970507095457,[(1, 4893997159898)],[33,35,37,39,43,47,53,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,281631930500,0,1969590677414,[(33, 916418043),(3, 4894302632579)],[35,39,43,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,281631930500,0,1969590677414,[(33, 916418043),(5, 4894302632579)],[37,39,47,53,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,281326457819,0,1968368786690,[(37, 1221890724),(35, 1221890724),(7, 4894608105260)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,281326457819,0,1968368786690,[(35, 1221890724),(11, 4894608105260)],[43,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,281020985138,0,1966841423285,[(43, 1527363405),(39, 1527363405),(15, 4894913577941)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,281326457819,0,1968368786690,[(37, 1555975172362),(21, 1221890724)],[53,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,281020985138,0,1966841423285,[(53, 1527363405),(39, 1556280645043),(23, 1527363405)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,280715512457,0,1965008587199,[(55, 1832836086),(47, 1832836086),(31, 1832836086)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,305472681,0,2138308767,[(31, 4955743538792)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 2138308767),(63, 1965008587199)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,95]⟩
def initial : Sparse.Cells := [(21, 51, 14681163682000),(20, 9, 469895762383),(19, 42, -68338337521644),(18, 15, -11662853985565),(17, 3, -2337152887328),(16, 18, -12620666564946),(15, 5, -3513377529510),(14, 8, -5621404047216),(13, 2, -1407794793252),(12, 3, -2111692189878),(11, 1, -704813814669),(10, 9, -44131796086745),(9, 4, -16165233755200),(8, 1, -4042530329524),(7, 5, -27980308602190),(6, 2, -11194567222324),(5, 3, -16791850833486),(4, 1, -5598200029205),(3, 2, -11196400058410),(2, 1, -5598810974567),(1, 1, -5598810974567),(0, 1, -5599116447248)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [131]
def batchB000 : List Choice := [⟨1,134,(HAppend.hAppend [] hB000P00000_2)⟩]
def hB001P00000_2 : List Nat := [106,107]
def batchB001 : List Choice := [⟨2,108,(HAppend.hAppend [] hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,52,[50,51]⟩]
def batchB003 : List Choice := [⟨5,46,[43]⟩,⟨7,22,[19]⟩,⟨11,15,[13,14]⟩,⟨15,7,[4,5]⟩]
def batchB007 : List Choice := [⟨21,12,[11]⟩,⟨23,6,[5]⟩,⟨31,5,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1827056457185252412534994612480112090453655197794157640188015495084790824381971910980885800699797485048534202672633817295641375664487875547072705581596078184743497420690036771861332295396758446469746252329472007317584288525808894170715364553193825554535659677847671393176003827776295182033576003995649505984446331398626478885132832621485182914065058406614612563356892431023964327108867843983995410986364131882042513110198722027828435230448668114687402722128894352459857570226566810373362200683284469711709014578487240484520073403351901674545212824092850018879335317596900683081258981470480110055561684368492543139364976114342496490347254394801381204770078698199408661)] 9 9597512516260216910429296641)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 84944653312626220421919053984290211389691030632877508464153045244179079110457029887404661192577622516743001286912638554962437930207681452627287597280706086271588091949610112146182887854550906882659569667616270600629275087127789590925425927658302576620355933458373667956221496099672007824032438161264305218345394225033287584855597659574437916650074242535164283066245325990402354427684266004521474721515318610091511531767165963017011569658628863577534912366098329819183030293)] 2 63511),(Sparse.frame 127 [(1125899906842624, 20, 1827056457185252412534994612480112090453655197794157640188015495084790824381971910980885800699797485048534202672633817295641375664487875547072705581596078184743497420690036771861332295396758446469746252329472007317584288525808894170715364553193825554535659677847671393176003827776295182033576003995649505984446331398626478885132832621485182914065058406614612563356892431023964327108867843983995410986364131882042513110198722027828435230448668114687402722128894352459857570226566810373362200683284469711709014578487240484520073403351901674545212824092850018879335317596900683081258981470480110055561684368492543139364976114342496490347254394801381204770078698199408661)] 6 1117297508318468103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 134 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 28855891727713808322837241259539785358133802788540496719438262000925446423800134549125178308567513278488374537346032207454514676940511123897473898889215140233392613489137704621274193726566191013287347699561218472276888607899891098003617671196868277141059839687189411219288594723547397739052278427331977146171687484485136580598705231928662097136916021545171347532924437140333305543001778371523485825123533720133372684322187067686564697144051720889226618442559870999229649423025936084126265365)] 7 2288225191448729884674)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 4, 29066075319026436736235184947158848463035283134658418097295046664788055866736532627144046634334048580485761293395067064802123797)] 2 129055),(Sparse.frame 127 [(562949953421312, 15, 28855891727713808322837241259539785358133802788540496719438262000925446423800134549125178308567513278488374537346032207454514676940511123897473898889215140233392613489137704621274193726566191013287347699561218472276888607899891098003617671196868277141059839687189411219288594723547397739052278427331977146171687484485136580598705231928662097136916021545171347532924437140333305543001778371523485825123533720133372684322187067686564697144051720889226618442559870999229649423025936084126265365)] 3 130070543)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 108 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R06807

namespace NOTTKernel.R06807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06807
