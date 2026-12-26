import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056172771072,[],[[50000000000000000,7,4,5],[48618921391010000000,1,7],[145129457283000000000,5,5,7],[70215963840000000,1,0],[70215963840000000,1,1],[70215963840000000,1,2],[70215963840000000,1,3],[70215963840000000,1,4],[70215963840000000,1,5],[70215963840000000,1,6]]⟩
def wire : List Int := (([8,2,-44105010728370,28,0,0,0,4911043313789,0,0,1,1,0,4904021717405,0,1,0,7021596384,2,1,1,4904021717405,0,1,0,7021596384,3,2,1,6284879578304,0,2,2,-2761715721798,1,-2761715721798,5,2,1,4897000121021,0,1,1,14043192768,7,3,1,6277857981920] ++ ([0,2,5,-4142573582697,3,21064789152,9,2,1,4897000121021,0,1,1,14043192768,11,3,1,6277857981920,0,2,9,-4142573582697,3,21064789152,13,3,1,4889978524637,0,2,9,21064789152,5,21064789152,15,4,1,6270836385536,0,3,13,-5523431443596,11,28086385536,7,28086385536,23,4] ++ [1,28086385536,0,1,7,24999086385536,31,5,1,21064789152,0,2,23,35107981920,15,31248857981920,35,3,1,10987599067354,0,1,3,-14108158467150,39,4,1,10980577470970,0,2,35,28086385536,7,-18810877956200,43,4,1,10980577470970,0,2,35,28086385536,11,-18810877956200,47,5,1,10973555874586])) ++ ([0,3,43,35107981920,39,35107981920,15,-23513597445250,55,5,1,4730805874586,0,2,39,31248857981920,23,-23513597445250,63,6,1,4723784278202,0,3,55,42129578304,47,37498629578304,31,-28216316934300,73,3,1,4889978524637,0,1,9,21064789152,75,4,1,6270836385536,0,2,73,-5523431443596,11,28086385536] ++ ([77,4,1,4882956928253,0,2,73,28086385536,13,28086385536,79,5,1,6263814789152,0,3,77,-6904289304495,75,35107981920,15,35107981920,95,6,1,14043192768,0,2,79,37498629578304,31,42129578304,107,5,1,10973555874586,0,2,75,-23513597445250,43,35107981920,111,6,1,10966534278202,0,3] ++ [107,42129578304,79,-28216316934300,47,42129578304,127,7,1,4716762681818,0,3,111,43748401174688,95,-32919036423350,63,49151174688,239,7,1,6249771596384,0,1,111,33017338772726,255,8,1,0,0,2,239,49998172771072,127,37734101454544])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,239,255],28,255,-44105010728370,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4911043313789,0,25769880183409,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,239,255]⟩] (HAppend.hAppend [⟨1,4904021717405,0,25762858587025,[(0, 7021596384)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,239,255]⟩] [⟨2,4904021717405,0,27150738044308,[(0, 7021596384)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,6284879578304,0,29912453766106,[(2, -2761715721798),(1, -2761715721798)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4897000121021,0,25748815394257,[(1, 14043192768)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6277857981920,0,29891388976954,[(5, -4142573582697),(3, 21064789152)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4897000121021,0,30603685936974,[(1, 14043192768)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6277857981920,0,36134138976954,[(9, -4142573582697),(3, 21064789152)],[11,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4889978524637,0,30582621147822,[(9, 21064789152),(5, 21064789152)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6270836385536,0,36106052591418,[(13, -5523431443596),(11, 28086385536),(7, 28086385536)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,28086385536,0,4892302591418,[(7, 24999086385536)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,21064789152,0,4857194609498,[(23, 35107981920),(15, 31248857981920)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,10987599067354,0,69102326574992,[(3, -14108158467150)],[35,39,43,47,55,63,107,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,10980577470970,0,69074240189456,[(35, 28086385536),(7, -18810877956200)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,10980577470970,0,75316990189456,[(35, 28086385536),(11, -18810877956200)],[43,47,63,107,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,10973555874586,0,75281882207536,[(43, 35107981920),(39, 35107981920),(15, -23513597445250)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,4730805874586,0,37825382207536,[(39, 31248857981920),(23, -23513597445250)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4723784278202,0,37783252629232,[(55, 42129578304),(47, 37498629578304),(31, -28216316934300)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,4889978524637,0,35437491690539,[(9, 21064789152)],[73,75,77,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6270836385536,0,42348802591418,[(73, -5523431443596),(11, 28086385536)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,4882956928253,0,35409405305003,[(73, 28086385536),(13, 28086385536)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6263814789152,0,42313694609498,[(77, -6904289304495),(75, 35107981920),(15, 35107981920)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,14043192768,0,4815065031194,[(79, 37498629578304),(31, 42129578304)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,10973555874586,0,81524632207536,[(75, -23513597445250),(43, 35107981920)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,10966534278202,0,81482502629232,[(107, 42129578304),(79, -28216316934300),(47, 42129578304)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4716762681818,0,37734101454544,[(111, 43748401174688),(95, -32919036423350),(63, 49151174688)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨26,6249771596384,0,49998172771072,[(111, 33017338772726)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 49998172771072),(127, 37734101454544)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,239]⟩
def initial : Sparse.Cells := [(27, 147, 791240656434816),(26, 42, -1578494613685158),(25, 105, -3692268638992170),(24, 42, -2965222842139650),(23, 9, -605500690350208),(22, 26, -363292705522747),(21, 15, -726613515688734),(20, 3, -132104384293590),(19, 4, -191405853088233),(18, 1, -44062881150066),(17, 37, -1347109587123025),(16, 8, -301419030311296),(15, 18, -1211001380700416),(14, 5, -320215987390575),(13, 5, -320215987390575),(12, 2, -121935726641868),(11, 11, -199622058869917),(10, 3, -66906540494571),(9, 8, -382811706176466),(8, 2, -88125762300132),(7, 3, -141903799651179),(6, 1, -44083945939218),(5, 3, -141903799651179),(4, 1, -44083945939218),(3, 2, -93719409707568),(2, 1, -44097989131986),(1, 1, -44097989131986),(0, 1, -44105010728370)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,24,[]⟩,⟨11,8,[]⟩,⟨13,13,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R04279

namespace NOTTKernel.R04279
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04279
