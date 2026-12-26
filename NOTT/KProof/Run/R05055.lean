import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,23,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064835119969,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[22848262116650000000,1,9],[798675054724000000000,5,8,9],[64835119970000000,1,0],[64835119970000000,1,1],[64835119970000000,1,2],[64835119970000000,1,3],[64835119970000000,1,4],[64835119970000000,1,5],[64835119970000000,1,6],[64835119970000000,1,7],[64835119970000000,1,8]]⟩
def wire : List Int := ((([10,2,-24020350466164,42,0,0,0,2343177819636,0,0,1,1,0,2336694307639,0,1,0,6483511997,2,1,1,2336694307639,0,1,0,6483511997,3,2,1,2330210795642,0,2,2,12967023994,1,12967023994,5,2,1,2330210795642,0,1,1,12967023994,7,3,1,2323727283645] ++ [0,2,5,19450535991,3,19450535991,9,2,1,2330210795642,0,1,1,12967023994,11,3,1,2323727283645,0,2,9,19450535991,3,19450535991,13,3,1,2323727283645,0,2,9,19450535991,5,19450535991,15,4,1,2317243771648,0,3,13,25934047988,11,25934047988,7,25934047988,23,4]) ++ ([1,4836626063519,0,1,7,-10051595119496,31,5,1,4830142551522,0,2,23,32417559985,15,-12564493899370,35,3,1,2323727283645,0,1,3,19450535991,39,4,1,2317243771648,0,2,35,25934047988,7,25934047988,43,4,1,2317243771648,0,2,35,25934047988,11,25934047988,47,5,1,2310760259651] ++ [0,3,43,32417559985,39,32417559985,15,32417559985,55,5,1,4830142551522,0,2,39,-12564493899370,23,32417559985,63,6,1,4823659039525,0,3,55,38901071982,47,-15077392679244,31,38901071982,95,6,1,21780074019,0,1,31,28850174865018,127,7,1,15296562022,0,2,95,45384583979,63,33658537342521])) ++ (([151,5,1,4834296525491,0,1,23,11647690140,159,6,1,4827813013494,0,2,151,38901071982,31,13977228168,183,6,1,4827813013494,0,2,151,38901071982,55,13977228168,191,7,1,4821329501497,0,3,183,45384583979,159,45384583979,63,16306766196,223,7,1,19450535991,0,2,159,33658537342521] ++ [95,16306766196,255,8,1,12967023994,0,3,223,51868095976,191,38466899820024,127,18636304224,279,5,1,6309810196466,0,1,23,-7365920664735,287,6,1,6303326684469,0,2,279,38901071982,31,-8839104797682,311,6,1,6303326684469,0,2,279,38901071982,55,-8839104797682,319,7,1,6296843172472,0,3]) ++ ([311,45384583979,287,45384583979,63,-10312288930629,351,7,1,1494964206966,0,2,287,33658537342521,95,-10312288930629,383,8,1,1488480694969,0,3,351,51868095976,319,38466899820024,127,-11785473063576,407,6,1,6307480658438,0,2,279,13977228168,151,-8839104797682,415,7,1,6300997146441,0,3,407,45384583979,287,16306766196] ++ ([159,-10312288930629,439,7,1,6300997146441,0,3,407,45384583979,311,16306766196,183,-10312288930629,447,8,1,6294513634444,0,4,439,51868095976,415,51868095976,319,18636304224,191,-11785473063576,479,8,1,1492634668938,0,3,415,38466899820024,351,18636304224,223,-11785473063576,511,9,1,1486151156941,0,4,479,58351607973] ++ [447,43275262297527,383,20965842252,255,-13258657196523,831,8,1,4810692015531,0,1,319,11889209255528,895,9,1,2329538028,0,2,831,43275262297527,383,13375360412469,959,9,1,4808362477503,0,2,831,20965842252,447,13375360412469,1023,10,1,0,0,3,959,48083624775030,895,23295380280,511,14861511569410]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023],42,1023,-24020350466164,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2343177819636,0,18009083398770,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] [⟨1,2336694307639,0,18002599886773,[(0, 6483511997)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2336694307639,0,18002599886773,[(0, 6483511997)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend [⟨3,2330210795642,0,17989632862779,[(2, 12967023994),(1, 12967023994)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2330210795642,0,17989632862779,[(1, 12967023994)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2323727283645,0,17970182326788,[(5, 19450535991),(3, 19450535991)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2330210795642,0,17989632862779,[(1, 12967023994)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2323727283645,0,17970182326788,[(9, 19450535991),(3, 19450535991)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2323727283645,0,17970182326788,[(9, 19450535991),(5, 19450535991)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2317243771648,0,17944248278800,[(13, 25934047988),(11, 25934047988),(7, 25934047988)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4836626063519,0,30541159738155,[(7, -10051595119496)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4830142551522,0,30508742178170,[(23, 32417559985),(15, -12564493899370)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2323727283645,0,20252679000423,[(3, 19450535991)],[35,39,43,47,55,63,127,183,191,255,311,319,383,439,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,2317243771648,0,20226744952435,[(35, 25934047988),(7, 25934047988)],[39,47,55,63,127,183,191,255,311,319,383,439,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2317243771648,0,20226744952435,[(35, 25934047988),(11, 25934047988)],[43,47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2310760259651,0,20194327392450,[(43, 32417559985),(39, 32417559985),(15, 32417559985)],[47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4830142551522,0,35310621143676,[(39, -12564493899370),(23, 32417559985)],[55,63,127,183,191,255,311,319,383,439,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4823659039525,0,35271720071694,[(55, 38901071982),(47, -15077392679244),(31, 38901071982)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,21780074019,0,1658567313152,[(31, 28850174865018)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,15296562022,0,1613182729173,[(95, 45384583979),(63, 33658537342521)],[127,255,383,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,4834296525491,0,35352160883366,[(23, 11647690140)],[151,159,183,191,223,255,407,415,439,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4827813013494,0,35313259811384,[(151, 38901071982),(31, 13977228168)],[159,191,223,255,415,447,479,511,959,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,4827813013494,0,40115138776890,[(151, 38901071982),(55, 13977228168)],[183,191,255,439,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4821329501497,0,40069754192911,[(183, 45384583979),(159, 45384583979),(63, 16306766196)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,19450535991,0,1654722468863,[(159, 33658537342521),(95, 16306766196)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,12967023994,0,1602854372887,[(223, 51868095976),(191, 38466899820024),(127, 18636304224)],[255,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,6309810196466,0,47147962303228,[(23, -7365920664735)],[279,287,311,319,351,383,407,415,439,447,479,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6303326684469,0,47109061231246,[(279, 38901071982),(31, -8839104797682)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨28,6303326684469,0,51910940196752,[(279, 38901071982),(55, -8839104797682)],[311,319,383,439,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨29,6296843172472,0,51865555612773,[(311, 45384583979),(287, 45384583979),(63, -10312288930629)],[319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,1494964206966,0,13450523888725,[(287, 33658537342521),(95, -10312288930629)],[351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,1488480694969,0,13398655792749,[(351, 51868095976),(319, 38466899820024),(127, -11785473063576)],[383,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨32,6307480658438,0,53432147581386,[(279, 13977228168),(151, -8839104797682)],[407,415,439,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨33,6300997146441,0,53386762997407,[(407, 45384583979),(287, 16306766196),(159, -10312288930629)],[415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨34,6300997146441,0,58188641962913,[(407, 45384583979),(311, 16306766196),(183, -10312288930629)],[439,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨35,6294513634444,0,58136773866937,[(439, 51868095976),(415, 51868095976),(319, 18636304224),(191, -11785473063576)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,1492634668938,0,14919863177383,[(415, 38466899820024),(351, 18636304224),(223, -11785473063576)],[479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨37,1486151156941,0,14861511569410,[(479, 58351607973),(447, 43275262297527),(383, 20965842252),(255, -13258657196523)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 319 (default : Site)) (HAppend.hAppend [⟨38,4810692015531,0,43298557677807,[(319, 11889209255528)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨39,2329538028,0,23295380280,[(831, 43275262297527),(383, 13375360412469)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨40,4808362477503,0,48083624775030,[(831, 20965842252),(447, 13375360412469)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨41,0,0,0,[(959, 48083624775030),(895, 23295380280),(511, 14861511569410)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(41, 985, 7522577144395044),(40, 248, -8210999348677782),(39, 197, 790294333416592),(38, 62, -2118189949625082),(37, 540, -5011262221947766),(36, 84, -930197042434122),(35, 186, -8581926317991558),(34, 28, -1231552519327155),(33, 34, -1508035904002380),(32, 6, -252736468714395),(31, 135, -1580255635088315),(30, 25, -334497986671404),(29, 62, -2855320923467818),(28, 11, -479394957789648),(27, 14, -615472299919386),(26, 3, -124196895535239),(25, 135, -185895216016940),(24, 25, -101366826657354),(23, 62, -2260688914064893),(22, 11, -386437596518223),(21, 14, -495955692570411),(20, 3, -102064190470614),(19, 48, -210978509138333),(18, 11, -76810031310393),(17, 37, -1380033589924986),(16, 8, -284601927088899),(15, 18, -430615760151762),(14, 5, -119777576730970),(13, 5, -119777576730970),(12, 2, -47962898788364),(11, 11, -394161954825591),(10, 3, -102099133541034),(9, 8, -191644122769552),(8, 2, -47962898788364),(7, 3, -71944348182546),(6, 1, -24000899930173),(5, 3, -71944348182546),(4, 1, -24000899930173),(3, 2, -48001799860346),(2, 1, -24013866954167),(1, 1, -24013866954167),(0, 1, -24020350466164)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,28,[]⟩,⟨5,26,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,28,[]⟩,⟨11,26,[]⟩]
def batchB006 : List Choice := [⟨13,25,[]⟩,⟨15,24,[]⟩,⟨23,15,[]⟩,⟨31,22,[]⟩]
def batchB010 : List Choice := [⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,0,[]⟩,⟨63,4,[]⟩,⟨95,21,[]⟩,⟨127,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB006 batchB010))⟩
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB006 passB010))
end NOTTKernel.R05055

namespace NOTTKernel.R05055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,23,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05055
