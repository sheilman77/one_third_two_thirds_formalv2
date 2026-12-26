import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,415],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036308146720,[],[[102004745121100000,4,5,6],[32136256854600000,7,6,7],[299331751626300000,4,7,8],[17207959097660000000,1,9],[1055844251972000000000,5,8,9],[36308146720000000,1,0],[36308146720000000,1,1],[36308146720000000,1,2],[36308146720000000,1,3],[36308146720000000,1,4],[36308146720000000,1,5],[36308146720000000,1,6],[36308146720000000,1,7],[36308146720000000,1,8]]⟩
def wire : List Int := ((([10,2,-17124652343842,39,0,0,0,1753473241809,0,0,1,1,0,1749842427137,0,1,0,3630814672,2,1,1,1824101881586,0,1,0,-70628639777,3,2,1,1820471066914,0,2,2,7261629344,1,-141257279554,5,2,1,1746211612465,0,1,1,7261629344,7,3,1,1816840252242] ++ [0,2,5,-211885919331,3,10892444016,9,2,1,1746211612465,0,1,1,7261629344,11,3,1,1816840252242,0,2,9,-211885919331,3,10892444016,13,3,1,1742580797793,0,2,9,10892444016,5,10892444016,15,4,1,1813209437570,0,3,13,-282514559108,11,14523258688,7,14523258688,23,4]) ++ ([1,2829869616876,0,1,7,-4052117458536,31,5,1,4174256023809,0,2,23,-6721932034665,15,-11805232931195,34,2,1,726164161255,0,1,2,2195875440662,35,3,1,722533346583,0,2,34,10892444016,3,3293813160993,39,4,1,718902531911,0,2,35,14523258688,7,4391750881324,43,4,1,718902531911] ++ [0,2,35,14523258688,11,4391750881324,47,5,1,715271717239,0,3,43,18154073360,39,18154073360,15,5489688601655,55,5,1,1731931896545,0,2,39,-5065146823170,23,5489688601655,63,6,1,3076318303478,0,3,55,-8066318441598,47,-14166279517434,31,6587626321986,95,6,1,1104040856319,0,1,31,18421291004940])) ++ (([127,7,1,6103135988,0,2,95,7685564042317,63,21491506172430,151,5,1,2828633456218,0,1,23,6180803290,159,6,1,4173019863151,0,2,151,-8066318441598,31,7416963948,183,6,1,1730695735887,0,2,151,6587626321986,55,7416963948,191,7,1,3075082142820,0,3,183,-9410704848531,159,7685564042317] ++ [63,8653124606,223,7,1,1102804695661,0,2,159,21491506172430,95,8653124606,255,8,1,4866975330,0,3,223,8783501762648,191,24561721339920,127,9889285264,287,6,1,4834340706273,0,1,31,-3960508094784,319,7,1,3736402985942,0,2,287,7685564042317,63,-4620592777248,351,7,1,1764125538783,0,2]) ++ ([287,21491506172430,95,-4620592777248,383,8,1,666187818452,0,3,351,8783501762648,319,24561721339920,127,-5280677459712,415,7,1,4833104545615,0,2,287,8653124606,159,-4620592777248,447,8,1,3735166825284,0,3,415,8783501762648,319,9889285264,191,-5280677459712,479,8,1,1762889378125,0,3,415,24561721339920,351,9889285264] ++ ([223,-5280677459712,511,9,1,664951657794,0,4,479,9881439482979,447,27631936507410,383,11125445922,255,-5940762142176,927,8,1,4168152887821,0,1,415,5319613262352,959,9,1,3070215167490,0,2,927,9881439482979,447,5984564920146,991,9,1,1097937720331,0,2,927,27631936507410,479,5984564920146,1023,10,1,0] ++ [0,3,991,10979377203310,959,30702151674900,511,6649516577940]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023],39,1023,-17124652343842,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1753473241809,0,10212686952973,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨1,1749842427137,0,11229103589511,[(0, 3630814672)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend [⟨2,1824101881586,0,10283315592750,[(0, -70628639777)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] [⟨3,1820471066914,0,11370360869065,[(2, 7261629344),(1, -141257279554)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1746211612465,0,12241889411377,[(1, 7261629344)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1816840252242,0,12453775330708,[(5, -211885919331),(3, 10892444016)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1746211612465,0,12241889411377,[(1, 7261629344)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1816840252242,0,12453775330708,[(9, -211885919331),(3, 10892444016)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1742580797793,0,13251044418571,[(9, 10892444016),(5, 10892444016)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1813209437570,0,13533558977679,[(13, -282514559108),(11, 14523258688),(7, 14523258688)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2829869616876,0,19633520053515,[(7, -4052117458536)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4174256023809,0,26825498768285,[(23, -6721932034665),(15, -11805232931195)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,726164161255,0,8087440152088,[(2, 2195875440662)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,722533346583,0,8076547708072,[(34, 10892444016),(3, 3293813160993)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,718902531911,0,8062024449384,[(35, 14523258688),(7, 4391750881324)],[39,47,55,63,127,183,191,255,319,383,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,718902531911,0,8062024449384,[(35, 14523258688),(11, 4391750881324)],[43,47,63,127,191,255,319,383,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,715271717239,0,8043870376024,[(43, 18154073360),(39, 18154073360),(15, 5489688601655)],[47,63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1731931896545,0,14143831451860,[(39, -5065146823170),(23, 5489688601655)],[55,63,127,183,191,255,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3076318303478,0,22210149893458,[(55, -8066318441598),(47, -14166279517434),(31, 6587626321986)],[63,127,191,255,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1104040856319,0,8404207763345,[(31, 18421291004940)],[95,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6103135988,0,718643721028,[(95, 7685564042317),(63, 21491506172430)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨21,2828633456218,0,22447397249139,[(23, 6180803290)],[151,159,183,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4173019863151,0,30983762370842,[(151, -8066318441598),(31, 7416963948)],[159,191,223,255,415,447,479,511,927,959,991,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨23,1730695735887,0,15859770927153,[(151, 6587626321986),(55, 7416963948)],[183,191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3075082142820,0,25270475775684,[(183, -9410704848531),(159, 7685564042317),(63, 8653124606)],[191,255,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1102804695661,0,9492256198412,[(159, 21491506172430),(95, 8653124606)],[223,255,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4866975330,0,708754435764,[(223, 8783501762648),(191, 24561721339920),(127, 9889285264)],[255,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,4834340706273,0,36935649958940,[(31, -3960508094784)],[287,319,351,383,415,447,479,511,927,959,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨28,3736402985942,0,31222363363782,[(287, 7685564042317),(63, -4620592777248)],[319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,1764125538783,0,15444143786510,[(287, 21491506172430),(95, -4620592777248)],[351,383,479,511,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,666187818452,0,6660642023862,[(351, 8783501762648),(319, 24561721339920),(127, -5280677459712)],[383,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,4833104545615,0,41092677400839,[(287, 8653124606),(159, -4620592777248)],[415,447,479,511,927,959,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,3735166825284,0,34281453085350,[(415, 8783501762648),(319, 9889285264),(191, -5280677459712)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,1762889378125,0,16530956060919,[(415, 24561721339920),(351, 9889285264),(223, -5280677459712)],[479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,664951657794,0,6649516577940,[(479, 9881439482979),(447, 27631936507410),(383, 11125445922),(255, -5940762142176)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 415 (default : Site)) (HAppend.hAppend [⟨35,4168152887821,0,38611313710720,[(415, 5319613262352)],[927,959,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,3070215167490,0,30702151674900,[(927, 9881439482979),(447, 5984564920146)],[959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,1097937720331,0,10979377203310,[(927, 27631936507410),(479, 5984564920146)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(991, 10979377203310),(959, 30702151674900),(511, 6649516577940)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,927,959,991]⟩
def initial : Sparse.Cells := [(38, 744, 3199468642227985),(37, 97, -428846118991174),(36, 167, -3663752411704811),(35, 25, -696597937154344),(34, 480, -2091959702916600),(33, 72, -853935268772592),(32, 142, -4063998680285674),(31, 25, -829588268713144),(30, 124, -775068275756956),(29, 22, -288771568019768),(28, 51, -1476775366245068),(27, 11, -360275702731867),(26, 142, -191947436033422),(25, 25, -217819093320688),(24, 66, -1629202230601134),(23, 12, -203281185636201),(22, 14, -404719451470471),(21, 3, -63891969059862),(20, 51, -186091618160984),(19, 11, -114075912634903),(18, 40, -1016217156888768),(17, 9, -159218848217829),(16, 20, -256829628200480),(15, 6, -81386521614042),(14, 6, -81386521614042),(13, 3, -42851184939954),(12, 1, -14999405542957),(11, 11, -316710113689243),(10, 3, -63910511469732),(9, 8, -138191942665956),(8, 2, -34205734911620),(7, 3, -51754159094124),(6, 1, -17113759899826),(5, 3, -51754159094124),(4, 1, -17113759899826),(3, 2, -34450298162999),(2, 1, -17195280983619),(1, 1, -17121021529170),(0, 1, -17124652343842)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩,⟨5,26,[]⟩,⟨7,18,[]⟩]
def batchB004 : List Choice := [⟨9,24,[]⟩,⟨11,16,[]⟩,⟨13,9,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩]
def batchB010 : List Choice := [⟨34,60,[]⟩]
def batchB011 : List Choice := [⟨35,40,[]⟩,⟨39,17,[]⟩,⟨43,19,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩]
def batchB017 : List Choice := [⟨95,10,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨927,0,[]⟩,⟨959,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004)) (HAppend.hAppend batchB010 (HAppend.hAppend batchB011 batchB017)))⟩
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB004)) (Sparse.both passB010 (Sparse.both passB011 passB017)))
end NOTTKernel.R04059

namespace NOTTKernel.R04059
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,415],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04059
