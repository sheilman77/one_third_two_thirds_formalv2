import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010633718574,[],[[572753253157700000,0,4,5],[19181580120000000,0,6,7],[14307744519560000,7,4,5],[12191027633110000,7,7,8],[7153872259780000000,32,8,200,1849,9245,3],[11815242860000000,1,0],[11815242860000000,1,1],[11815242860000000,1,2],[11815242860000000,1,3],[11815242860000000,1,4],[11815242860000000,1,5],[11815242860000000,1,6],[11815242860000000,1,7],[11815242860000000,1,8]]⟩
def wire : List Int := (([9,7,-14387620212856,19,0,0,0,1441408170528,0,0,1,1,0,1440226646242,0,1,0,1181524286,2,1,0,1440226646242,0,1,0,1181524286,3,2,1,1439045121956,0,2,2,2363048572,1,2363048572,5,2,1,1439045121956,0,1,1,2363048572,7,3,1,1437863597670] ++ [0,2,5,3544572858,3,3544572858,15,4,1,1792301063418,0,1,7,-1417749862992,31,5,1,4726097143,0,1,15,8937874831375,47,5,1,3524901982909,0,1,15,-2935472065878,63,6,1,1737327016634,0,2,47,10725449797650,31,-10395605516946,95,6,1,3544572857,0,1,31,7089145716]) ++ ([127,7,1,1736145492348,0,2,95,-12128206436437,63,8270670002,191,7,1,214034737217,0,1,63,10854861757119,255,8,1,212853212931,0,2,191,9452194288,127,12186338235336,303,6,1,3312048769978,0,1,47,1277119277586,319,7,1,1524473803703,0,2,303,12513024763925,63,1489972490517,383,8] ++ [1,1523292279417,0,2,319,9452194288,127,1702825703448,447,8,1,1181524286,0,2,319,12378154036536,191,1702825703448,511,9,1,0,0,3,447,10633718574,383,13709630514753,255,1915678916379]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511],19,511,-14387620212856,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1441408170528,0,9508113975093,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨1,1440226646242,0,9506932450807,[(0, 1181524286)],[1,3,5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1440226646242,0,9506932450807,[(0, 1181524286)],[2,3,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨3,1439045121956,0,9504569402235,[(2, 2363048572),(1, 2363048572)],[3,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1439045121956,0,9504569402235,[(1, 2363048572)],[5,7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1437863597670,0,9501024829377,[(5, 3544572858),(3, 3544572858)],[7,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1792301063418,0,10918774692369,[(7, -1417749862992)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4726097143,0,1980899860994,[(15, 8937874831375)],[31,63,95,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,3524901982909,0,23293770976791,[(15, -2935472065878)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1737327016634,0,12568321179141,[(47, 10725449797650),(31, -10395605516946)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3544572857,0,1973810715278,[(31, 7089145716)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1736145492348,0,14102017151715,[(95, -12128206436437),(63, 8270670002)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,214034737217,0,1713459422022,[(63, 10854861757119)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,212853212931,0,1915678916379,[(191, 9452194288),(127, 12186338235336)],[255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3312048769978,0,24901812519035,[(47, 1277119277586)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1524473803703,0,12388787755110,[(303, 12513024763925),(63, 1489972490517)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1523292279417,0,13709630514753,[(319, 9452194288),(127, 1702825703448)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,1181524286,0,10633718574,[(319, 12378154036536),(191, 1702825703448)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 10633718574),(383, 13709630514753),(255, 1915678916379)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(18, 48, 72361435997397),(17, 15, 29272630287453),(16, 18, -198961325873571),(15, 9, -81683936362584),(14, 3, -52369901155272),(13, 15, -33617907206334),(12, 6, -10663773899475),(11, 9, -132687890590611),(10, 3, -20559950859123),(9, 6, -75792944442189),(8, 3, -56201258988030),(7, 3, -20581218296271),(6, 3, -47394842790396),(5, 3, -43141593201420),(4, 1, -14384075639998),(3, 2, -28768151279996),(2, 1, -14386438688570),(1, 1, -14386438688570),(0, 1, -14387620212856)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,44,[]⟩,⟨5,44,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨15,10,[]⟩,⟨31,8,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[3]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R10651

namespace NOTTKernel.R10651
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10651
