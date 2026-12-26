import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,3,5,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009330308519,[],[[236970693524900000,0,4,5],[19275458415000000,7,0,1],[18476555402510000,7,3,4],[192754584150000000,4,4,5],[70933686967000000000,5,2,5],[92830607726650000000,25,6,20,157],[13329012170000000,1,0],[13329012170000000,1,1],[13329012170000000,1,2],[13329012170000000,1,3],[13329012170000000,1,4],[13329012170000000,1,5],[13329012170000000,1,6]]⟩
def wire : List Int := (([7,1,-13407856162959,19,0,0,0,2345033981954,0,0,1,1,1,7997407300,0,1,0,2337036574654,2,1,1,4271246922237,0,1,0,-1926212940283,3,2,1,2533770469374,0,2,2,3474952905726,1,-5051546124148,5,2,1,5122469411,0,1,1,5749875778,7,3,1,2530895531485] ++ [0,2,5,-7577319186222,3,8624813667,11,3,1,225547243377,0,1,3,6924669677991,15,4,1,222672305488,0,2,11,11499751556,7,9232892903988,19,3,1,2312221929647,0,1,3,664645619181,23,4,1,2309346991758,0,2,19,11499751556,7,886194158908,27,4,1,3998703650,0,2]) ++ ([19,9232892903988,11,886194158908,31,5,1,1123765761,0,3,27,14374689445,23,11541116129985,15,1107742698635,37,3,1,1861943759400,0,1,5,-3200756934718,39,4,1,4387716821474,0,2,37,-10103092248296,7,-5057578224707,47,5,1,2079493595477,0,2,39,11541116129985,15,-6914399514696,55,5,1,4166168281747] ++ [0,2,39,1107742698635,23,-9284106449945,63,6,1,1857945055750,0,3,55,13849339355982,47,1329291238362,31,-11140927739934,111,6,1,221548539727,0,1,47,11147670334500,127,7,1,0,0,2,111,1550839778089,63,13005615390250]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,111,127],19,127,-13407856162959,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2345033981954,0,6970790517149,[],[0,1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,111,127]⟩] [⟨1,7997407300,0,4633753942495,[(0, 2337036574654)],[1,3,5,7,11,15,19,23,27,31,37,39,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,4271246922237,0,13164879082386,[(0, -1926212940283)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] [⟨3,2533770469374,0,9689926176660,[(2, 3474952905726),(1, -5051546124148)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5122469411,0,4628004066717,[(1, 5749875778)],[5,7,15,23,31,37,39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2530895531485,0,12205323252939,[(5, -7577319186222),(3, 8624813667)],[7,15,23,31,39,47,55,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,225547243377,0,2765256498669,[(3, 6924669677991)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,222672305488,0,2972430348951,[(11, 11499751556),(7, 9232892903988)],[15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,2312221929647,0,11111955243749,[(3, 664645619181)],[19,23,27,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,2309346991758,0,13405803780301,[(19, 11499751556),(7, 886194158908)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3998703650,0,1879062339761,[(19, 9232892903988),(11, 886194158908)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,1123765761,0,1864687650316,[(27, 14374689445),(23, 11541116129985),(15, 1107742698635)],[31,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1861943759400,0,14136533994278,[(5, -3200756934718)],[37,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,4387716821474,0,24239626242574,[(37, -10103092248296),(7, -5057578224707)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2079493595477,0,12698510112589,[(39, 11541116129985),(15, -6914399514696)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4166168281747,0,26854954746232,[(39, 1107742698635),(23, -9284106449945)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1857945055750,0,13005615390250,[(55, 13849339355982),(47, 1329291238362),(31, -11140927739934)],[63,127]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,221548539727,0,1550839778089,[(47, 11147670334500)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 1550839778089),(63, 13005615390250)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,19,23,27,31,37,39,47,55,63,111]⟩
def initial : Sparse.Cells := [(18, 41, 36401436169801),(17, 9, -7243860314381),(16, 32, -386491954006619),(15, 9, -198715066079386),(14, 9, -107572893324881),(13, 4, -86148274751046),(12, 1, -14265826647245),(11, 14, -60838681592372),(10, 4, -20546159099802),(9, 5, -70577229873155),(8, 2, -26652190671607),(7, 5, -33017085520295),(6, 2, -14132142553987),(5, 3, -46606621181384),(4, 1, -11065069712527),(3, 2, -27981481909969),(2, 1, -15334069103242),(1, 1, -11070819588305),(0, 1, -13407856162959)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,71,[]⟩]
def batchB001 : List Choice := [⟨2,25,[]⟩,⟨3,24,[]⟩,⟨5,12,[]⟩,⟨7,6,[]⟩,⟨11,20,[]⟩]
def batchB006 : List Choice := [⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,2,[]⟩,⟨27,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R06788

namespace NOTTKernel.R06788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,3,5,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06788
