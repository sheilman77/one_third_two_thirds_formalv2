import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059882876679,[],[[384596449121500000,3,4,5,4],[30770177543920000,7,6,7],[153850887719600000000,25,7,20,173],[74853595850000000,1,0],[74853595850000000,1,1],[74853595850000000,1,2],[74853595850000000,1,3],[74853595850000000,1,4],[74853595850000000,1,5],[74853595850000000,1,6],[74853595850000000,1,7]]⟩
def wire : List Int := (([8,1,-22961745262220,23,0,0,0,3136900631070,0,0,1,1,1,3129415271485,0,1,0,7485359585,2,1,1,3894208034340,0,1,0,-757307403270,3,2,1,3886722674755,0,2,2,14970719170,1,-1514614806540,5,2,1,3121929911900,0,1,1,14970719170,7,3,1,4236912012853] ++ [0,2,5,-3344946302859,3,-1050568014294,15,4,1,4229426653268,0,1,7,29941438340,23,4,1,25787464371,0,1,7,16844498193928,31,5,1,18302104786,0,2,23,37426797925,15,21055622742410,47,5,1,8067905784898,0,1,15,-19192395658150,63,6,1,3856781236416,0,2,47,25266747290892]) ++ ([31,-23030874789780,111,6,1,4218609908067,0,1,47,23095775260986,127,7,1,7485359585,0,2,111,29477871839374,63,26945071137817,130,2,1,3886722674755,0,1,2,14970719170,131,3,1,3879237315170,0,2,130,22456078755,3,22456078755,135,4,1,4229426653268,0,2,131,-1400757352392,7,29941438340] ++ ([143,5,1,4221941293683,0,2,135,37426797925,15,37426797925,151,5,1,18302104786,0,2,135,21055622742410,23,37426797925,159,6,1,10816745201,0,3,151,44912157510,143,25266747290892,31,44912157510,175,6,1,8060420425313,0,2,143,-23030874789780,47,44912157510,191,7,1,3849295876831,0,3] ++ [175,29477871839374,159,-26869353921410,63,52397517095,239,7,1,4211124548482,0,2,175,26945071137817,111,52397517095,255,8,1,0,0,3,239,33688996387856,191,30794367014648,127,59882876680])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,130,131,135,143,151,159,175,191,239,255],23,255,-22961745262220,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3136900631070,0,17529360018497,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,130,131,135,143,151,159,175,191,239,255]⟩] [⟨1,3129415271485,0,17521874658912,[(0, 7485359585)],[1,3,5,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3894208034340,0,19816252947477,[(0, -757307403270)],[2,3,7,15,23,31,47,63,111,127,130,131,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3886722674755,0,19801282228307,[(2, 14970719170),(1, -1514614806540)],[3,7,15,23,31,47,63,111,127,131,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3121929911900,0,17506903939742,[(1, 14970719170)],[5,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4236912012853,0,20851850242601,[(5, -3344946302859),(3, -1050568014294)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4229426653268,0,25025547993158,[(7, 29941438340)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,25787464371,0,4007352048673,[(7, 16844498193928)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,18302104786,0,3969925250748,[(23, 37426797925),(15, 21055622742410)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,8067905784898,0,52271701305389,[(15, -19192395658150)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,3856781236416,0,27004954014497,[(47, 25266747290892),(31, -23030874789780)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,4218609908067,0,29537754716054,[(47, 23095775260986)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7485359585,0,59882876680,[(111, 29477871839374),(63, 26945071137817)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨13,3886722674755,0,23647246719521,[(2, 14970719170)],[130,131,135,143,151,159,175,191,239,255]⟩] [⟨14,3879237315170,0,23624790640766,[(130, 22456078755),(3, 22456078755)],[131,135,143,151,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4229426653268,0,25025547993158,[(131, -1400757352392),(7, 29941438340)],[135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4221941293683,0,29191760384130,[(135, 37426797925),(15, 37426797925)],[143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,18302104786,0,3969925250748,[(135, 21055622742410),(23, 37426797925)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,10816745201,0,3925013093238,[(151, 44912157510),(143, 25266747290892),(31, 44912157510)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,8060420425313,0,60272238854022,[(143, -23030874789780),(47, 44912157510)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3849295876831,0,30794367014648,[(175, 29477871839374),(159, -26869353921410),(63, 52397517095)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,4211124548482,0,33688996387856,[(175, 26945071137817),(111, 52397517095)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 33688996387856),(191, 30794367014648),(127, 59882876680)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,130,131,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(22, 72, 423359374793770),(21, 15, -311061255259292),(20, 45, -1187915430136848),(19, 12, -569800936417502),(18, 24, -91811152813003),(17, 9, -52059263018501),(16, 9, -228612108952175),(15, 6, -152480446278113),(14, 3, -71809670365550),(13, 1, -23704081946320),(12, 12, 30536004192750),(11, 3, -64758365046879),(10, 9, -235644886518846),(9, 3, -134045690829837),(8, 6, -39214188823005),(7, 3, -26024833588623),(6, 3, -76468503855387),(5, 3, -76558328170407),(4, 1, -22939289183465),(3, 2, -48172956655495),(2, 1, -23719052665490),(1, 1, -22954259902635),(0, 1, -22961745262220)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,15,[]⟩,⟨3,17,[]⟩,⟨5,19,[]⟩,⟨7,18,[]⟩]
def batchB005 : List Choice := [⟨15,4,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,4,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07819

namespace NOTTKernel.R07819
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07819
