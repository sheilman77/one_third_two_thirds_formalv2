import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,47,239],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006078717622,[],[[668766330177200000,0,4,5],[32308339193500000,4,4,5],[14946266531470000,7,5,6],[14946266531470000000,32,8,100,997,9970,5],[6754130690000000,1,0],[6754130690000000,1,1],[6754130690000000,1,2],[6754130690000000,1,3],[6754130690000000,1,4],[6754130690000000,1,5],[6754130690000000,1,6],[6754130690000000,1,7],[6754130690000000,1,8]]⟩
def wire : List Int := (([9,7,-16548179629134,24,0,0,0,1500705370766,0,0,1,1,0,1500029957697,0,1,0,675413069,2,1,0,1500029957697,0,1,0,675413069,3,2,1,1499354544628,0,2,2,1350826138,1,1350826138,5,2,1,1522875015561,0,1,1,-45690115728,7,3,1,1522199602492] ++ [0,2,5,2026239207,3,-68535173592,11,3,1,1870168586199,0,1,3,-1112442124713,15,4,1,1916534114996,0,2,11,-185462115188,7,-1577338050016,21,3,1,1175595739625,0,1,5,1041837827808,23,4,1,1174920326556,0,2,21,2701652276,7,1389117103744,31,5,1,1569254839060,0,2]) ++ ([23,-1971672562520,15,1736396379680,47,5,1,349305515143,0,1,15,14523806301037,63,6,1,2026239207,0,2,47,2083675655616,31,9403371599118,75,4,1,3364119826277,0,1,11,-5975804960312,79,5,1,3410485355074,0,2,75,-231827643985,15,-7469756200390,95,6,1,3063206079138,0,2,79,2083675655616] ++ ([31,-8963707440468,111,6,1,1843256755221,0,2,79,16091034900890,47,-8963707440468,127,7,1,1495977479285,0,3,111,2430954931552,95,10970600198971,63,-10457658680546,175,6,1,348630102074,0,1,47,4052478414,191,7,1,1350826138,0,2,175,2430954931552,63,4727891483,239,7,1,1842581342152,0,2] ++ [175,-10457658680546,111,4727891483,255,8,1,1495302066216,0,3,239,2778234207488,191,-11951609920624,127,5403304552,495,8,1,347279275936,0,1,239,11962416529728,511,9,1,0,0,2,495,3125513483424,255,13457718595944])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,495,511],24,511,-16548179629134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1500705370766,0,9942060380826,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,495,511]⟩] [⟨1,1500029957697,0,9941384967757,[(0, 675413069)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,495,511]⟩]) (HAppend.hAppend [⟨2,1500029957697,0,10264468359691,[(0, 675413069)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend [⟨3,1499354544628,0,10263117533553,[(2, 1350826138),(1, 1350826138)],[3,7,11,15,23,31,47,63,75,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1522875015561,0,9987075083485,[(1, -45690115728)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1522199602492,0,10331652707145,[(5, 2026239207),(3, -68535173592)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1870168586199,0,12465142430413,[(3, -1112442124713)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1916534114996,0,12650604545601,[(11, -185462115188),(7, -1577338050016)],[15,31,47,63,79,95,111,127,175,191,239,255,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1175595739625,0,8945237255677,[(5, 1041837827808)],[21,23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1174920326556,0,8942535603401,[(21, 2701652276),(7, 1389117103744)],[23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1569254839060,0,10914208165921,[(23, -1971672562520),(15, 1736396379680)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,349305515143,0,3594512222419,[(15, 14523806301037)],[47,63,111,127,175,191,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2026239207,0,1510836566803,[(47, 2083675655616),(31, 9403371599118)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,3364119826277,0,26285570111098,[(11, -5975804960312)],[75,79,95,111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3410485355074,0,26517397755083,[(75, -231827643985),(15, -7469756200390)],[79,95,111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3063206079138,0,24433722099467,[(79, 2083675655616),(31, -8963707440468)],[95,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1843256755221,0,15092657904635,[(79, 16091034900890),(47, -8963707440468)],[111,127,239,255,495,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1495977479285,0,13463121900496,[(111, 2430954931552),(95, 10970600198971),(63, -10457658680546)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,348630102074,0,3937063606872,[(47, 4052478414)],[175,191,239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1350826138,0,1506108675320,[(175, 2430954931552),(63, 4727891483)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,1842581342152,0,15087930013152,[(175, -10457658680546),(111, 4727891483)],[239,255,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,1495302066216,0,13457718595944,[(239, 2778234207488),(191, -11951609920624),(127, 5403304552)],[255,511]⟩] (List.replicate 239 (default : Site)))) (HAppend.hAppend [⟨22,347279275936,0,3125513483424,[(239, 11962416529728)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(495, 3125513483424),(255, 13457718595944)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,175,191,239,255,495]⟩
def initial : Sparse.Cells := [(23, 95, 125949109857195),(22, 17, 8403293678964),(21, 78, -985289963523609),(20, 17, -194957787326412),(19, 19, -78600567788661),(18, 5, -17601380732073),(17, 42, -532107940235160),(16, 12, -125124847889405),(15, 16, -392056780985161),(14, 7, -175321911869152),(13, 2, -47268800949904),(12, 14, -73220152195110),(11, 5, -17621643124143),(10, 9, -150647231741109),(9, 4, -61201848760101),(8, 1, -15551356503985),(7, 5, -90240674629328),(6, 2, -35317191029280),(5, 3, -49820545219624),(4, 1, -16593194331793),(3, 2, -33092306779854),(2, 1, -16547504216065),(1, 1, -16547504216065),(0, 1, -16548179629134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,90,[]⟩]
def batchB001 : List Choice := [⟨5,111,[]⟩]
def batchB002 : List Choice := [⟨7,60,[]⟩,⟨11,27,[]⟩]
def batchB004 : List Choice := [⟨15,28,[]⟩,⟨21,47,[]⟩]
def batchB006 : List Choice := [⟨23,27,[]⟩,⟨31,13,[]⟩,⟨47,10,[]⟩,⟨63,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 1070985020341205157543900720410233556006687061840214626249127881727224052580560623273622801672682068935112275266221468230257392838700516082296952861287368481831840135541082015882151931653835712419691850179498360132174282537636742611729575660044201667291576248134078805580827355123849417381925842495803173002540263318134122040742166874941316760575368359464580661845861178753888323151719719756405149595698348519848122918506061220122028062713723191364786818848195676095055708568045056436927733428752011814527562377877803270940993916399525093228201550332591977002269168716458683260110805649305738610272054313759360094955614754385042978665893724183)] 10 121114801722274577878532457773061)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 7, 210610982092188225347845072193844885233735125179463484321795206637868967102071411543120217083717979351984269489768496083147841437679402759868280861022550375971381520956567198945369981176991585019597967877696102423)] 1 191),(Sparse.frame 126 [(18014398509481984, 7, 279413976326104851678131167068705778744187326599455267299278389630904310959021572157927410501448077600001149282874881731658926209372096306603244219430593424847200402841998658015902279818062586086616708292892493926592580512134574044573587774763859991)] 2 391231),(Sparse.frame 127 [(18014398509481984, 18, 1070985020341205157543900720410233556006687061840214626249127881727224052580560623273622801672682068935112275266221468230257392838700516082296952861287368481831840135541082015882151931653835712419691850179498360132174282537636742611729575660044201667291576248134078805580827355123849417381925842495803173002540263318134122040742166874941316760575368359464580661845861178753888323151719719756405149595698348519848122918506061220122028062713723191364786818848195676095055708568045056436927733428752011814527562377877803270940993916399525093228201550332591977002269168716458683260110805649305738610272054313759360094955614754385042978665893724183)] 4 1641411639343)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 111 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB006)))
end NOTTKernel.R09215

namespace NOTTKernel.R09215
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,47,239],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09215
