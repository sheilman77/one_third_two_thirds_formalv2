import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004191718327,[],[[792980777506700000,0,4,5],[7947863293020000,7,6,7],[63770294781500000000,25,7,20,173],[5239647910000000,1,0],[5239647910000000,1,1],[5239647910000000,1,2],[5239647910000000,1,3],[5239647910000000,1,4],[5239647910000000,1,5],[5239647910000000,1,6],[5239647910000000,1,7]]⟩
def wire : List Int := (([8,1,-13438218265539,19,0,0,0,1279597613957,0,0,1,1,1,1279073649166,0,1,0,523964791,2,1,1,1279073649166,0,1,0,523964791,3,2,1,1278549684375,0,2,2,1047929582,1,1047929582,5,2,1,1278549684375,0,1,1,1047929582,7,3,1,1278025719584] ++ [0,2,5,1571894373,3,1571894373,11,3,1,1278025719584,0,1,3,1571894373,15,4,1,1277501754793,0,2,11,2095859164,7,2095859164,21,3,1,1278025719584,0,1,5,1571894373,23,4,1,1277501754793,0,2,21,2095859164,7,2095859164,31,5,1,1276977790002,0,2]) ++ ([23,2619823955,15,2619823955,47,5,1,1474521932151,0,1,15,6944706888277,63,6,1,1473997967360,0,2,47,3143788746,31,-1182121064148,111,6,1,481667495910,0,1,47,5957126617446,127,7,1,481143531119,0,2,111,3667753537,63,6949981053687,175,6,1,993378401032,0,1,47,2886861186714] ++ [191,7,1,992854436241,0,2,175,3667753537,63,3368004717833,239,7,1,523964791,0,2,175,6949981053687,111,3368004717833,255,8,1,0,0,3,239,4191718328,191,7942835489928,127,3849148248952]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255],19,255,-13438218265539,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1279597613957,0,9624867710356,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255]⟩] [⟨1,1279073649166,0,9624343745565,[(0, 523964791)],[1,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,1279073649166,0,9624343745565,[(0, 523964791)],[2,3,7,11,15,23,31,47,63,111,127,175,191,239,255]⟩] [⟨3,1278549684375,0,9623295815983,[(2, 1047929582),(1, 1047929582)],[3,7,11,15,23,31,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1278549684375,0,9623295815983,[(1, 1047929582)],[5,7,15,21,23,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1278025719584,0,9621723921610,[(5, 1571894373),(3, 1571894373)],[7,15,23,31,47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1278025719584,0,9621723921610,[(3, 1571894373)],[11,15,31,47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1277501754793,0,9619628062446,[(11, 2095859164),(7, 2095859164)],[15,31,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1278025719584,0,9621723921610,[(5, 1571894373)],[21,23,31,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1277501754793,0,9619628062446,[(21, 2095859164),(7, 2095859164)],[23,31,63,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1276977790002,0,9617008238491,[(23, 2619823955),(15, 2619823955)],[31,63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1474521932151,0,9329323053607,[(15, 6944706888277)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1473997967360,0,10799129302639,[(47, 3143788746),(31, -1182121064148)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,481667495910,0,3372196436161,[(47, 5957126617446)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,481143531119,0,3849148248952,[(111, 3667753537),(63, 6949981053687)],[127,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,993378401032,0,6954172772015,[(47, 2886861186714)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,992854436241,0,7942835489928,[(175, 3667753537),(63, 3368004717833)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,523964791,0,4191718328,[(175, 6949981053687),(111, 3368004717833)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 4191718328),(191, 7942835489928),(127, 3849148248952)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(18, 48, 50966542023954),(17, 10, 30927150584880),(16, 19, -134774606319271),(15, 5, -18007052713190),(14, 19, -69275610463655),(13, 5, -2655725559530),(12, 14, -163937958423428),(11, 5, -32441358646760),(10, 9, -120873229143066),(9, 4, -53731914470516),(8, 1, -13435074476793),(7, 5, -67164893088145),(6, 2, -26870148953586),(5, 3, -40305223430379),(4, 1, -13436646371166),(3, 2, -26873292742332),(2, 1, -13437694300748),(1, 1, -13437694300748),(0, 1, -13438218265539)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,34,[]⟩,⟨2,24,[]⟩,⟨3,16,[]⟩,⟨5,12,[]⟩,⟨7,4,[]⟩]
def batchB005 : List Choice := [⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07292

namespace NOTTKernel.R07292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07292
