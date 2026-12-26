import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055620912429,[],[[20162295346100000,4,6,7],[47770728316710000,7,7,8],[50213042148680000000,25,8,100,943],[61801013810000000,1,0],[61801013810000000,1,1],[61801013810000000,1,2],[61801013810000000,1,3],[61801013810000000,1,4],[61801013810000000,1,5],[61801013810000000,1,6],[61801013810000000,1,7],[61801013810000000,1,8]]⟩
def wire : List Int := (([9,1,-43049561966326,24,0,0,0,5076925127295,0,0,1,1,1,5070745025914,0,1,0,6180101381,2,1,1,5070745025914,0,1,0,6180101381,3,2,1,6251906376845,0,2,2,-2362322701862,1,-2362322701862,5,2,1,5064564924533,0,1,1,12360202762,7,3,1,6245726275464] ++ [0,2,5,-3543484052793,3,18540304143,15,4,1,6239546174083,0,1,7,24720405524,31,5,1,6248044223714,0,1,15,-42490248155,47,5,1,6233366072702,0,1,15,30900506905,63,6,1,6256542273345,0,2,47,-139057203858,31,-50988297786,95,6,1,6025563017861,0,1,31,1334887235118]) ++ ([127,7,1,6034061067492,0,2,95,-59486347417,63,1557368440971,191,7,1,472892690431,0,1,63,40485547080398,255,8,1,250411484578,0,2,191,1779849646824,127,46269196663312,259,3,1,6001494892267,0,1,3,751234453734,263,4,1,5995314790886,0,2,259,24720405524,7,1001645938312,271,5] ++ ([1,5989134689505,0,2,263,30900506905,15,1252057422890,287,6,1,5997632739136,0,2,271,-50988297786,31,1502468907468,303,6,1,5982954588124,0,2,271,37080608286,47,1502468907468,319,7,1,6006130788767,0,3,303,-162233404501,287,-59486347417,63,1752880392046,351,7,1,5775151533283,0,2,287,1557368440971] ++ [95,1752880392046,383,8,1,5783649582914,0,3,351,-67984397048,319,1779849646824,127,2003291876624,447,8,1,222481205853,0,2,319,46269196663312,191,2003291876624,511,9,1,0,0,3,447,2002330852677,383,52052846246226,255,2253703361202])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511],24,511,-43049561966326,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5076925127295,0,40882789769620,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩] [⟨1,5070745025914,0,40876609668239,[(0, 6180101381)],[1,3,5,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5070745025914,0,42063951120551,[(0, 6180101381)],[2,3,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6251906376845,0,44426273822413,[(2, -2362322701862),(1, -2362322701862)],[3,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5064564924533,0,40864249465477,[(1, 12360202762)],[5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6245726275464,0,44407733518270,[(5, -3543484052793),(3, 18540304143)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6239546174083,0,44383013112746,[(7, 24720405524)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6248044223714,0,44440181511913,[(15, -42490248155)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,6233366072702,0,44352112605841,[(15, 30900506905)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6256542273345,0,44491169809699,[(47, -139057203858),(31, -50988297786)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6025563017861,0,48463413677097,[(31, 1334887235118)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,6034061067492,0,48522900024514,[(95, -59486347417),(63, 1557368440971)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,472892690431,0,4005622729301,[(63, 40485547080398)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,250411484578,0,2253703361202,[(191, 1779849646824),(127, 46269196663312)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6001494892267,0,48201995632203,[(3, 751234453734)],[259,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5995314790886,0,48177275226679,[(259, 24720405524),(7, 1001645938312)],[263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5989134689505,0,48146374719774,[(263, 30900506905),(15, 1252057422890)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5997632739136,0,48212041168572,[(271, -50988297786),(31, 1502468907468)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5982954588124,0,48109294111488,[(271, 37080608286),(47, 1502468907468)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6006130788767,0,48271527515989,[(303, -162233404501),(287, -59486347417),(63, 1752880392046)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5775151533283,0,51984861849178,[(287, 1557368440971),(95, 1752880392046)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,5783649582914,0,52052846246226,[(351, -67984397048),(319, 1779849646824),(127, 2003291876624)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,222481205853,0,2002330852677,[(319, 46269196663312),(191, 2003291876624)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 2002330852677),(383, 52052846246226),(255, 2253703361202)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 100, 600238514189610),(22, 34, 28625050379342),(21, 51, -2180441410477886),(20, 14, -601277825525108),(19, 28, -1246691238159380),(18, 11, -489345313975328),(17, 11, -490270037489084),(16, 8, -356967394061003),(15, 5, -223603395840466),(14, 2, -89308940226146),(13, 15, -4525083678420),(12, 6, -32240969293758),(11, 9, -399385982235414),(10, 3, -133397482062843),(9, 6, -275154251776146),(8, 3, -137181971503017),(7, 3, -137402143768197),(6, 3, -137274673023732),(5, 3, -137348834240304),(4, 1, -43031021662183),(3, 2, -90811409133614),(2, 1, -43043381864945),(1, 1, -43043381864945),(0, 1, -43049561966326)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07942

namespace NOTTKernel.R07942
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07942
