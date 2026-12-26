import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004682967487,[],[[179892798399400000,0,3,4],[768255394958100000,0,4,5],[254233539440000000,1,6],[4942654543520000000,1,7],[5853709360000000,1,0],[5853709360000000,1,1],[5853709360000000,1,2],[5853709360000000,1,3],[5853709360000000,1,4],[5853709360000000,1,5]]⟩
def wire : List Int := (([8,7,-8019903839439,23,0,0,0,523201033912,0,0,1,1,0,522615662976,0,1,0,585370936,2,1,0,522615662976,0,1,0,585370936,3,2,1,522030292040,0,2,2,1170741872,1,1170741872,5,2,1,522030292040,0,1,1,1170741872,7,3,1,521444921104] ++ [0,2,5,1756112808,3,1756112808,11,3,1,521444921104,0,1,3,1756112808,15,4,1,520859550168,0,2,11,2341483744,7,2341483744,23,4,1,520859550168,0,1,7,1801269467738,31,5,1,520274179232,0,2,23,2926854680,15,2926854680,37,3,1,521444921104,0,1]) ++ ([5,7684310062389,39,4,1,520859550168,0,2,37,2341483744,7,7684895433325,47,5,1,520274179232,0,2,39,2926854680,15,7685480804261,55,5,1,520274179232,0,2,39,1801854838674,23,2926854680,63,6,1,519688808296,0,3,55,3512225616,47,3512225616,31,3512225616,79,5,1,495436196224] ++ ([0,1,15,127116769720,95,6,1,494850825288,0,2,79,3512225616,31,152540123664,111,6,1,494850825288,0,2,79,7686066175197,47,152540123664,127,7,1,494265454352,0,3,111,4097596552,95,4097596552,63,177963477608,175,6,1,26008724880,0,1,47,2965592726112,191,7,1,25423353944] ++ [0,2,175,4097596552,63,3459858180464,239,7,1,585370936,0,2,175,177963477608,111,3459858180464,255,8,1,0,0,3,239,4682967488,191,203386831552,127,3954123634816])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,175,191,239,255],23,255,-8019903839439,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,523201033912,0,3675537801672,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,522615662976,0,3674952430736,[(0, 585370936)],[1,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,522615662976,0,3674952430736,[(0, 585370936)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,522030292040,0,3673781688864,[(2, 1170741872),(1, 1170741872)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,522030292040,0,3673781688864,[(1, 1170741872)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,521444921104,0,3672025576056,[(5, 1756112808),(3, 1756112808)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,521444921104,0,3672025576056,[(3, 1756112808)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,520859550168,0,3669684092312,[(11, 2341483744),(7, 2341483744)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,520859550168,0,3669684092312,[(7, 1801269467738)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,520274179232,0,3666757237632,[(23, 2926854680),(15, 2926854680)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,521444921104,0,3153507509632,[(5, 7684310062389)],[37,39,47,55,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,520859550168,0,3151166025888,[(37, 2341483744),(7, 7684895433325)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,520274179232,0,3148239171208,[(39, 2926854680),(15, 7685480804261)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,520274179232,0,3666757237632,[(39, 1801854838674),(23, 2926854680)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,519688808296,0,3663245012016,[(55, 3512225616),(47, 3512225616),(31, 3512225616)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,495436196224,0,3961733456984,[(15, 127116769720)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,494850825288,0,3958221231368,[(79, 3512225616),(31, 152540123664)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,494850825288,0,3464541147952,[(79, 7686066175197),(47, 152540123664)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,494265454352,0,3954123634816,[(111, 4097596552),(95, 4097596552),(63, 177963477608)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,26008724880,0,182646445096,[(47, 2965592726112)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,25423353944,0,203386831552,[(175, 4097596552),(63, 3459858180464)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,585370936,0,4682967488,[(175, 177963477608),(111, 3459858180464)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 4682967488),(191, 203386831552),(127, 3954123634816)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(22, 107, 142734566922313),(21, 23, 71184297682418),(20, 33, 32486501292451),(19, 9, 23733210602646),(18, 51, -169416011121612),(17, 14, -2588598745196),(16, 13, -96888986935613),(15, 5, -39434666801795),(14, 24, -74320184010299),(13, 7, -12755151241511),(12, 9, -2957123932362),(11, 4, -1325984721992),(10, 1, -333837664242),(9, 8, -58692202251210),(8, 3, -18645366438255),(7, 5, -40070250650395),(6, 2, -16032783227646),(5, 3, -24049174841469),(4, 1, -8018147726631),(3, 2, -16036295453262),(2, 1, -8019318468503),(1, 1, -8019318468503),(0, 1, -8019903839439)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,84,[74]⟩]
def batchB001 : List Choice := [⟨5,59,[]⟩,⟨7,34,[]⟩]
def batchB003 : List Choice := [⟨11,31,[21]⟩,⟨15,16,[6]⟩,⟨23,9,[]⟩,⟨31,5,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R09705

namespace NOTTKernel.R09705
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09705
