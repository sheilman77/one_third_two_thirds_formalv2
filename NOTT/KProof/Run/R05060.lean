import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,23,439],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067539632060,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[25296811508720000000,1,9],[554090566727000000000,5,8,9],[67539632060000000,1,0],[67539632060000000,1,1],[67539632060000000,1,2],[67539632060000000,1,3],[67539632060000000,1,4],[67539632060000000,1,5],[67539632060000000,1,6],[67539632060000000,1,7],[67539632060000000,1,8]]⟩
def wire : List Int := ((([10,2,-26817383202761,41,0,0,0,2590466819724,0,0,1,1,0,2583712856518,0,1,0,6753963206,2,1,1,2583712856518,0,1,0,6753963206,3,2,1,2576958893312,0,2,2,13507926412,1,13507926412,5,2,1,2576958893312,0,1,1,13507926412,7,3,1,2570204930106] ++ [0,2,5,20261889618,3,20261889618,9,2,1,2576958893312,0,1,1,13507926412,11,3,1,2570204930106,0,2,9,20261889618,3,20261889618,13,3,1,2570204930106,0,2,9,20261889618,5,20261889618,15,4,1,2563450966900,0,3,13,27015852824,11,27015852824,7,27015852824,23,4]) ++ ([1,4838248770774,0,1,7,-9072175362672,31,5,1,4831494807568,0,2,23,33769816030,15,-11340219203340,35,3,1,2570204930106,0,1,3,20261889618,39,4,1,2563450966900,0,2,35,27015852824,7,27015852824,43,4,1,2563450966900,0,2,35,27015852824,11,27015852824,47,5,1,2556697003694] ++ [0,3,43,33769816030,39,33769816030,15,33769816030,55,5,1,4831494807568,0,2,39,-11340219203340,23,33769816030,63,6,1,4824740844362,0,3,55,40523779236,47,-13608263044008,31,40523779236,95,6,1,22861878856,0,1,31,28851797572272,127,7,1,16107915650,0,2,95,47277742442,63,33660430500984])) ++ (([151,5,1,4835648781537,0,1,23,12999946185,159,6,1,4828894818331,0,2,151,40523779236,31,15599935422,183,6,1,4828894818331,0,2,151,40523779236,55,15599935422,191,7,1,4822140855125,0,3,183,47277742442,159,47277742442,63,18199924659,223,7,1,20261889619,0,2,159,33660430500984] ++ [95,18199924659,255,8,1,13507926413,0,3,223,54031705648,191,38469063429696,127,20799913896,279,5,1,6800331428506,0,1,23,-9810413288660,287,6,1,6793577465300,0,2,279,40523779236,31,-11772495946392,311,6,1,6793577465300,0,2,279,40523779236,55,-11772495946392,319,7,1,6786823502094,0,3]) ++ ([311,47277742442,287,47277742442,63,-13734578604124,351,7,1,1984944536588,0,2,287,33660430500984,95,-13734578604124,383,8,1,1978190573382,0,3,351,54031705648,319,38469063429696,127,-15696661261856,407,6,1,6797731439269,0,2,279,15599935422,151,-11772495946392,415,7,1,6790977476063,0,3,407,47277742442,287,18199924659] ++ ([159,-13734578604124,439,7,1,6790977476063,0,3,407,47277742442,311,18199924659,183,-13734578604124,447,8,1,6784223512857,0,4,439,54031705648,415,54031705648,319,20799913896,191,-15696661261856,479,8,1,1982344547351,0,3,415,38469063429696,351,20799913896,223,-15696661261856,511,9,1,1975590584145,0,4,479,60785668854] ++ [447,43277696358408,383,23399903133,255,-17658743919588,951,8,1,4815386891918,0,1,439,15804724673160,959,9,1,4808632928712,0,2,951,60785668854,447,17780315257305,1023,10,1,0,0,2,959,48086329287120,511,19755905841450]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023],41,1023,-26817383202761,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2590466819724,0,19744357579192,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] [⟨1,2583712856518,0,19737603615986,[(0, 6753963206)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩]) (HAppend.hAppend [⟨2,2583712856518,0,19737603615986,[(0, 6753963206)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] [⟨3,2576958893312,0,19724095689574,[(2, 13507926412),(1, 13507926412)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2576958893312,0,19724095689574,[(1, 13507926412)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2570204930106,0,19703833799956,[(5, 20261889618),(3, 20261889618)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2576958893312,0,19724095689574,[(1, 13507926412)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2570204930106,0,19703833799956,[(9, 20261889618),(3, 20261889618)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2570204930106,0,19703833799956,[(9, 20261889618),(5, 20261889618)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2563450966900,0,19676817947132,[(13, 27015852824),(11, 27015852824),(7, 27015852824)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4838248770774,0,31050806966502,[(7, -9072175362672)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4831494807568,0,31017037150472,[(23, 33769816030),(15, -11340219203340)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2570204930106,0,22230914961588,[(3, 20261889618)],[35,39,43,47,55,63,127,183,191,255,311,319,383,439,447,511,951,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2563450966900,0,22203899108764,[(35, 27015852824),(7, 27015852824)],[39,47,55,63,127,183,191,255,311,319,383,439,447,511,951,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2563450966900,0,22203899108764,[(35, 27015852824),(11, 27015852824)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,2556697003694,0,22170129292734,[(43, 33769816030),(39, 33769816030),(15, 33769816030)],[47,63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4831494807568,0,35818916115978,[(39, -11340219203340),(23, 33769816030)],[55,63,127,183,191,255,311,319,383,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,4824740844362,0,35778392336742,[(55, 40523779236),(47, -13608263044008),(31, 40523779236)],[63,127,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,22861878856,0,2165239578200,[(31, 28851797572272)],[95,127,223,255,351,383,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,16107915650,0,2117961835758,[(95, 47277742442),(63, 33660430500984)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,4835648781537,0,35852147907730,[(23, 12999946185)],[151,159,183,191,223,255,407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4828894818331,0,35811624128494,[(151, 40523779236),(31, 15599935422)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨22,4828894818331,0,40613503094000,[(151, 40523779236),(55, 15599935422)],[183,191,255,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4822140855125,0,40566225351558,[(183, 47277742442),(159, 47277742442),(63, 18199924659)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,20261889619,0,2151193627510,[(159, 33660430500984),(95, 18199924659)],[223,255,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,13507926413,0,2097161921862,[(223, 54031705648),(191, 38469063429696),(127, 20799913896)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,6800331428506,0,53534291730451,[(23, -9810413288660)],[279,287,311,319,351,383,407,415,439,447,479,511,951,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨27,6793577465300,0,53493767951215,[(279, 40523779236),(31, -11772495946392)],[287,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,6793577465300,0,58295646916721,[(279, 40523779236),(55, -11772495946392)],[311,319,383,439,447,511,951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨29,6786823502094,0,58248369174279,[(311, 47277742442),(287, 47277742442),(63, -13734578604124)],[319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1984944536588,0,19833337450231,[(287, 33660430500984),(95, -13734578604124)],[351,383,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1978190573382,0,19779305744583,[(351, 54031705648),(319, 38469063429696),(127, -15696661261856)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨32,6797731439269,0,58333032682442,[(279, 15599935422),(151, -11772495946392)],[407,415,439,447,479,511,951,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,6790977476063,0,58285754940000,[(407, 47277742442),(287, 18199924659),(159, -13734578604124)],[415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨34,6790977476063,0,63087633905506,[(407, 47277742442),(311, 18199924659),(183, -13734578604124)],[439,447,511,951,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,6784223512857,0,63033602199858,[(439, 54031705648),(415, 54031705648),(319, 20799913896),(191, -15696661261856)],[447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,1982344547351,0,19816691510304,[(415, 38469063429696),(351, 20799913896),(223, -15696661261856)],[479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨37,1975590584145,0,19755905841450,[(479, 60785668854),(447, 43277696358408),(383, 23399903133),(255, -17658743919588)],[511,1023]⟩] (List.replicate 439 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,4815386891918,0,48147114955974,[(439, 15804724673160)],[951,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨39,4808632928712,0,48086329287120,[(951, 60785668854),(447, 17780315257305)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨40,0,0,0,[(959, 48086329287120),(511, 19755905841450)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,951,959]⟩
def initial : Sparse.Cells := [(40, 754, 5999950152621099),(39, 214, -7122869298690335),(38, 28, -921912036666863),(37, 540, -7835844170515246),(36, 84, -1349235820777986),(35, 186, -9509797898610114),(34, 28, -1364444327515343),(33, 34, -1669404528230894),(32, 6, -279757136777517),(31, 135, -2253710814569525),(30, 25, -453151386839429),(29, 62, -3149581355884520),(28, 11, -528932849238705),(27, 14, -678520525400004),(26, 3, -136978344224571),(25, 135, -397085713183820),(24, 25, -142731528618327),(23, 62, -2357814249156013),(22, 11, -405157842479658),(21, 14, -519381230995515),(20, 3, -107508104520036),(19, 48, -283971056558840),(18, 11, -94796523807837),(17, 37, -1435130516454273),(16, 8, -297896108780706),(15, 18, -480889327584078),(14, 5, -133749217853505),(13, 5, -133749217853505),(12, 2, -53553718847050),(11, 11, -412166297102829),(10, 3, -107547104358591),(9, 8, -213998748565608),(8, 2, -53553718847050),(7, 3, -80330578270575),(6, 1, -26797121313143),(5, 3, -80330578270575),(4, 1, -26797121313143),(3, 2, -53594242626286),(2, 1, -26810629239555),(1, 1, -26810629239555),(0, 1, -26817383202761)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,34,[]⟩,⟨3,33,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,29,[]⟩]
def batchB004 : List Choice := [⟨9,36,[]⟩,⟨11,26,[]⟩,⟨13,25,[]⟩]
def batchB007 : List Choice := [⟨15,24,[]⟩,⟨23,25,[]⟩,⟨31,22,[]⟩,⟨35,9,[]⟩,⟨39,7,[]⟩]
def batchB012 : List Choice := [⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,20,[]⟩,⟨127,4,[]⟩,⟨151,5,[]⟩,⟨159,4,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨951,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 (Sparse.both passB007 passB012)))
end NOTTKernel.R05060

namespace NOTTKernel.R05060
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,23,439],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05060
