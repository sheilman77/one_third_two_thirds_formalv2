import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006633668511,[],[[302059014415000000,0,2,3],[516252662479100000,0,3,4],[4793182106120000,7,2,3],[44650042907500000,4,3,4],[3711822997200000,4,5,6],[42697318070050000000,25,6,20,157],[9476669300000000,1,0],[9476669300000000,1,1],[9476669300000000,1,2],[9476669300000000,1,3],[9476669300000000,1,4],[9476669300000000,1,5],[9476669300000000,1,6]]⟩
def wire : List Int := (([7,4,-9121977317645,31,0,0,0,860580029906,0,0,1,1,1,1011272135461,0,1,0,-150692105555,2,1,1,862334570118,0,1,0,-1754540212,3,2,1,1045531906910,0,2,2,-366394673584,1,-68519542898,5,2,1,411871716672,0,1,1,1198800837578,7,3,1,446131488121] ++ ([0,2,5,-102779314347,3,1798201256367,9,2,1,1010637018832,0,1,1,3021860377408,11,3,1,1044896790281,0,2,9,-102779314347,3,3022495494037,13,3,1,411236600043,0,2,9,1798201256367,5,1905349887,15,4,1,445496371492,0,3,13,-137039085796,11,2397601675156,7,2540466516,19,3] ++ [1,1461281644961,0,1,3,3915277410638,23,4,1,861881226172,0,2,19,2397601675156,7,3499527672587,27,4,1,1460646528332,0,2,19,3023130610666,11,-1662998952204,31,5,1,861246109543,0,3,27,2997002093945,23,3175583145,15,-2078748690255,34,2,1,821566466075,0,1,2,81536208086,35,3])) ++ (([1,1004763802867,0,2,34,-549592010376,3,122304312129,39,4,1,405363384078,0,2,35,2397601675156,7,163072416172,43,4,1,1004128686238,0,2,35,3023130610666,11,163072416172,47,5,1,404728267449,0,3,43,2997002093945,39,3175583145,15,203840520215,51,4,1,1420513540918,0,2,35,3499527672587] ++ [19,163072416172,55,5,1,821113122129,0,3,51,2997002093945,39,3083777934536,23,203840520215,59,5,1,1419878424289,0,3,51,3023765727295,43,-2078748690255,27,203840520215,63,6,1,820478005500,0,4,59,3596402512734,55,3810699774,47,-2494498428306,31,244608624258,83,4,1,640803639461,0,1,19,3281912022000]) ++ ([87,5,1,41403220672,0,2,83,2997002093945,23,4102390027500,91,5,1,640168522832,0,2,83,3023765727295,27,4102390027500,95,6,1,40768104043,0,3,91,3596402512734,87,3810699774,31,4922868033000,115,5,1,600035535418,0,2,83,203840520215,51,4102390027500,119,6,1,635116629,0,3] ++ [115,3596402512734,87,244608624258,55,4922868033000,123,6,1,599400418789,0,3,115,3024400843924,91,244608624258,59,4922868033000,127,7,1,0,0,4,123,4195802931523,119,4445816403,95,285376728301,63,5743346038500])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127],31,127,-9121977317645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,860580029906,0,4042471067160,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,1011272135461,0,4193163172715,[(0, -150692105555)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,862334570118,0,4563843120345,[(0, -1754540212)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1045531906910,0,4930237793929,[(2, -366394673584),(1, -68519542898)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,411871716672,0,2994362335137,[(1, 1198800837578)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,446131488121,0,3132036537562,[(5, -102779314347),(3, 1798201256367)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1010637018832,0,4790658241617,[(1, 3021860377408)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1044896790281,0,5527097746202,[(9, -102779314347),(3, 3022495494037)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,411236600043,0,2992456985250,[(9, 1798201256367),(5, 1905349887)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,445496371492,0,3129496071046,[(13, -137039085796),(11, 2397601675156),(7, 2540466516)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1461281644961,0,6527968556606,[(3, 3915277410638)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,861881226172,0,4351444468161,[(19, 2397601675156),(7, 3499527672587)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1460646528332,0,7984169268535,[(19, 3023130610666),(11, -1662998952204)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,861246109543,0,5208244761301,[(27, 2997002093945),(23, 3175583145),(15, -2078748690255)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,821566466075,0,5100032858119,[(2, 81536208086)],[34,35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend [⟨15,1004763802867,0,5649624868495,[(34, -549592010376),(3, 122304312129)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,405363384078,0,3252023193339,[(35, 2397601675156),(7, 163072416172)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,1004128686238,0,6245849704139,[(35, 3023130610666),(11, 163072416172)],[43,47,59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,404728267449,0,3248847610194,[(43, 2997002093945),(39, 3175583145),(15, 203840520215)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,1420513540918,0,7703238356637,[(35, 3499527672587),(19, 163072416172)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,821113122129,0,4927313849403,[(51, 2997002093945),(39, 3083777934536),(23, 203840520215)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1419878424289,0,9118670964523,[(51, 3023765727295),(43, -2078748690255),(27, 203840520215)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,820478005500,0,5743346038500,[(59, 3596402512734),(55, 3810699774),(47, -2494498428306),(31, 244608624258)],[63,127]⟩] (List.replicate 19 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,640803639461,0,3246056534606,[(19, 3281912022000)],[83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,41403220672,0,249054440661,[(83, 2997002093945),(23, 4102390027500)],[87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,640168522832,0,3881779241035,[(83, 3023765727295),(27, 4102390027500)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,40768104043,0,285376728301,[(91, 3596402512734),(87, 3810699774),(31, 4922868033000)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨27,600035535418,0,3600848329137,[(83, 203840520215),(51, 4102390027500)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,635116629,0,4445816403,[(115, 3596402512734),(87, 244608624258),(55, 4922868033000)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,599400418789,0,4195802931523,[(115, 3024400843924),(91, 244608624258),(59, 4922868033000)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 4195802931523),(119, 4445816403),(95, 285376728301),(63, 5743346038500)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(30, 162, 235680704398500),(29, 30, -8715937997196),(28, 30, 39857401154436),(27, 7, -11871832813919),(26, 32, 11821993323584),(25, 7, -6960864221320),(24, 7, 2950482500163),(23, 2, -4436936632263),(22, 70, -344456492520736),(21, 16, -91532195767231),(20, 16, -56874215018752),(19, 5, -28354527359586),(18, 20, -110185737768590),(17, 6, -37759798322518),(16, 6, -43908033144218),(15, 3, -28178494533428),(14, 1, -9042195649771),(13, 18, -97980742036815),(12, 5, -29083409181147),(11, 5, -19118535192964),(10, 2, -11000760676263),(9, 8, -48149696526114),(8, 2, -12524571025160),(7, 3, -19139912869604),(6, 1, -6250809045792),(5, 3, -23411560884774),(4, 1, -8073868585622),(3, 2, -18831315497539),(2, 1, -9123731857857),(1, 1, -9272669423200),(0, 1, -9121977317645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[]⟩]
def batchB001 : List Choice := [⟨2,39,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,71,[30,31,39,40,41,42,44,48,49,50,54,55,57]⟩,⟨7,14,[]⟩,⟨9,6,[]⟩]
def batchB006 : List Choice := [⟨11,4,[]⟩,⟨13,18,[1,11,13]⟩,⟨15,5,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,12,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R00581

namespace NOTTKernel.R00581
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00581
