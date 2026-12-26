import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,23,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002639373353,[],[[280103630742200000,0,1,2],[477914475752700000,0,2,3],[218496443248100000,0,5,6],[234854502571000000,27,8688],[3299216690000000,1,0],[3299216690000000,1,1],[3299216690000000,1,2],[3299216690000000,1,3],[3299216690000000,1,4],[3299216690000000,1,5],[3299216690000000,1,6],[3299216690000000,1,7]]⟩
def wire : List Int := (([8,6,-5314511708675,18,0,0,0,237493875923,-1409127015426,0,1,1,0,237163954254,-1409127015426,1,0,329921669,2,1,1,237163954254,0,1,0,329921669,3,2,1,236834032585,0,2,2,659843338,1,659843338,5,2,1,236834032585,-1409127015426,1,1,2801696150760,7,3,1,236504110916] ++ [0,2,5,989765007,3,989765007,9,2,1,236834032585,-1409127015426,1,1,4779804600865,11,3,1,236504110916,0,2,9,989765007,3,4780134522534,13,3,1,236504110916,-1409127015426,2,9,2802026072429,5,989765007,15,4,1,236174189247,0,3,13,1319686676,11,1319686676,7,1319686676,23,4]) ++ ([1,236174189247,0,1,7,1319686676,31,5,1,235844267578,0,2,23,1649608345,15,1649608345,47,5,1,235844267578,0,1,15,1649608345,63,6,1,235514345909,0,2,47,1979530014,31,1979530014,87,5,1,235844267578,0,1,23,2186614040826,95,6,1,235514345909,0,2] ++ [87,1979530014,31,2186943962495,127,7,1,235184424240,0,2,95,2309451683,63,2309451683,255,8,1,0,0,1,127,1881475393920]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,255],18,255,-5314511708675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,237493875923,-1409127015426,1890713200652,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,255]⟩] [⟨1,237163954254,-1409127015426,1890383278983,[(0, 329921669)],[1,3,5,7,9,11,13,15,23,31,47,63,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,237163954254,0,1890383278983,[(0, 329921669)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩] [⟨3,236834032585,0,1889723435645,[(2, 659843338),(1, 659843338)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,236834032585,-1409127015426,1889723435645,[(1, 2801696150760)],[5,7,13,15,23,31,47,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,236504110916,0,1888733670638,[(5, 989765007),(3, 989765007)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,236834032585,-1409127015426,1889723435645,[(1, 4779804600865)],[9,11,13,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,236504110916,0,1888733670638,[(9, 989765007),(3, 4780134522534)],[11,15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,236504110916,-1409127015426,1888733670638,[(9, 2802026072429),(5, 989765007)],[13,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,236174189247,0,1887413983962,[(13, 1319686676),(11, 1319686676),(7, 1319686676)],[15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,236174189247,0,1887413983962,[(7, 1319686676)],[23,31,63,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,235844267578,0,1885764375617,[(23, 1649608345),(15, 1649608345)],[31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,235844267578,0,1885764375617,[(15, 1649608345)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,235514345909,0,1883784845603,[(47, 1979530014),(31, 1979530014)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,235844267578,0,1885764375617,[(23, 2186614040826)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,235514345909,0,1883784845603,[(87, 1979530014),(31, 2186943962495)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,235184424240,0,1881475393920,[(95, 2309451683),(63, 2309451683)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 1881475393920)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,87,95,127]⟩
def initial : Sparse.Cells := [(17, 33, 8566324069363),(16, 33, -53522363929997),(15, 14, -10594904328812),(14, 3, -6572759046055),(13, 19, -43003671506724),(12, 8, -14956815116746),(11, 11, -28084467460244),(10, 3, -13132601168533),(9, 8, -14970011983506),(8, 2, -3062101015803),(7, 3, -1600162263402),(6, 1, -1943504201567),(5, 3, -13136560228561),(4, 1, -3921612651672),(3, 2, -10627043887336),(2, 1, -5314181787006),(1, 1, -6723308802432),(0, 1, -6723638724101)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,97,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,70,[]⟩]
def batchB003 : List Choice := [⟨7,32,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,9,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2194939956497404865440012031902386789885676957721387359729763031388321015630794889962003454415083903660879362521085428607961951556786770684578239901021254648530302985743421770607603851527008773985664547858141865122524127447640558777656360362367896863094587853030602600097675970649916168782392869210055752288360425482724519630338321148432146344029272671151436372325725173135275321779119886638458817866033867170026011310499911781167121)] 10 55162305770274139131831381923842)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2194939956497404865440012031902386789885676957721387359729763031388321015630794889962003454415083903660879362521085428607961951556786770684578239901021254648530302985743421770607603851527008773985664547858141865122524127447640558777656360362367896863094587853030602600097675970649916168782392869210055752288360425482724519630338321148432146344029272671151436372325725173135275321779119886638458817866033867170026011310499911781167121)] 1 87)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R06349

namespace NOTTKernel.R06349
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,23,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06349
