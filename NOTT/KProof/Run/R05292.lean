import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,31,479],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10027560403891,[],[[84555901071600000,4,5,6],[34184457609750000,7,6,7],[28679976141550000,7,7,8],[16358565346730000000,1,9],[1234897119871000000000,5,8,9],[27560403890000000,1,0],[27560403890000000,1,1],[27560403890000000,1,2],[27560403890000000,1,3],[27560403890000000,1,4],[27560403890000000,1,5],[27560403890000000,1,6],[27560403890000000,1,7],[27560403890000000,1,8]]⟩
def wire : List Int := ((([10,2,-16317919486088,34,0,0,0,1660660898170,0,0,1,1,0,1657904857781,0,1,0,2756040389,2,1,1,1657904857781,0,1,0,2756040389,3,2,1,1716705513373,0,2,2,-117601311184,1,-117601311184,5,2,1,1655148817392,0,1,1,5512080778,7,3,1,1713949472984] ++ [0,2,5,-176401966776,3,8268121167,9,2,1,1655148817392,0,1,1,5512080778,11,3,1,1713949472984,0,2,9,-176401966776,3,8268121167,13,3,1,1652392777003,0,2,9,8268121167,5,8268121167,15,4,1,1711193432595,0,3,13,-235202622368,11,11024161556,7,11024161556,23,4]) ++ ([1,1711193432595,0,1,7,11024161556,31,5,1,4567386708948,0,2,23,-14280966381765,15,-14280966381765,35,3,1,806833766288,0,1,3,2729615241255,39,4,1,804077725899,0,2,35,11024161556,7,3639486988340,43,4,1,804077725899,0,2,35,11024161556,11,3639486988340,47,5,1,801321685510] ++ [0,3,43,13780201945,39,13780201945,15,4549358735425,55,5,1,801321685510,0,2,39,13780201945,23,4549358735425,63,6,1,3657514961863,0,3,55,-17137159658118,47,-17137159658118,31,5459230482510,95,6,1,1080532528430,0,1,31,20921125083108,127,7,1,170660781345,0,2,95,6369102229595,63,24407979263626])) ++ (([159,6,1,4402238008381,0,1,31,990892203402,191,7,1,3492366261296,0,2,159,6369102229595,63,1156040903969,223,7,1,915383827863,0,2,159,24407979263626,95,1156040903969,255,8,1,5512080778,0,3,223,7278973976680,191,27894833444144,127,1321189604536,287,6,1,4962834042972,0,1,31,-2372684004144] ++ [319,7,1,4052962295887,0,2,287,6369102229595,63,-2768131338168,351,7,1,1475979862454,0,2,287,24407979263626,95,-2768131338168,383,8,1,566108115369,0,3,351,7278973976680,319,27894833444144,127,-3163578672192,415,7,1,4797685342405,0,2,287,1156040903969,159,-2768131338168,447,8,1,3887813595320,0,3]) ++ ([415,7278973976680,319,1321189604536,191,-3163578672192,479,8,1,1310831161887,0,3,415,27894833444144,351,1321189604536,223,-3163578672192,511,9,1,400959414802,0,4,479,8188845723765,447,31381687624662,383,1486338305103,255,-3559026006216,991,9,1,909871747085,0,1,479,3608634733218,1023,10,1,0,0,2,991,9098717470850] ++ [511,4009594148020])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023],34,1023,-16317919486088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1660660898170,0,11682151685809,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨1,1657904857781,0,11679395645420,[(0, 2756040389)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1657904857781,0,11679395645420,[(0, 2756040389)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] [⟨3,1716705513373,0,11796996956604,[(2, -117601311184),(1, -117601311184)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1655148817392,0,12519442575357,[(1, 5512080778)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1713949472984,0,12695844542133,[(5, -176401966776),(3, 8268121167)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1655148817392,0,12519442575357,[(1, 5512080778)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1713949472984,0,12695844542133,[(9, -176401966776),(3, 8268121167)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1652392777003,0,13356733464905,[(9, 8268121167),(5, 8268121167)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1711193432595,0,13591936087273,[(13, -235202622368),(11, 11024161556),(7, 11024161556)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1711193432595,0,13591936087273,[(7, 11024161556)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4567386708948,0,29061985059043,[(23, -14280966381765),(15, -14280966381765)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,806833766288,0,9067381715349,[(3, 2729615241255)],[35,39,43,47,55,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,804077725899,0,9056357553793,[(35, 11024161556),(7, 3639486988340)],[39,47,55,63,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,804077725899,0,9056357553793,[(35, 11024161556),(11, 3639486988340)],[43,47,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,801321685510,0,9042577351848,[(43, 13780201945),(39, 13780201945),(15, 4549358735425)],[47,63,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,801321685510,0,9042577351848,[(39, 13780201945),(23, 4549358735425)],[55,63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3657514961863,0,26179737009966,[(55, -17137159658118),(47, -17137159658118),(31, 5459230482510)],[63,127,191,255,319,383,447,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,1080532528430,0,8140859975935,[(31, 20921125083108)],[95,127,223,255,351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,170660781345,0,1771757746340,[(95, 6369102229595),(63, 24407979263626)],[127,255,383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,4402238008381,0,32137521382110,[(31, 990892203402)],[159,191,223,255,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3492366261296,0,28345401585948,[(159, 6369102229595),(63, 1156040903969)],[191,255,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,915383827863,0,7729542118484,[(159, 24407979263626),(95, 1156040903969)],[223,255,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,5512080778,0,450568141804,[(223, 7278973976680),(191, 27894833444144),(127, 1321189604536)],[255,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,4962834042972,0,37182885693429,[(31, -2372684004144)],[287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4052962295887,0,33390765897267,[(287, 6369102229595),(63, -2768131338168)],[319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1475979862454,0,12774906429803,[(287, 24407979263626),(95, -2768131338168)],[351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,566108115369,0,5495932453123,[(351, 7278973976680),(319, 27894833444144),(127, -3163578672192)],[383,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,4797685342405,0,40093273315929,[(287, 1156040903969),(159, -2768131338168)],[415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,3887813595320,0,35391281772682,[(415, 7278973976680),(319, 1321189604536),(191, -3163578672192)],[447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1310831161887,0,12198439871785,[(415, 27894833444144),(351, 1321189604536),(223, -3163578672192)],[479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,400959414802,0,4009594148020,[(479, 8188845723765),(447, 31381687624662),(383, 1486338305103),(255, -3559026006216)],[511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 479 (default : Site)) [⟨32,909871747085,0,9098717470850,[(479, 3608634733218)],[991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(991, 9098717470850),(511, 4009594148020)],[1023]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991]⟩
def initial : Sparse.Cells := [(33, 486, 1556670456197394),(32, 66, -285719790587682),(31, 420, -442154648459424),(30, 66, -523889682980070),(29, 118, -3351668244511554),(28, 22, -709072153158435),(27, 118, -521575175593302),(26, 22, -234068269525442),(25, 48, -1448246277417333),(24, 11, -364169248332626),(23, 118, -43947354121770),(22, 22, -153903036578929),(21, 48, -1266052566175258),(20, 11, -327169910049620),(19, 48, -186498285191183),(18, 11, -107937348372854),(17, 37, -1051716294098036),(16, 8, -101385833248714),(15, 18, -226746120758822),(14, 5, -65800836346253),(13, 5, -65800836346253),(12, 2, -27406299031256),(11, 11, -338069724287042),(10, 3, -49301974118461),(9, 8, -131677119969166),(8, 2, -32602766487508),(7, 3, -49335046603129),(6, 1, -16309651364921),(5, 3, -49335046603129),(4, 1, -16309651364921),(3, 2, -32865529513766),(2, 1, -16315163445699),(1, 1, -16315163445699),(0, 1, -16317919486088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,33,[]⟩,⟨5,14,[]⟩]
def batchB003 : List Choice := [⟨7,12,[]⟩,⟨9,10,[]⟩,⟨11,8,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨35,16,[]⟩,⟨39,9,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩]
def batchB016 : List Choice := [⟨95,10,[]⟩,⟨127,4,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB016))
end NOTTKernel.R05292

namespace NOTTKernel.R05292
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,31,479],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05292
