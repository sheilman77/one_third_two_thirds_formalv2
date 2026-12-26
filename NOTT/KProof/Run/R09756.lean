import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨32760000000000,327676267842519960,[1,1,1,2,1,3,2,5,3,8,5,13,2,7,15,12,40],[[3244237443706896000000,0,4,5],[9332787502246572000000,0,5,6],[6294944538473136000000,15],[129923097923455200000000,1,6],[108954060742800000000,1,0],[108954060742800000000,1,1],[108954060742800000000,1,2],[108954060742800000000,1,3],[108954060742800000000,1,4],[108954060742800000000,1,5],[1,33,5,0,188848336154194080000000000],[1,34,5,1,188848336154194080000000000],[1,33,7,0,188848336154194080000000000],[1,34,7,1,62949445384731360000000000],[1,33,15,0,188848336154194080000000000],[1,34,15,1,37769667230838816000000000],[1,33,23,0,188848336154194080000000000],[1,34,23,1,62949445384731360000000000],[1,33,31,0,377696672308388160000000000],[1,34,31,1,47212084038548520000000000],[1,33,47,0,188848336154194080000000000],[1,34,47,1,37769667230838816000000000],[1,33,63,0,566545008462582240000000000],[1,34,63,1,43580385266352480000000000],[1,33,79,0,188848336154194080000000000],[1,34,79,1,26978333736313440000000000],[1,33,95,0,566545008462582240000000000],[1,34,95,1,37769667230838816000000000],[1,33,111,0,377696672308388160000000000],[1,34,111,1,31474722692365680000000000],[1,33,127,0,1510786689233552640000000000],[1,34,127,1,37769667230838816000000000]]⟩
def wire : List Int := (([7,7,-2689010863022,17,0,0,0,398586148620,0,0,1,1,0,398253566017,0,1,0,332582603,2,1,0,398253566017,0,1,0,332582603,3,2,1,397920983414,0,2,2,665165206,1,665165206,5,2,1,397920983414,-5764601225708,1,1,665165206,7,3,1,397588400811] ++ [-1921533741903,2,5,997747809,3,997747809,11,3,1,397588400811,0,1,3,997747809,15,4,1,397255818208,-1152920245142,2,11,1330330412,7,1330330412,23,4,1,397255818208,-1921533741903,1,7,1330330412,31,5,1,396923235605,-1441150306427,2,23,1662913015,15,1662913015,47,5,1,396923235605,-1152920245142,1]) ++ ([15,991967383011,63,6,1,396590653002,-1330292590548,2,47,1995495618,31,1995495618,75,4,1,997747809,0,1,11,4435198845905,79,5,1,665165206,-823514460816,2,75,1662913015,15,4831789498907,95,6,1,332582603,-1152920245142,2,79,1995495618,31,5228380151909,111,6,1,332582603,-960766870952,2,79,992299965614] ++ [47,2379543918012,127,7,1,0,-1152920245142,3,111,2328078221,95,2328078221,63,2776134571014]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,75,79,95,111,127],17,127,-2689010863022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,398586148620,0,2783118805677,[],[0,1,2,3,5,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend [⟨1,398253566017,0,2782786223074,[(0, 332582603)],[1,3,5,7,11,15,23,31,47,63,75,79,95,111,127]⟩] [⟨2,398253566017,0,2782786223074,[(0, 332582603)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,397920983414,0,2782121057868,[(2, 665165206),(1, 665165206)],[3,7,11,15,23,31,47,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,397920983414,-5764601225708,2782121057868,[(1, 665165206)],[5,7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,397588400811,-1921533741903,2781123310059,[(5, 997747809),(3, 997747809)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,397588400811,0,2781123310059,[(3, 997747809)],[11,15,31,47,63,75,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,397255818208,-1152920245142,2779792979647,[(11, 1330330412),(7, 1330330412)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,397255818208,-1921533741903,2779792979647,[(7, 1330330412)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,396923235605,-1441150306427,2778130066632,[(23, 1662913015),(15, 1662913015)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,396923235605,-1152920245142,2381871996233,[(15, 991967383011)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,396590653002,-1330292590548,2776134571014,[(47, 1995495618),(31, 1995495618)],[63,127]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,997747809,0,5986486854,[(11, 4435198845905)],[75,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,665165206,-823514460816,4323573839,[(75, 1662913015),(15, 4831789498907)],[79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,332582603,-1152920245142,2328078221,[(79, 1995495618),(31, 5228380151909)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,332582603,-960766870952,2328078221,[(79, 992299965614),(47, 2379543918012)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,-1152920245142,0,[(111, 2328078221),(95, 2328078221),(63, 2776134571014)],[127]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,75,79,95,111]⟩
def initial : Sparse.Cells := [(16, 40, 19325467868231),(15, 12, 13076243720636),(14, 15, 17305244108259),(13, 7, 8465613866895),(12, 2, 3496366957002),(11, 13, -47208627495811),(10, 5, -14233189495615),(9, 8, -33001379443232),(8, 3, -13821656336685),(7, 5, -19193026410670),(6, 2, -5374030734808),(5, 3, -13825647327921),(4, 1, -8452614340921),(3, 2, -5376026230426),(2, 1, -2688678280419),(1, 1, -2688678280419),(0, 1, -2689010863022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def hB001P00000_1 : List Nat := [1,2,24,27,29,40,43,55,58,60,74,77,84,87,92,95,96]
def batchB001 : List Choice := [⟨5,97,(HAppend.hAppend hB001P00000_1 [])⟩]
def batchB002 : List Choice := [⟨7,16,[15]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨23,7,[6]⟩,⟨31,3,[2]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 246362169959923769684211929887625623794827701734907961726772764966089356497794684869900047660644803126644353724715431743000894150716787413290449322314932217793632995884063683738709412171612857540170200354693068503443520759847992043309798667819059762220894593680179554039904193611025052415154585969291014286657468387372273217254836962957630216427475076563845136)] 7 4650273405590097115141)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 2, 215106521882678597333763434875717649246033751411889498735978356752)] 1 63)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09756

namespace NOTTKernel.R09756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09756
