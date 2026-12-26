import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014202406454,[],[[708973717159800000,0,2,3],[30551118110600000,4,1,2],[9589756653610000,7,2,3],[6868003165720000,7,5,6],[47948783268050000000,25,6,20,157],[20289152080000000,1,0],[20289152080000000,1,1],[20289152080000000,1,2],[20289152080000000,1,3],[20289152080000000,1,4],[20289152080000000,1,5],[20289152080000000,1,6]]⟩
def wire : List Int := (([7,4,-9302825609152,23,0,0,0,995419285798,0,0,1,1,1,1253984986201,0,1,0,-258565700403,2,1,1,665637975500,0,1,0,329781310298,3,2,1,924203675903,0,2,2,-517131400806,1,659562620596,5,2,1,337896971129,0,1,1,1832176030144,7,3,1,8115660831] ++ [0,2,5,989343930894,3,2748264045216,9,2,1,2381635955038,0,1,1,4834435233924,11,3,1,2051854644740,0,2,9,989343930894,3,3706784265087,13,3,1,1465547939966,0,2,9,2748264045216,5,-3382952906511,15,4,1,1135766629668,0,3,13,1319125241192,11,3664352060288,7,-4510603875348,23,4]) ++ ([1,6086745623,0,1,7,8115660832,31,5,1,1133737714460,0,2,23,-5638254844185,15,10144576040,43,4,1,1192321194277,0,1,11,3438133801852,47,5,1,276233179205,0,2,43,4580440075360,15,4297667252315,63,6,1,274204263997,0,2,47,12173491248,31,5157200702778,73,3,1,2107431691041] ++ ([0,1,9,822612791991,75,4,1,1777650380743,0,2,73,1319125241192,11,1096817055988,77,4,1,1191343675969,0,2,73,3664352060288,13,1096817055988,79,5,1,861562365671,0,3,77,1648906551490,75,4580440075360,15,1371021319985,95,6,1,859533450463,0,2,79,12173491248,31,1645225583982,107,5] ++ [1,918116930280,0,2,75,4297667252315,43,1371021319985,111,6,1,2028915208,0,3,107,5496528090432,79,5157200702778,47,1645225583982,127,7,1,0,0,3,111,14202406456,95,6016734153241,63,1919429847979])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127],23,127,-9302825609152,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,995419285798,0,4007405322112,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127]⟩] [⟨1,1253984986201,0,4268011328442,[(0, -258565700403)],[1,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111,127]⟩]) (HAppend.hAppend [⟨2,665637975500,0,3677624011814,[(0, 329781310298)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] (HAppend.hAppend [⟨3,924203675903,0,4194755412620,[(2, -517131400806),(1, 659562620596)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,337896971129,0,2435835298298,[(1, 1832176030144)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,8115660831,0,1446491367404,[(5, 989343930894),(3, 2748264045216)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2381635955038,0,10024484529161,[(1, 4834435233924)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2051854644740,0,9621447303041,[(9, 989343930894),(3, 3706784265087)],[11,15,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1465547939966,0,7276220483945,[(9, 2748264045216),(5, -3382952906511)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1135766629668,0,5957095242753,[(13, 1319125241192),(11, 3664352060288),(7, -4510603875348)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6086745623,0,1438375706572,[(7, 8115660832)],[23,31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1133737714460,0,7076630550757,[(23, -5638254844185),(15, 10144576040)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1192321194277,0,6239868065798,[(11, 3438133801852)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,276233179205,0,1659427990438,[(43, 4580440075360),(15, 4297667252315)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,274204263997,0,1919429847979,[(47, 12173491248),(31, 5157200702778)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨15,2107431691041,0,10484661721012,[(9, 822612791991)],[73,75,77,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,1777650380743,0,9751843184594,[(73, 1319125241192),(11, 1096817055988)],[75,79,95,107,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1191343675969,0,6820309660724,[(73, 3664352060288),(13, 1096817055988)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,861562365671,0,5171403109234,[(77, 1648906551490),(75, 4580440075360),(15, 1371021319985)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,859533450463,0,6016734153241,[(79, 12173491248),(31, 1645225583982)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,918116930280,0,5510730496888,[(75, 4297667252315),(43, 1371021319985)],[107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,2028915208,0,14202406456,[(107, 5496528090432),(79, 5157200702778),(47, 1645225583982)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 14202406456),(95, 6016734153241),(63, 1919429847979)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,43,47,63,73,75,77,79,95,107,111]⟩
def initial : Sparse.Cells := [(22, 81, 159770361835849),(21, 33, 94946568391766),(20, 7, 2891271493923),(19, 26, -103761428143548),(18, 15, -38254142518608),(17, 3, -11137217327713),(16, 4, -14010814877666),(15, 1, -3904343283640),(14, 22, -30546002465221),(13, 11, -3621749182045),(12, 3, -4401646597626),(11, 11, -83787369417462),(10, 3, -19611000664208),(9, 8, -47342760829019),(8, 2, -13090860216337),(7, 3, -14716048003182),(6, 1, -4726956075631),(5, 3, -19635347646704),(4, 1, -7729215279411),(3, 2, -18392004388619),(2, 1, -8973044298854),(1, 1, -9561391309555),(0, 1, -9302825609152)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,30,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,29,[1,19]⟩,⟨7,9,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01233

namespace NOTTKernel.R01233
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01233
