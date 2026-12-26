import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052131373947,[],[[20325505584700000,4,6,7],[47813450617070000,7,7,8],[50153998824460000000,25,8,100,943],[57923748830000000,1,0],[57923748830000000,1,1],[57923748830000000,1,2],[57923748830000000,1,3],[57923748830000000,1,4],[57923748830000000,1,5],[57923748830000000,1,6],[57923748830000000,1,7],[57923748830000000,1,8]]⟩
def wire : List Int := (([9,1,-42966962912234,24,0,0,0,5067531256390,0,0,1,1,1,5061738881507,0,1,0,5792374883,2,1,1,5061738881507,0,1,0,5792374883,3,2,1,5055946506624,0,2,2,11584749766,1,11584749766,5,2,1,6244349821712,0,1,1,-2365221880410,7,3,1,6238557446829] ++ [0,2,5,17377124649,3,-3547832820615,15,4,1,6232765071946,0,1,7,23169499532,31,5,1,6241769665129,0,1,15,-45022965915,47,5,1,6226972697063,0,1,15,28961874415,63,6,1,6250774258312,0,2,47,-142809367494,31,-54027559098,95,6,1,6017925266334,0,1,31,1343066392770]) ++ ([127,7,1,6026929859517,0,2,95,-63032152281,63,1566910791565,191,7,1,463691594417,0,1,63,40509578647265,255,8,1,239847195622,0,2,191,1790755190360,127,46296661311160,261,3,1,6004502626090,0,1,5,719541586866,263,4,1,5998710251207,0,2,261,23169499532,7,959388782488,271,5] ++ ([1,5992917876324,0,2,263,28961874415,15,1199235978110,287,6,1,6001922469507,0,2,271,-54027559098,31,1439083173732,303,6,1,5987125501441,0,2,271,34754249298,47,1439083173732,319,7,1,6010927062690,0,3,303,-166610928743,287,-63032152281,63,1678930369354,351,7,1,5778078070712,0,2,287,1566910791565] ++ [95,1678930369354,383,8,1,5787082663895,0,3,351,-72036745464,319,1790755190360,127,1918777564976,447,8,1,223844398795,0,2,319,46296661311160,191,1918777564976,511,9,1,0,0,3,447,2014599589155,383,52083743975055,255,2158624760598])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447,511],24,511,-42966962912234,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5067531256390,0,40821822111883,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447,511]⟩] [⟨1,5061738881507,0,40816029737000,[(0, 5792374883)],[1,3,5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5061738881507,0,40816029737000,[(0, 5792374883)],[2,3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5055946506624,0,40804444987234,[(2, 11584749766),(1, 11584749766)],[3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6244349821712,0,44369654932498,[(1, -2365221880410)],[5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6238557446829,0,44352277807849,[(5, 17377124649),(3, -3547832820615)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6232765071946,0,44329108308317,[(7, 23169499532)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6241769665129,0,44388928242298,[(15, -45022965915)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,6226972697063,0,44300146433902,[(15, 28961874415)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6250774258312,0,44442955801396,[(47, -142809367494),(31, -54027559098)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6017925266334,0,48392253919477,[(31, 1343066392770)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,6026929859517,0,48455286071758,[(95, -63032152281),(63, 1566910791565)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,463691594417,0,3933377154131,[(63, 40509578647265)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,239847195622,0,2158624760598,[(191, 1790755190360),(127, 46296661311160)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,6004502626090,0,48231535594817,[(5, 719541586866)],[261,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5998710251207,0,48208366095285,[(261, 23169499532),(7, 959388782488)],[263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5992917876324,0,48179404220870,[(263, 28961874415),(15, 1199235978110)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,6001922469507,0,48248228748034,[(271, -54027559098),(31, 1439083173732)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5987125501441,0,48144649971572,[(271, 34754249298),(47, 1439083173732)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6010927062690,0,48311260900315,[(303, -166610928743),(287, -63032152281),(63, 1678930369354)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5778078070712,0,52011707229591,[(287, 1566910791565),(95, 1678930369354)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,5787082663895,0,52083743975055,[(351, -72036745464),(319, 1790755190360),(127, 1918777564976)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,223844398795,0,2014599589155,[(319, 46296661311160),(191, 1918777564976)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 2014599589155),(383, 52083743975055),(255, 2158624760598)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 95, 534418007862435),(22, 32, 14768121050060),(21, 48, -2068345727488365),(20, 13, -562594827080127),(19, 26, -1166407828237438),(18, 10, -448117085193726),(17, 10, -448960512373488),(16, 7, -314530156072337),(15, 4, -180009367493411),(14, 1, -44606850830895),(13, 15, -8870654763830),(12, 6, -34049910192518),(11, 9, -402235227513912),(10, 3, -134340213730351),(9, 6, -277107382076108),(8, 3, -138147458387671),(7, 3, -138369412908661),(6, 3, -138234344010916),(5, 3, -138303852509512),(4, 1, -45326392417761),(3, 2, -85899171575170),(2, 1, -42961170537351),(1, 1, -42961170537351),(0, 1, -42966962912234)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07943

namespace NOTTKernel.R07943
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07943
