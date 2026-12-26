import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,47,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060044061716,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[6154035508784000000,32,8,500,4721,9442,3],[66715624130000000,1,0],[66715624130000000,1,1],[66715624130000000,1,2],[66715624130000000,1,3],[66715624130000000,1,4],[66715624130000000,1,5],[66715624130000000,1,6],[66715624130000000,1,7],[66715624130000000,1,8]]⟩
def wire : List Int := (([9,7,-25846804747946,25,0,0,0,3137061816107,0,0,1,1,0,3130390253694,0,1,0,6671562413,2,1,0,3130390253694,0,1,0,6671562413,3,2,1,3123718691281,0,2,2,13343124826,1,13343124826,5,2,1,3123718691281,0,1,1,13343124826,7,3,1,3881839891723] ++ [0,2,5,-2274363601326,3,-2274363601326,15,4,1,3875168329310,0,1,7,26686249652,23,4,1,3875168329310,0,1,7,26686249652,31,5,1,3868496766897,0,2,23,33357812065,15,33357812065,47,5,1,4824411241189,0,1,15,-4746214559395,63,6,1,4817739678776,0,2,47,40029374478]) ++ ([31,-5695457471274,127,7,1,9189150857,0,1,63,33659853695433,175,6,1,4821893652745,0,1,47,15105530664,191,7,1,4815222090332,0,2,175,46700936891,63,17623119108,255,8,1,6671562413,0,2,191,38468404223352,127,20140707552,263,4,1,3875168329310,0,1,7,26686249652,271,5] ++ ([1,3868496766897,0,2,263,33357812065,15,33357812065,279,5,1,3868496766897,0,2,263,33357812065,23,33357812065,287,6,1,3861825204484,0,3,279,40029374478,271,40029374478,31,40029374478,303,6,1,4817739678776,0,2,271,-5695457471274,47,40029374478,319,7,1,4811068116363,0,3,303,46700936891] ++ [287,-6644700383153,63,46700936891,383,8,1,2517588444,0,2,319,38468404223352,127,53372499304,431,7,1,4815222090332,0,2,303,17623119108,175,46700936891,447,8,1,4808550527919,0,3,431,53372499304,319,20140707552,191,53372499304,511,9,1,0,0,3,447,43276954751271,383,22658295996,255,60044061717])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511],25,511,-25846804747946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3137061816107,0,25846122167089,[],[0,1,2,3,5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] [⟨1,3130390253694,0,25839450604676,[(0, 6671562413)],[1,3,5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩]) (HAppend.hAppend [⟨2,3130390253694,0,25839450604676,[(0, 6671562413)],[2,3,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨3,3123718691281,0,25826107479850,[(2, 13343124826),(1, 13343124826)],[3,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3123718691281,0,25826107479850,[(1, 13343124826)],[5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3881839891723,0,28100471081176,[(5, -2274363601326),(3, -2274363601326)],[7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3875168329310,0,28073784831524,[(7, 26686249652)],[15,31,47,63,127,175,191,255,271,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3875168329310,0,28073784831524,[(7, 26686249652)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3868496766897,0,28040427019459,[(23, 33357812065),(15, 33357812065)],[31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4824411241189,0,33775913865211,[(15, -4746214559395)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4817739678776,0,33735884490733,[(47, 40029374478),(31, -5695457471274)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,9189150857,0,76030795300,[(63, 33659853695433)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨12,4821893652745,0,38575149221960,[(47, 15105530664)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4815222090332,0,38528448285069,[(175, 46700936891),(63, 17623119108)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,6671562413,0,60044061717,[(191, 38468404223352),(127, 20140707552)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3875168329310,0,31919749322738,[(7, 26686249652)],[263,271,279,287,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3868496766897,0,31886391510673,[(263, 33357812065),(15, 33357812065)],[271,287,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,3868496766897,0,31886391510673,[(263, 33357812065),(23, 33357812065)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3861825204484,0,31846362136195,[(279, 40029374478),(271, 40029374478),(31, 40029374478)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4817739678776,0,38537763456239,[(271, -5695457471274),(47, 40029374478)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4811068116363,0,38491062519348,[(303, 46700936891),(287, -6644700383153),(63, 46700936891)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,2517588444,0,22658295996,[(319, 38468404223352),(127, 53372499304)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,4815222090332,0,43330327250575,[(303, 17623119108),(175, 46700936891)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4808550527919,0,43276954751271,[(431, 53372499304),(319, 20140707552),(191, 53372499304)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 43276954751271),(383, 22658295996),(255, 60044061717)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,175,191,255,263,271,279,287,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(24, 126, 807153061737120),(23, 60, -2020058906409750),(22, 12, -398879378662125),(21, 45, 163214073031203),(20, 36, -1224306154540668),(19, 9, -300761360221434),(18, 18, -504019444065084),(17, 6, -168246657601896),(16, 6, -168246657601896),(15, 3, -84223402237143),(14, 21, 65100061423530),(13, 12, -398879378662125),(12, 3, -98416729323336),(11, 9, 2177323037463),(10, 9, -300761360221434),(9, 3, -98462045915328),(8, 6, -168246657601896),(7, 3, -84223402237143),(6, 3, -84223402237143),(5, 3, -84303460986099),(4, 1, -25826790060707),(3, 2, -51653580121414),(2, 1, -25840133185533),(1, 1, -25840133185533),(0, 1, -25846804747946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10471

namespace NOTTKernel.R10471
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,47,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10471
