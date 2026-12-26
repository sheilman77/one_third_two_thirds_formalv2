import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3099600000000000,31001655228953270400,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,9,25,16,41,41],[[622504648510688160000000,0,6,7],[782437206917789640000000,15],[12978373073594292000000000,32,8,100,997,9970,5],[6283587725856000000000,1,0],[6283587725856000000000,1,1],[6283587725856000000000,1,2],[6283587725856000000000,1,3],[6283587725856000000000,1,4],[6283587725856000000000,1,5],[6283587725856000000000,1,6],[6283587725856000000000,1,7],[6283587725856000000000,1,8],[1,33,5,0,23473116207533689200000000000],[1,34,5,1,23473116207533689200000000000],[1,33,7,0,23473116207533689200000000000],[1,34,7,1,7824372069177896400000000000],[1,33,15,0,23473116207533689200000000000],[1,34,15,1,4694623241506737840000000000],[1,33,21,0,23473116207533689200000000000],[1,34,21,1,23473116207533689200000000000],[1,33,23,0,46946232415067378400000000000],[1,34,23,1,11736558103766844600000000000],[1,33,31,0,70419348622601067600000000000],[1,34,31,1,7824372069177896400000000000],[1,33,47,0,23473116207533689200000000000],[1,34,47,1,3353302315361955600000000000],[1,33,63,0,93892464830134756800000000000],[1,34,63,1,5868279051883422300000000000],[1,33,95,0,70419348622601067600000000000],[1,34,95,1,7824372069177896400000000000],[1,33,127,0,164311813452735824400000000000],[1,34,127,1,6572472538109432976000000000],[1,33,191,0,93892464830134756800000000000],[1,34,191,1,5868279051883422300000000000],[1,33,255,0,258204278282870581200000000000],[1,34,255,1,6297665323972453200000000000],[1,33,511,0,258204278282870581200000000000],[1,34,511,1,6297665323972453200000000000]]⟩
def wire : List Int := (([9,7,-2337574139558,19,0,0,0,420535726001,0,0,1,1,0,420333003465,0,1,0,202722536,2,1,0,420333003465,0,1,0,202722536,3,2,1,420130280929,0,2,2,405445072,1,405445072,5,2,1,420130280929,-7572950125027,1,1,405445072,7,3,1,419927558393] ++ [-2524316708343,2,5,608167608,3,608167608,11,3,1,419927558393,0,1,3,608167608,15,4,1,419724835857,-1514590025006,2,11,810890144,7,810890144,21,3,1,419927558393,-7572950125027,1,5,608167608,23,4,1,419724835857,-3786475062514,2,21,810890144,7,810890144,31,5,1,419522113321,-2524316708343,2]) ++ ([23,1013612680,15,1013612680,43,4,1,419724835857,0,1,11,810890144,47,5,1,419522113321,-1081850017861,2,43,1013612680,15,1013612680,63,6,1,419319390785,-1893237531257,2,47,1216335216,31,1216335216,95,6,1,419319390785,-2524316708343,1,31,1216335216,127,7,1,419116668249,-2120426035008,2,95,1419057752] ++ [63,1419057752,191,7,1,419116668249,-1893237531257,1,63,2009757709548,255,8,1,418913945713,-2031767106715,2,191,1621780288,127,1621780288,511,9,1,0,-2031767106715,1,255,3770225511417]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511],19,511,-2337574139558,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,420535726001,0,3777523522713,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511]⟩] [⟨1,420333003465,0,3777320800177,[(0, 202722536)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,420333003465,0,3777320800177,[(0, 202722536)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,511]⟩] [⟨3,420130280929,0,3776915355105,[(2, 405445072),(1, 405445072)],[3,7,11,15,23,31,43,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,420130280929,-7572950125027,3776915355105,[(1, 405445072)],[5,7,15,21,23,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,419927558393,-2524316708343,3776307187497,[(5, 608167608),(3, 608167608)],[7,15,23,31,47,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,419927558393,0,3776307187497,[(3, 608167608)],[11,15,31,43,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,419724835857,-1514590025006,3775496297353,[(11, 810890144),(7, 810890144)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,419927558393,-7572950125027,3776307187497,[(5, 608167608)],[21,23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,419724835857,-3786475062514,3775496297353,[(21, 810890144),(7, 810890144)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,419522113321,-2524316708343,3774482684673,[(23, 1013612680),(15, 1013612680)],[31,63,95,127,191,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,419724835857,0,3775496297353,[(11, 810890144)],[43,47,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,419522113321,-1081850017861,3774482684673,[(43, 1013612680),(15, 1013612680)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,419319390785,-1893237531257,3773266349457,[(47, 1216335216),(31, 1216335216)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,419319390785,-2524316708343,3773266349457,[(31, 1216335216)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,419116668249,-2120426035008,3771847291705,[(95, 1419057752),(63, 1419057752)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,419116668249,-1893237531257,3771847291705,[(63, 2009757709548)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,418913945713,-2031767106715,3770225511417,[(191, 1621780288),(127, 1621780288)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,-2031767106715,0,[(255, 3770225511417)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 41, 7868891762776),(17, 41, -146710354205321),(16, 16, -35468748608176),(15, 25, -111308098588950),(14, 9, -43718703071805),(13, 16, -67624871960944),(12, 7, -23914683235653),(11, 2, -4671093828396),(10, 9, -43729650088749),(9, 4, -24488087906848),(8, 1, -9909307929369),(7, 5, -19250684696020),(6, 2, -4672715608684),(5, 3, -14582023538055),(4, 1, -9909916096977),(3, 2, -4673931943900),(2, 1, -2337371417022),(1, 1, -2337371417022),(0, 1, -2337574139558)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩]
def batchB001 : List Choice := [⟨5,103,[]⟩]
def batchB002 : List Choice := [⟨7,8,[]⟩,⟨11,4,[]⟩,⟨15,6,[]⟩,⟨21,32,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 13, 137663959855021940306547355598221602655885370050313234864051103929960846056173933881846791399188772407261038491899128997328805331380358407553536839292034223968376848966343023306919797792964616733819543859641844619689008300513063733176454895375703657231371689899708831630825305574724580518183399763196744470097069216073802246240896198810287613101484497206890959972377169928798760092964154621060289622903812148640521584129120541181138955239442)] 10 80525223714185529425139972716549)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 7, 1113088305018936831177112278035670330489399471696648494495869506918402156455576181374216198088084220491336881841826875617479457899608422645031152534020944742959866977682592293739780145908246315816071010035955676238237044866201233256981618706)] 3 532871231),(Sparse.frame 127 [(2251799813685248, 13, 137663959855021940306547355598221602655885370050313234864051103929960846056173933881846791399188772407261038491899128997328805331380358407553536839292034223968376848966343023306919797792964616733819543859641844619689008300513063733176454895375703657231371689899708831630825305574724580518183399763196744470097069216073802246240896198810287613101484497206890959972377169928798760092964154621060289622903812148640521584129120541181138955239442)] 4 1091320281135)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08954

namespace NOTTKernel.R08954
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08954
