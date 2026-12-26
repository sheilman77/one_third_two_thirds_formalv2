import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003391304423,[],[[681523830939600000,0,3,4],[11648477014830000,7,3,4],[8550662876370000,7,6,7],[58242385074150000000,25,7,20,173],[4239130530000000,1,0],[4239130530000000,1,1],[4239130530000000,1,2],[4239130530000000,1,3],[4239130530000000,1,4],[4239130530000000,1,5],[4239130530000000,1,6],[4239130530000000,1,7]]⟩
def wire : List Int := ([8,1,-11697116350127,16,0,0,0,1168239005905,0,0,1,1,1,1167815092852,0,1,0,423913053,2,1,1,1167815092852,0,1,0,423913053,3,2,1,1167391179799,0,2,2,847826106,1,847826106,5,2,1,1167391179799,0,1,1,847826106,7,3,1,1456490162950] ++ ([0,2,5,-867296949453,3,-867296949453,15,4,1,1695652211,0,1,7,5819178042956,23,4,1,2833440677173,0,1,7,1307436252504,31,5,1,1378646166434,0,2,23,7273972553695,15,-6884752571115,47,5,1,1271739158,0,1,15,2119565265,63,6,1,1378222253381,0,2,47,-8261703085338] ++ [31,2543478318,127,7,1,310205326899,0,1,63,7476118485374,151,5,1,2523235350274,0,1,23,1551026634495,159,6,1,1068440839535,0,2,151,8728767064434,31,1861231961394,191,7,1,1068016926482,0,2,159,2967391371,63,2171437288293,255,8,1,0,0,2,191,8544135411856,127,2481642615192]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,151,159,191,255],16,255,-11697116350127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1168239005905,0,6651330413155,[],[0,1,2,3,5,7,15,23,31,47,63,127,151,159,191,255]⟩] (HAppend.hAppend [⟨1,1167815092852,0,6650906500102,[(0, 423913053)],[1,3,5,7,15,23,31,47,63,127,151,159,191,255]⟩] [⟨2,1167815092852,0,6650906500102,[(0, 423913053)],[2,3,7,15,23,31,47,63,127,151,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1167391179799,0,6650058673996,[(2, 847826106),(1, 847826106)],[3,7,15,23,31,47,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1167391179799,0,6650058673996,[(1, 847826106)],[5,7,15,23,31,47,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1456490162950,0,7517355623449,[(5, -867296949453),(3, -867296949453)],[7,15,23,31,47,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1695652211,0,1698177580493,[(7, 5819178042956)],[15,31,47,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2833440677173,0,17234277132579,[(7, 1307436252504)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1378646166434,0,9960304578884,[(23, 7273972553695),(15, -6884752571115)],[31,63,127,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1271739158,0,1696058015228,[(15, 2119565265)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1378222253381,0,9957761100566,[(47, -8261703085338),(31, 2543478318)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,310205326899,0,2481642615192,[(63, 7476118485374)],[127,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2523235350274,0,17275869867661,[(23, 1551026634495)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1068440839535,0,8547102803227,[(151, 8728767064434),(31, 1861231961394)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1068016926482,0,8544135411856,[(159, 2967391371),(63, 2171437288293)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 8544135411856),(127, 2481642615192)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,151,159,191]⟩
def initial : Sparse.Cells := [(15, 27, 22738786306248),(14, 18, -122848774241142),(13, 9, -44591689587006),(12, 3, -29114036020266),(11, 9, -30541660402746),(10, 9, -97826726771112),(9, 3, -20225531856600),(8, 6, -52831346528406),(7, 3, -33767115923751),(6, 3, -20231890552395),(5, 3, -37689424681263),(4, 1, -11695844610968),(3, 2, -23391689221936),(2, 1, -11696692437074),(1, 1, -11696692437074),(0, 1, -11697116350127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,27,[]⟩]
def batchB003 : List Choice := [⟨5,27,[]⟩,⟨7,13,[]⟩,⟨15,18,[1,8,16,17]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[6,7]⟩,⟨63,2,[]⟩,⟨127,2,[1]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07836

namespace NOTTKernel.R07836
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07836
