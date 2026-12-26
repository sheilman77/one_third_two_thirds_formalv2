import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003451213441,[],[[566099585909500000,0,6,7],[15723246170000000,7,0,1],[11943549069060000,7,7,8],[78616230850000000000,26,8,20,177],[3834681600000000,1,0],[3834681600000000,1,1],[3834681600000000,1,2],[3834681600000000,1,3],[3834681600000000,1,4],[3834681600000000,1,5],[3834681600000000,1,6],[3834681600000000,1,7],[3834681600000000,1,8]]⟩
def wire : List Int := (([9,1,-14904377622723,22,0,0,0,1966577113994,0,0,1,1,1,3067745279,0,1,0,1963509368715,2,1,1,3538518262834,0,1,0,-1571941148840,3,2,1,1575008894119,0,2,2,3927018737430,1,-3143882297680,5,2,1,2684277119,0,1,1,766936320,7,3,1,1574625425959] ++ [0,2,5,-4715823446520,3,1150404480,11,3,1,1574625425959,0,1,3,1150404480,15,4,1,1574241957799,0,2,11,1533872640,7,1533872640,21,3,1,2300808959,0,1,5,1150404480,23,4,1,1574241957799,0,2,21,-6287764595360,7,1533872640,31,5,1,1573858489639,0,2]) ++ ([23,1917340800,15,1917340800,43,4,1,1574241957799,0,1,11,1533872640,47,5,1,1573858489639,0,2,43,1917340800,15,1917340800,63,6,1,1870331933591,0,2,47,-1778840663712,31,-1778840663712,95,6,1,1573475021479,0,1,31,2300808960,127,7,1,1869948465431,0,2,95,-2075314107664] ++ ([63,2684277120,191,7,1,378736646414,0,1,63,16102162869334,255,8,1,378353178254,0,2,191,3067745280,127,11932762297416,319,7,1,1491978755337,0,1,63,2648472247778,383,8,1,1491595287177,0,2,319,3067745280,127,3026825426032,447,8,1,383468160,0,2,319,17593758156511,191,3026825426032] ++ [511,9,1,0,0,3,447,3451213440,383,13424357584593,255,3405178604286])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,319,383,447,511],22,511,-14904377622723,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1966577113994,0,8944507057953,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,319,383,447,511]⟩] [⟨1,3067745279,0,6980997689238,[(0, 1963509368715)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3538518262834,0,17196547958348,[(0, -1571941148840)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,1575008894119,0,13269529220918,[(2, 3927018737430),(1, -3143882297680)],[3,7,11,15,23,31,43,47,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2684277119,0,6980230752918,[(1, 766936320)],[5,7,15,21,23,31,47,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1574625425959,0,13268378816438,[(5, -4715823446520),(3, 1150404480)],[7,15,23,31,47,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1574625425959,0,13268378816438,[(3, 1150404480)],[11,15,31,43,47,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1574241957799,0,13266844943798,[(11, 1533872640),(7, 1533872640)],[15,31,47,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2300808959,0,6979080348438,[(5, 1150404480)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1574241957799,0,13266844943798,[(21, -6287764595360),(7, 1533872640)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1573858489639,0,13264927602998,[(23, 1917340800),(15, 1917340800)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,1574241957799,0,13563701855910,[(11, 1533872640)],[43,47,63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1573858489639,0,13561784515110,[(43, 1917340800),(15, 1917340800)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,1870331933591,0,15340625178822,[(47, -1778840663712),(31, -1778840663712)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1573475021479,0,13262626794038,[(31, 2300808960)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,1869948465431,0,15337940901702,[(95, -2075314107664),(63, 2684277120)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,378736646414,0,3030276639472,[(63, 16102162869334)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,378353178254,0,3405178604286,[(191, 3067745280),(127, 11932762297416)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,1491978755337,0,13427425329873,[(63, 2648472247778)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1491595287177,0,13424357584593,[(319, 3067745280),(127, 3026825426032)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,383468160,0,3451213440,[(319, 17593758156511),(191, 3026825426032)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 3451213440),(383, 13424357584593),(255, 3405178604286)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(21, 114, 41765506194125),(20, 32, 85153992115780),(19, 41, -585708690112635),(18, 16, -230017197574902),(17, 41, -147801218383139),(16, 16, -14758147630006),(15, 25, -431411212113013),(14, 9, -140383580038607),(13, 16, -272392753539350),(12, 7, -103527015600711),(11, 2, -28628682031581),(10, 9, -140404287319247),(9, 4, -65509788431717),(8, 1, -12938950913208),(7, 5, -74911754954730),(6, 2, -28631749776861),(5, 3, -46287674541069),(4, 1, -12940101317688),(3, 2, -28634050585821),(2, 1, -16476318771563),(1, 1, -12940868254008),(0, 1, -14904377622723)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,29,[]⟩,⟨2,8,[]⟩,⟨3,11,[]⟩,⟨5,14,[]⟩,⟨7,8,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩]
def batchB007 : List Choice := [⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07070

namespace NOTTKernel.R07070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07070
