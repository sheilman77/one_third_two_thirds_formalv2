import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007917134869,[],[[690030991749200000,0,2,3],[56585013886900000,0,4,5],[37380568651000000,4,1,2],[7325423632920000,7,2,3],[6949495305450000,7,5,6],[36627118164600000000,25,6,20,157],[11310192670000000,1,0],[11310192670000000,1,1],[11310192670000000,1,2],[11310192670000000,1,3],[11310192670000000,1,4],[11310192670000000,1,5],[11310192670000000,1,6]]⟩
def wire : List Int := (([7,4,-7663409059641,22,0,0,0,767672552136,0,0,1,1,1,975827991244,0,1,0,-208155439108,2,1,1,365522792382,0,1,0,402149759754,3,2,1,573678231490,0,2,2,-416310878216,1,804299519508,5,2,1,406673836821,0,1,1,1138308308846,7,3,1,4524077067] ++ [0,2,5,1206449279262,3,1707462463269,9,2,1,1707239335269,0,1,1,5437487229442,11,3,1,1305089575515,0,2,9,1206449279262,3,4706075885417,13,3,1,1310814886663,0,2,9,1189273345818,5,-2712423149526,15,4,1,908665126909,0,3,13,1608599039016,11,1585697794424,7,-3616564199368,18,2]) ++ ([1,364391773115,0,1,2,2262038534,19,3,1,572547212223,0,2,18,-624466317324,3,3393057801,23,4,1,3393057800,0,2,19,2276616617692,7,4524077068,27,4,1,1303958556248,0,2,19,3974664541392,11,4524077068,31,5,1,907534107642,0,3,27,1982122243030,23,-4520705249210,15,5655096335] ++ ([47,5,1,39854871281,0,1,15,4909901417009,63,6,1,38723852014,0,2,47,6786115602,31,5212861533768,77,4,1,1272091034649,0,1,13,154895408056,79,5,1,869941274895,0,2,77,2010748798770,15,193619260070,95,6,1,868810255628,0,2,79,6786115602,31,232343112084,111,6] ++ [1,1131019267,0,2,79,5778711672637,47,232343112084,127,7,1,0,0,3,111,7917134869,95,6081671789396,63,271066964098])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,77,79,95,111,127],22,127,-7663409059641,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,767672552136,0,2661048670531,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,77,79,95,111,127]⟩] [⟨1,975827991244,0,3312504913832,[(0, -208155439108)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,365522792382,0,2258898910777,[(0, 402149759754)],[2,3,7,11,15,18,19,23,27,31,47,63,79,95,111,127]⟩] [⟨3,573678231490,0,2675209788993,[(2, -416310878216),(1, 804299519508)],[3,7,11,15,19,23,27,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,406673836821,0,2174196604986,[(1, 1138308308846)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4524077067,0,967747325724,[(5, 1206449279262),(3, 1707462463269)],[7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1707239335269,0,7942308737648,[(1, 5437487229442)],[9,11,13,15,27,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1305089575515,0,6735859458386,[(9, 1206449279262),(3, 4706075885417)],[11,15,27,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1310814886663,0,6758760702978,[(9, 1189273345818),(5, -2712423149526)],[13,15,31,47,63,77,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,908665126909,0,5150161663962,[(13, 1608599039016),(11, 1585697794424),(7, -3616564199368)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,364391773115,0,2615373549024,[(2, 2262038534)],[18,19,23,27,31,63,95,127]⟩] [⟨11,572547212223,0,3239839866348,[(18, -624466317324),(3, 3393057801)],[19,23,27,31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3393057800,0,963223248656,[(19, 2276616617692),(7, 4524077068)],[23,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1303958556248,0,7466050740896,[(19, 3974664541392),(11, 4524077068)],[27,31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,907534107642,0,5483928497866,[(27, 1982122243030),(23, -4520705249210),(15, 5655096335)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,39854871281,0,240260246953,[(15, 4909901417009)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,38723852014,0,271066964098,[(47, 6786115602),(31, 5212861533768)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨17,1272091034649,0,7797377606276,[(13, 154895408056)],[77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,869941274895,0,5786628807506,[(77, 2010748798770),(15, 193619260070)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,868810255628,0,6081671789396,[(79, 6786115602),(31, 232343112084)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1131019267,0,7917134869,[(79, 5778711672637),(47, 232343112084)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(111, 7917134869),(95, 6081671789396),(63, 271066964098)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(21, 76, 75764459182436),(20, 18, 20149006354968),(19, 30, -139126666292026),(18, 10, -41793153686426),(17, 2, -10380692446806),(16, 28, 4559582015228),(15, 8, 2296298418352),(14, 20, -102048236003300),(13, 6, -17244258141594),(12, 6, -32634807677586),(11, 3, -22621512620419),(10, 1, -7258997261353),(9, 8, -36982912917720),(8, 2, -10690483262918),(7, 3, -6560311376555),(6, 1, -2434077269307),(5, 3, -16856717141447),(4, 1, -6733256189903),(3, 2, -14744835157344),(2, 1, -7261259299887),(1, 1, -7871564498749),(0, 1, -7663409059641)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,81,[1,16,24,25,29,32,33,34,38,39,41,42,50,51,52,55,58,59,60,64,65,66,70,71,74,75,78,79]⟩]
def batchB004 : List Choice := [⟨7,44,[1,2,17,18,19,22,25,26,27,31,32,35,36,39,42]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,15,[]⟩,⟨19,6,[]⟩,⟨23,4,[1]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R00557

namespace NOTTKernel.R00557
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00557
