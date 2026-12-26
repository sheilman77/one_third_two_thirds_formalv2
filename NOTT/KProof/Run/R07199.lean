import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013877502993,[],[[222465234706550000,2,6,7],[277534765293450000000,26,8,20,177],[15419447770000000,1,0],[15419447770000000,1,1],[15419447770000000,1,2],[15419447770000000,1,3],[15419447770000000,1,4],[15419447770000000,1,5],[15419447770000000,1,6],[15419447770000000,1,7],[15419447770000000,1,8]]⟩
def wire : List Int := (([9,1,-46254684021036,21,0,0,0,5564572808862,0,0,1,1,1,5563030864085,0,1,0,1541944777,2,1,1,5563030864085,0,1,0,1541944777,3,2,1,5561488919308,0,2,2,3083889554,1,3083889554,5,2,1,5561488919308,0,1,1,3083889554,7,3,1,5559946974531] ++ [0,2,5,4625834331,3,4625834331,11,3,1,5559946974531,0,1,3,4625834331,15,4,1,5558405029754,0,2,11,6167779108,7,6167779108,21,3,1,5559946974531,0,1,5,4625834331,23,4,1,5558405029754,0,2,21,6167779108,7,6167779108,31,5,1,5556863084977,0,2]) ++ ([23,7709723885,15,7709723885,47,5,1,5556863084977,0,1,15,7709723885,63,6,1,5555321140200,0,2,47,9251668662,31,9251668662,85,4,1,1109100335623,0,1,21,17803386555632,87,5,1,1107558390846,0,2,85,7709723885,23,22254233194540,95,6,1,1106016446069,0,2,87,9251668662] ++ [31,26705079833448,127,7,1,1104474501292,0,2,95,10793613439,63,31155926472356,175,6,1,10004625834331,0,1,47,-26686576496124,191,7,1,10003083889554,0,2,175,10793613439,63,-31134339245478,255,8,1,5552237250646,0,2,191,35606773111264,127,-35582101994832,511,9,1,0,0,1,255,49970135255814]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,511],21,511,-46254684021036,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5564572808862,0,32228426491262,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,511]⟩] [⟨1,5563030864085,0,32226884546485,[(0, 1541944777)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,5563030864085,0,36676189240616,[(0, 1541944777)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,511]⟩] [⟨3,5561488919308,0,36673105351062,[(2, 3083889554),(1, 3083889554)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5561488919308,0,32223800656931,[(1, 3083889554)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5559946974531,0,36668479516731,[(5, 4625834331),(3, 4625834331)],[7,15,23,31,47,63,87,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5559946974531,0,41117784210862,[(3, 4625834331)],[11,15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5558405029754,0,41111616431754,[(11, 6167779108),(7, 6167779108)],[15,31,47,63,95,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5559946974531,0,32219174822600,[(5, 4625834331)],[21,23,31,63,85,87,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5558405029754,0,36662311737623,[(21, 6167779108),(7, 6167779108)],[23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5556863084977,0,41103906707869,[(23, 7709723885),(15, 7709723885)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5556863084977,0,45553211402000,[(15, 7709723885)],[47,63,127,175,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,5555321140200,0,45543959733338,[(47, 9251668662),(31, 9251668662)],[63,127,191,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1109100335623,0,14415788266968,[(21, 17803386555632)],[85,87,95,127,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,1107558390846,0,14408078543083,[(85, 7709723885),(23, 22254233194540)],[87,95,127,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1106016446069,0,14398826874421,[(87, 9251668662),(31, 26705079833448)],[95,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1104474501292,0,14388033260982,[(95, 10793613439),(63, 31155926472356)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,10004625834331,0,85587701980517,[(47, -26686576496124)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,10003083889554,0,85576908367078,[(175, 10793613439),(63, -31134339245478)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,5552237250646,0,49970135255814,[(191, 35606773111264),(127, -35582101994832)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,0,0,[(255, 49970135255814)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(20, 47, 70451865938106),(19, 47, -2278144491085152),(18, 19, -1447529682627088),(17, 5, -364590656727525),(16, 28, -510844641716784),(15, 14, -300066478387848),(14, 5, -124374461587761),(13, 1, -28442045796742),(12, 14, -647112244530066),(11, 5, -231157774246905),(10, 9, -416083993644429),(9, 4, -184957058293064),(8, 1, -46245432352374),(7, 5, -231196322866330),(6, 2, -92490864704748),(5, 3, -138736297057122),(4, 1, -46250058186705),(3, 2, -92500116373410),(2, 1, -46253142076259),(1, 1, -46253142076259),(0, 1, -46254684021036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,9,[]⟩,⟨3,10,[]⟩,⟨5,21,[]⟩,⟨7,9,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩]
def batchB007 : List Choice := [⟨21,19,[]⟩,⟨23,9,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨85,22,[]⟩,⟨87,8,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07199

namespace NOTTKernel.R07199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07199
