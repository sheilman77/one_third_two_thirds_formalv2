import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[49442418910040000,7,4,5],[1240162179910000000,1,6],[27607069865790000000,1,7],[2196034904426000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5]]⟩
def wire : List Int := (([8,2,-25594318800897,32,0,0,0,2959723204569,0,0,1,1,0,2947223204569,0,1,0,12500000000,2,1,1,6372149431005,0,1,0,-3412426226436,3,2,1,6359649431005,0,2,2,25000000000,1,-6824852452872,5,2,1,2934723204569,0,1,1,25000000000,7,3,1,6347149431005] ++ ([0,2,5,-10237278679308,3,37500000000,9,2,1,2934723204569,0,1,1,25000000000,11,3,1,6347149431005,0,2,9,-10237278679308,3,37500000000,13,3,1,2922223204569,0,2,9,37500000000,5,37500000000,15,4,1,6334649431005,0,3,13,-13649704905744,11,50000000000,7,50000000000,23,4] ++ [1,161516217992,0,1,7,24742532852052,31,5,1,149016217992,0,2,23,62500000000,15,30928166065065,34,2,1,6911821513157,0,1,2,-1079344164304,35,3,1,6899321513157,0,2,34,37500000000,3,-1619016246456,39,4,1,6886821513157,0,2,35,50000000000,7,-2158688328608,43,4,1,6886821513157])) ++ (([0,2,35,50000000000,11,-2158688328608,47,5,1,6874321513157,0,3,43,62500000000,39,62500000000,15,-2698360410760,55,5,1,701188300144,0,2,39,30928166065065,23,-2698360410760,63,6,1,688688300144,0,3,55,75000000000,47,37113799278078,31,-3238032492912,79,5,1,6210633213014,0,1,15,620081089955] ++ [95,6,1,25000000001,0,2,79,37113799278078,31,744097307946,111,6,1,6750305295166,0,2,79,-3238032492912,47,744097307946,127,7,1,564672082153,0,3,111,43299432491091,95,-3777704575064,63,868113525937,162,3,1,6347149431004,0,1,34,1694016246459,163,4,1,6334649431004,0,2,162,50000000000]) ++ ([35,2258688328612,167,5,1,6322149431004,0,2,163,62500000000,39,2823360410765,171,5,1,6322149431004,0,2,163,62500000000,43,2823360410765,175,6,1,6309649431004,0,3,171,75000000000,167,75000000000,47,3388032492918,183,6,1,136516217991,0,2,167,37113799278078,55,3388032492918,191,7,1,124016217991] ++ [0,3,183,87500000000,175,43299432491091,63,3952704575071,239,7,1,6185633213013,0,2,175,868113525937,111,3952704575071,255,8,1,0,0,3,239,49485065704104,191,992129743928,127,4517376657224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,162,163,167,171,175,183,191,239,255],32,255,-25594318800897,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2959723204569,0,16089023562850,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,162,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2947223204569,0,16076523562850,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,6372149431005,0,26351302242158,[(0, -3412426226436)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,162,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6359649431005,0,26326302242158,[(2, 25000000000),(1, -6824852452872)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2934723204569,0,16051523562850,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6347149431005,0,26288802242158,[(5, -10237278679308),(3, 37500000000)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2934723204569,0,18799730549427,[(1, 25000000000)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6347149431005,0,32461935455171,[(9, -10237278679308),(3, 37500000000)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2922223204569,0,18762230549427,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6334649431005,0,32411935455171,[(13, -13649704905744),(11, 50000000000),(7, 50000000000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,161516217992,0,1546269390106,[(7, 24742532852052)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,149016217992,0,1483769390106,[(23, 62500000000),(15, 30928166065065)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6911821513157,0,35483328301911,[(2, -1079344164304)],[34,35,39,43,47,55,63,111,127,162,163,167,171,175,183,191,239,255]⟩] [⟨13,6899321513157,0,35445828301911,[(34, 37500000000),(3, -1619016246456)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6886821513157,0,35395828301911,[(35, 50000000000),(7, -2158688328608)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6886821513157,0,42121133597077,[(35, 50000000000),(11, -2158688328608)],[43,47,63,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6874321513157,0,42058633597077,[(43, 62500000000),(39, 62500000000),(15, -2698360410760)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,701188300144,0,4467662236846,[(39, 30928166065065),(23, -2698360410760)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,688688300144,0,4944834318999,[(55, 75000000000),(47, 37113799278078),(31, -3238032492912)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6210633213014,0,37853471360238,[(15, 620081089955)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,25000000001,0,739672082160,[(79, 37113799278078),(31, 744097307946)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6750305295166,0,47816809148315,[(79, -3238032492912),(47, 744097307946)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,564672082153,0,4517376657224,[(111, 43299432491091),(95, -3777704575064),(63, 868113525937)],[127,255]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨23,6347149431004,0,38305929022006,[(34, 1694016246459)],[162,163,167,171,175,183,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6334649431004,0,38255929022006,[(162, 50000000000),(35, 2258688328612)],[163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,6322149431004,0,38193429022006,[(163, 62500000000),(39, 2823360410765)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6322149431004,0,44366562235019,[(163, 62500000000),(43, 2823360410765)],[171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6309649431004,0,44291562235019,[(171, 75000000000),(167, 75000000000),(47, 3388032492918)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,136516217991,0,1079629743928,[(167, 37113799278078),(55, 3388032492918)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,124016217991,0,992129743928,[(183, 87500000000),(175, 43299432491091),(63, 3952704575071)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,6185633213013,0,49485065704104,[(175, 868113525937),(111, 3952704575071)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 49485065704104),(191, 992129743928),(127, 4517376657224)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,162,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(31, 254, 2609943011069305),(30, 68, -2036587204644254),(29, 99, 665329266906602),(28, 19, 60956168284034),(27, 40, -1214365542135550),(26, 10, -297159500173185),(25, 10, -297159500173185),(24, 4, -116241045924993),(23, 1, -28392072945178),(22, 87, 124983867100525),(21, 28, -967621931648172),(20, 19, -9717123224753),(19, 8, -267292426216256),(18, 40, -73009341888362),(17, 9, -43514616759823),(16, 20, -689307191647540),(15, 6, -198108616712782),(14, 6, -198108616712782),(13, 3, -94675037965651),(12, 1, -30086089191637),(11, 11, -47520161620527),(10, 3, -22879915205151),(9, 8, -272253074935896),(8, 2, -51038637601794),(7, 3, -97107513761307),(6, 1, -25556818800897),(5, 3, -97107513761307),(4, 1, -25556818800897),(3, 2, -61388416281102),(2, 1, -29006745027333),(1, 1, -25581818800897),(0, 1, -25594318800897)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,35,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩]
def batchB012 : List Choice := [⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R03795

namespace NOTTKernel.R03795
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03795
