import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,191],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002492239951,[],[[224614054645700000,0,1,2],[530501693977100000,0,2,3],[136046806320700000,0,6,7],[36279148352200000,4,1,2],[3627914835220000,7,2,3],[362791483522000000,27,9418],[2769155500000000,1,0],[2769155500000000,1,1],[2769155500000000,1,2],[2769155500000000,1,3],[2769155500000000,1,4],[2769155500000000,1,5],[2769155500000000,1,6],[2769155500000000,1,7],[2769155500000000,1,8]]⟩
def wire : List Int := (([9,6,-6144476703065,19,0,0,0,391694943470,-2176748901132,0,1,1,0,508001071151,-2176748901132,1,0,-116306127681,2,1,1,2215324398,0,1,0,389479619072,3,2,1,118521452079,0,2,2,-232612255362,1,778959238144,5,2,1,391141112372,-2176748901132,1,1,2479860464015,7,3,1,1661493300] ++ [0,2,5,1168438857216,3,350579876337,9,2,1,870515639123,-2176748901132,1,1,4579987803827,11,3,1,481036020051,0,2,9,1168438857216,3,4217473235855,13,3,1,753655680344,-2176748901132,2,9,2596720422794,5,-1087543703916,15,4,1,364176061272,0,3,13,1557918476288,11,467439835116,7,-1450058271888,23,4]) ++ ([1,1384577750,0,1,7,1107662200,31,5,1,363899145722,0,2,23,-1812572839860,15,1384577750,63,6,1,363622230172,0,1,31,1661493300,95,6,1,363622230172,0,1,31,1661493300,127,7,1,363345314622,0,2,95,1938408850,63,1938408850,191,7,1,363345314622,0,1] ++ [63,1362406472057,255,8,1,363068399072,0,2,191,2215324400,127,2215324400,447,8,1,276915550,0,1,191,2904547192576,511,9,1,0,0,2,447,2492239950,255,3267615591648]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,447,511],19,511,-6144476703065,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,391694943470,-2176748901132,1969412880585,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,447,511]⟩] [⟨1,508001071151,-2176748901132,2591504755019,[(0, -116306127681)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,2215324398,0,1579933261513,[(0, 389479619072)],[2,3,7,11,15,23,31,63,95,127,191,255,447,511]⟩] [⟨3,118521452079,0,1812545516875,[(2, -232612255362),(1, 778959238144)],[3,7,11,15,23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,391141112372,-2176748901132,2630404497754,[(1, 2479860464015)],[5,7,13,15,23,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1661493300,0,1461965640538,[(5, 1168438857216),(3, 350579876337)],[7,15,23,31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,870515639123,-2176748901132,4910694088280,[(1, 4579987803827)],[9,11,13,15,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,481036020051,0,3742255231064,[(9, 1168438857216),(3, 4217473235855)],[11,15,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,753655680344,-2176748901132,4832733872236,[(9, 2596720422794),(5, -1087543703916)],[13,15,31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,364176061272,0,3274815395948,[(13, 1557918476288),(11, 467439835116),(7, -1450058271888)],[15,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1384577750,0,1460857978338,[(7, 1107662200)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,363899145722,0,3273430818198,[(23, -1812572839860),(15, 1384577750)],[31,63,95,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,363622230172,0,3271769324898,[(31, 1661493300)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,363622230172,0,3271769324898,[(31, 1661493300)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,363345314622,0,3269830916048,[(95, 1938408850),(63, 1938408850)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,363345314622,0,2907039432526,[(63, 1362406472057)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,363068399072,0,3267615591648,[(191, 2215324400),(127, 2215324400)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,276915550,0,2492239950,[(191, 2904547192576)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 2492239950),(255, 3267615591648)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 44, 11905611268372),(17, 11, 7438532786225),(16, 33, -103391650681687),(15, 11, -24511486332111),(14, 22, -78953270054776),(13, 11, -39497957524738),(12, 11, -39497957524738),(11, 11, -39516233951038),(10, 3, -13377433702198),(9, 8, -20712158351260),(8, 2, -8306038477036),(7, 3, -3546842629950),(6, 1, -3857543928051),(5, 3, -13380756688798),(4, 1, -5957671267863),(3, 2, -11469432931957),(2, 1, -5754997083993),(1, 1, -8437531731878),(0, 1, -8321225604197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,146,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def batchB002 : List Choice := [⟨5,62,[]⟩,⟨7,29,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩]
def batchB007 : List Choice := [⟨15,0,[]⟩,⟨23,9,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 866625085282204221677050024764654661203218681313765785241294569621069210564005508619626325843530522653992691381126932548016131736496346692130351198257850534239344223678686446034028806564702829671428847928724806450397020874448743216112668719412476216430635690563592434708666299396626507776109144567757409571611086525957600584863107323233007011063927114948079672834214418932959045549304498559668384208701252244026301533526069687062031294600293836558394284332799029502924881938)] 10 80525223713004649433222988437506)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 11, 2948930206506905987534697357877297094058688228423787804164913824617240233199435705511339843516150959599030627730818669949368713147358972096535058671742935153726197330464800852061064438348253916779884159737773933367392399899787703993230939058323389631525384229712726615426360109264299656585762152437150379496397804733662851603470598038180362471726614967633390043490758756020083179538)] 1 127),(Sparse.frame 126 [(4503599627370496, 13, 173074050279314533950404911612553814688918209113926921233252081128101828896714586238961016398327624667834508922123215154379476712897649588745855310403969815328135361099677754707499686043330259466687778376350611728032389786183113639047988707086923713736782712063029947584433325812295870086165611397360058765769351713536417720947794334039054485825610046363628221420145019182289639234037173200875267530447702443834335598773575370057812701233591779346)] 7 9374369833735359068171),(Sparse.frame 127 [(2251799813685248, 14, 866625085282204221677050024764654661203218681313765785241294569621069210564005508619626325843530522653992691381126932548016131736496346692130351198257850534239344223678686446034028806564702829671428847928724806450397020874448743216112668719412476216430635690563592434708666299396626507776109144567757409571611086525957600584863107323233007011063927114948079672834214418932959045549304498559668384208701252244026301533526069687062031294600293836558394284332799029502924881938)] 8 19198709419490015371614215)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 146 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB007))
end NOTTKernel.R06589

namespace NOTTKernel.R06589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,191],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06589
