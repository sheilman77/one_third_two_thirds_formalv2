import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006367319846,[],[[38216268410690000,7,3,4],[1910813420534000000000,5,4,6],[95540671026700000,2,6,7],[222966448664000000000,5,5,7],[445932897328000000000,5,7,8],[8439234859350000000,32,8,200,1849,9245,3],[7074799830000000,1,0],[7074799830000000,1,1],[7074799830000000,1,2],[7074799830000000,1,3],[7074799830000000,1,4],[7074799830000000,1,5],[7074799830000000,1,6],[7074799830000000,1,7],[7074799830000000,1,8]]⟩
def wire : List Int := (([9,7,-13101444297112,18,0,0,0,1694214291716,0,0,1,1,0,1693506811733,0,1,0,707479983,2,1,0,1693506811733,0,1,0,707479983,3,2,1,1692799331750,0,2,2,1414959966,1,1414959966,5,2,1,1692799331750,0,1,1,1414959966,7,3,1,4552770623649] ++ [0,2,5,-8579913875697,3,-8579913875697,15,4,1,3537399914,0,1,7,18196932894940,23,4,1,4552063143667,0,1,7,2829919928,31,5,1,2829919932,0,2,23,22746166118675,15,3537399910,47,5,1,2829919931,0,1,15,3537399915,63,6,1,2122439949,0,2,47,4244879892]) ++ ([31,4244879898,87,5,1,4551355663684,0,1,23,3537399915,95,6,1,2122439949,0,2,87,27295399342410,31,4244879898,127,7,1,1414959966,0,2,95,4952359881,63,4952359881,175,6,1,1244036514490,0,1,47,-7447239567354,191,7,1,1243329034508,0,2,175,4952359874,63,-8688446161913] ++ [255,8,1,1242621554525,0,2,191,5659839864,127,-9929652756472,511,9,1,0,0,1,255,11183593990725]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,511],18,511,-13101444297112,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1694214291716,0,10885817333133,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,511]⟩] [⟨1,1693506811733,0,10885109853150,[(0, 707479983)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend [⟨2,1693506811733,0,10885109853150,[(0, 707479983)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,511]⟩] [⟨3,1692799331750,0,10883694893184,[(2, 1414959966),(1, 1414959966)],[3,7,15,23,31,47,63,87,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1692799331750,0,10883694893184,[(1, 1414959966)],[5,7,15,23,31,47,63,87,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4552770623649,0,19463608768881,[(5, -8579913875697),(3, -8579913875697)],[7,15,23,31,47,63,87,95,127,175,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3537399914,0,1266675873941,[(7, 18196932894940)],[15,31,47,63,95,127,175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4552063143667,0,24009304592707,[(7, 2829919928)],[23,31,63,87,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2829919932,0,1263138474032,[(23, 22746166118675),(15, 3537399910)],[31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2829919931,0,1263138474026,[(15, 3537399915)],[47,63,127,175,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2122439949,0,1258893594134,[(47, 4244879892),(31, 4244879898)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,4551355663684,0,28554292936544,[(23, 3537399915)],[87,95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2122439949,0,1258893594134,[(87, 27295399342410),(31, 4244879898)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1414959966,0,1253941234253,[(95, 4952359881),(63, 4952359881)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨14,1244036514490,0,11194206190463,[(47, -7447239567354)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1243329034508,0,11189253830589,[(175, 4952359874),(63, -8688446161913)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,1242621554525,0,11183593990725,[(191, 5659839864),(127, -9929652756472)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨17,0,0,0,[(255, 11183593990725)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(17, 30, 20387788355070),(16, 30, -315120031366680),(15, 12, -128584281185424),(14, 3, -32778015016077),(13, 18, -7869918643128),(12, 9, 9666046670766),(11, 3, -65018605239051),(10, 9, -17625107791752),(9, 3, -10436296314015),(8, 6, -7227015396801),(7, 3, -65029217438796),(6, 3, -10446908513760),(5, 3, -65037707198580),(4, 1, -13099321857163),(3, 2, -26198643714326),(2, 1, -13100736817129),(1, 1, -13100736817129),(0, 1, -13101444297112)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,54,[]⟩,⟨5,14,[]⟩,⟨7,10,[]⟩]
def batchB003 : List Choice := [⟨15,79,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩]
def batchB006 : List Choice := [⟨47,12,[]⟩,⟨63,3,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB006))
end NOTTKernel.R10353

namespace NOTTKernel.R10353
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10353
