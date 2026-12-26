import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨2520000000000,25209638256002760,[1,1,1,2,1,3,2,5,2,5,4,14,3,8,8,30],[[552481777611036000000,0,3,4],[741309923996712000000,0,4,5],[385232916662496000000,15],[387957176334000000000,1,4],[6695125184134800000000,1,5],[16063760008800000000,1,0],[16063760008800000000,1,1],[16063760008800000000,1,2],[16063760008800000000,1,3],[1,33,5,0,11556987499874880000000000],[1,34,5,1,11556987499874880000000000],[1,33,7,0,11556987499874880000000000],[1,34,7,1,3852329166624960000000000],[1,33,15,0,11556987499874880000000000],[1,34,15,1,2311397499974976000000000],[1,33,23,0,11556987499874880000000000],[1,34,23,1,2311397499974976000000000],[1,33,31,0,23113974999749760000000000],[1,34,31,1,1650998214267840000000000],[1,33,39,0,11556987499874880000000000],[1,34,39,1,3852329166624960000000000],[1,33,47,0,23113974999749760000000000],[1,34,47,1,2889246874968720000000000],[1,33,55,0,23113974999749760000000000],[1,34,55,1,2889246874968720000000000],[1,33,63,0,69341924999249280000000000],[1,34,63,1,2311397499974976000000000]]⟩
def wire : List Int := (([6,7,-2251065173073,16,0,0,0,283624500020,0,0,1,1,0,282987049226,0,1,0,637450794,2,1,0,282987049226,0,1,0,637450794,3,2,1,282349598432,0,2,2,1274901588,1,1274901588,5,2,1,282349598432,-4586106150744,1,1,1274901588,7,3,1,281712147638] ++ [-1528702050248,2,5,1912352382,3,1912352382,11,3,1,281712147638,0,1,3,1912352382,15,4,1,281074696844,-917221230149,2,11,2549803176,7,2549803176,19,3,1,266954472387,0,1,3,2238573384528,23,4,1,266317021593,-917221230149,2,19,2549803176,7,2253968510573,27,4,1,266317021593,0,2]) ++ ([19,2549803176,11,61580504180,31,5,1,265679570799,-655158021535,3,27,3187253970,23,3187253970,15,76975630225,39,4,1,16032576839,-1528702050248,1,7,4004424330802,47,5,1,15395126045,-1146526537686,2,39,3187253970,15,4270103901601,55,5,1,637450794,-1146526537686,2,39,2269363636618,23,1328397853995,63,6,1,0] ++ [-917221230149,3,55,3824704764,47,92370756270,31,1594077424794]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,39,47,55,63],16,63,-2251065173073,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,283624500020,0,1662669887708,[],[0,1,2,3,5,7,11,15,19,23,27,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,282987049226,0,1662032436914,[(0, 637450794)],[1,3,5,7,11,15,19,23,27,31,39,47,55,63]⟩] [⟨2,282987049226,0,1662032436914,[(0, 637450794)],[2,3,7,11,15,19,23,27,31,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,282349598432,0,1660757535326,[(2, 1274901588),(1, 1274901588)],[3,7,11,15,19,23,27,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,282349598432,-4586106150744,1675515210577,[(1, 1274901588)],[5,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,281712147638,-1528702050248,1673602858195,[(5, 1912352382),(3, 1912352382)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,281712147638,0,1658845182944,[(3, 1912352382)],[11,15,27,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,281074696844,-917221230149,1671053055019,[(11, 2549803176),(7, 2549803176)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,266954472387,0,1334772361935,[(3, 2238573384528)],[19,23,27,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,266317021593,-917221230149,1332222558759,[(19, 2549803176),(7, 2253968510573)],[23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,266317021593,0,1597264678764,[(19, 2549803176),(11, 61580504180)],[27,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,265679570799,-655158021535,1594077424794,[(27, 3187253970),(23, 3187253970),(15, 76975630225)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,16032576839,-1528702050248,95558010240,[(7, 4004424330802)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,15395126045,-1146526537686,92370756270,[(39, 3187253970),(15, 4270103901601)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,637450794,-1146526537686,3824704764,[(39, 2269363636618),(23, 1328397853995)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,0,-917221230149,0,[(55, 3824704764),(47, 92370756270),(31, 1594077424794)],[63]⟩])))))).toArray,[3,5,7,11,15,19,23,27,31,39,47,55]⟩
def initial : Sparse.Cells := [(15, 30, 14510802668549),(14, 8, 9553544326638),(13, 8, 6235967230241),(12, 3, 685445436735),(11, 14, -24365356523714),(10, 4, -4387379194232),(9, 5, -4581981289927),(8, 2, -21158872326),(7, 5, -15809559476410),(6, 2, -4494480936618),(5, 3, -11327827555671),(4, 1, -6835258971435),(3, 2, -4498305641382),(2, 1, -2250427722279),(1, 1, -2250427722279),(0, 1, -2251065173073)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩]
def hB001P00000_1 : List Nat := [1,2,3,20,22,23,24,28,38,40,44,46,49,51,52,53,55,65,68,72,75,77,79,85,87,90,92,96]
def hB001P00000_2 : List Nat := [99]
def batchB001 : List Choice := [⟨5,100,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,8,[]⟩,⟨11,4,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 9, 27694929478278894909923524831470180596693437080577589701006183807304744823347050587875870801657503249964734573445414459307207185683442848879321970260023317218323323595964164068218380667586649599377213468119521221145744246632538379801478071365858643658724764839921639358519694451990543)] 5 545555398801413)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 2, 13362731629889061324511349920109740881786317113879612706901594127)] 1 31),(Sparse.frame 127 [(140737488355328, 9, 27694929478278894909923524831470180596693437080577589701006183807304744823347050587875870801657503249964734573445414459307207185683442848879321970260023317218323323595964164068218380667586649599377213468119521221145744246632538379801478071365858643658724764839921639358519694451990543)] 2 63511)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 100 :=
  Sparse.segment view sB001P00000_1 96 hB001P00000_2 [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08035

namespace NOTTKernel.R08035
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08035
