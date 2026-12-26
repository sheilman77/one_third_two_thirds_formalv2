import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨4520880000000000,45218087530159143600,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,16,7,23,39],[[10263158544575664000000,0,4,5],[1409481704229895296000000,15],[22677026454351360000000000,1,6],[5563365247654250400000000,1,7],[11609412693278400000000,1,0],[11609412693278400000000,1,1],[11609412693278400000000,1,2],[11609412693278400000000,1,3],[11609412693278400000000,1,4],[11609412693278400000000,1,5],[1,33,5,0,42284451126896858880000000000],[1,34,5,1,42284451126896858880000000000],[1,33,7,0,42284451126896858880000000000],[1,34,7,1,14094817042298952960000000000],[1,33,15,0,42284451126896858880000000000],[1,34,15,1,8456890225379371776000000000],[1,33,21,0,42284451126896858880000000000],[1,34,21,1,42284451126896858880000000000],[1,33,23,0,84568902253793717760000000000],[1,34,23,1,21142225563448429440000000000],[1,33,31,0,126853353380690576640000000000],[1,34,31,1,14094817042298952960000000000],[1,33,47,0,42284451126896858880000000000],[1,34,47,1,6040635875270979840000000000],[1,33,63,0,169137804507587435520000000000],[1,34,63,1,10571112781724214720000000000],[1,33,127,0,169137804507587435520000000000],[1,34,127,1,10571112781724214720000000000],[1,33,175,0,42284451126896858880000000000],[1,34,175,1,6040635875270979840000000000],[1,33,191,0,211422255634484294400000000000],[1,34,191,1,9192271984108012800000000000],[1,33,255,0,380560060142071729920000000000],[1,34,255,1,9757950260053121280000000000]]⟩
def wire : List Int := (([8,7,-2249472845007,18,0,0,0,626206583191,0,0,1,1,0,625949787773,0,1,0,256795418,2,1,0,625949787773,0,1,0,256795418,3,2,1,625692992355,0,2,2,513590836,1,513590836,5,2,1,625692992355,-9353146096976,1,1,513590836,7,3,1,625436196937] ++ [-3117715365659,2,5,770386254,3,770386254,11,3,1,625436196937,0,1,3,770386254,15,4,1,625179401519,-1870629219396,2,11,1027181672,7,1027181672,21,3,1,625436196937,-9353146096976,1,5,770386254,23,4,1,625179401519,-4676573048488,2,21,1027181672,7,1027181672,31,5,1,624922606101,-3117715365659,2]) ++ ([23,1283977090,15,1283977090,43,4,1,625179401519,0,1,11,23728864850,47,5,1,624922606101,-1336163728140,2,43,1283977090,15,23985660268,63,6,1,624665810683,-2338286524244,2,47,1540772508,31,1540772508,127,7,1,123059343483,-2338286524244,1,63,3511245270400,175,6,1,501863262618,-1336163728140,1,47,738356060898] ++ [191,7,1,501606467200,-2033292629778,2,175,1797567926,63,861415404381,255,8,1,0,-2158418330072,2,191,4012851737600,127,984474747864]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,175,191,255],18,255,-2249472845007,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,626206583191,0,4501112722042,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,127,175,191,255]⟩] [⟨1,625949787773,0,4500855926624,[(0, 256795418)],[1,3,5,7,11,15,21,23,31,43,47,63,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,625949787773,0,4500855926624,[(0, 256795418)],[2,3,7,11,15,23,31,43,47,63,127,175,191,255]⟩] [⟨3,625692992355,0,4500342335788,[(2, 513590836),(1, 513590836)],[3,7,11,15,23,31,43,47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,625692992355,-9353146096976,4500342335788,[(1, 513590836)],[5,7,15,21,23,31,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,625436196937,-3117715365659,4499571949534,[(5, 770386254),(3, 770386254)],[7,15,23,31,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,625436196937,0,4499571949534,[(3, 770386254)],[11,15,31,43,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,625179401519,-1870629219396,4498544767862,[(11, 1027181672),(7, 1027181672)],[15,31,47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,625436196937,-9353146096976,4499571949534,[(5, 770386254)],[21,23,31,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,625179401519,-4676573048488,4498544767862,[(21, 1027181672),(7, 1027181672)],[23,31,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,624922606101,-3117715365659,4497260790772,[(23, 1283977090),(15, 1283977090)],[31,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,625179401519,0,4498544767862,[(11, 23728864850)],[43,47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,624922606101,-1336163728140,4497260790772,[(43, 1283977090),(15, 23985660268)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,624665810683,-2338286524244,4495720018264,[(47, 1540772508),(31, 1540772508)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,123059343483,-2338286524244,984474747864,[(63, 3511245270400)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,501863262618,-1336163728140,4014649305526,[(47, 738356060898)],[175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,501606467200,-2033292629778,4012851737600,[(175, 1797567926),(63, 861415404381)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,-2158418330072,0,[(191, 4012851737600),(127, 984474747864)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,127,175,191]⟩
def initial : Sparse.Cells := [(17, 39, 11959341687331),(16, 23, -79108813704361),(15, 7, -19745088284607),(14, 16, -16979030538922),(13, 16, -73158954865322),(12, 7, -24913580710893),(11, 2, -4448406415298),(10, 9, -48270026514564),(9, 4, -27693911757260),(8, 1, -11601078169475),(7, 5, -20587670551115),(6, 2, -4495864144998),(5, 3, -16096942314474),(4, 1, -11601848555729),(3, 2, -4497404917506),(2, 1, -2249216049589),(1, 1, -2249216049589),(0, 1, -2249472845007)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,57,[1,28,36,46,56]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,21,[1,11,20]⟩,⟨23,3,[]⟩]
def batchB007 : List Choice := [⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R08981

namespace NOTTKernel.R08981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08981
