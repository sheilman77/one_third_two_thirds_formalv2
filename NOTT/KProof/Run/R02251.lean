import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,5,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039811934160,[],[[242677257605200000,4,4,5],[36668078163260000,7,5,6],[26713608591180000000,1,7],[1000423448978000000000,5,6,7],[239611791296000,13,3,5,6],[49764917700000000,1,0],[49764917700000000,1,1],[49764917700000000,1,2],[49764917700000000,1,3],[49764917700000000,1,4],[49764917700000000,1,5],[49764917700000000,1,6]]⟩
def wire : List Int := ((([8,2,-22698312493357,36,0,0,0,2706196301506,0,0,1,1,0,2701219809736,0,1,0,4976491770,2,1,1,2701219809736,0,1,0,4976491770,3,2,1,2872912361503,0,2,2,-343385103534,1,-343385103534,5,2,1,4784720893229,0,1,1,-4167002166986,7,3,1,4956413444996] ++ [0,2,5,-515077655301,3,-6250503250479,9,2,1,2456631526670,0,1,1,489176566132,11,3,1,2628324078437,0,2,9,-515077655301,3,733764849198,13,3,1,4540132610163,0,2,9,-6250503250479,5,733764849198,15,4,1,4711825161930,0,3,13,-686770207068,11,-8334004333972,7,978353132264,19,3]) ++ ([1,264494250145,0,1,3,7825254334074,23,4,1,2347995333638,0,2,19,-8334004333972,7,10433672445432,27,4,1,19905967079,0,2,19,978353132264,11,10433672445432,31,5,1,2103407050572,0,3,27,-10417505417465,23,1222941415330,15,13042090556790,37,3,1,2691266826197,0,1,5,6280362201096,39,4] ++ [1,2862959377964,0,2,37,-686770207068,7,8373816268128,45,4,1,2446678543131,0,2,37,978353132264,13,8373816268128,47,5,1,2618371094898,0,3,45,-858462758835,39,1222941415330,15,10467270335160,55,5,1,254541266606,0,2,39,13042090556790,23,10467270335160,63,6,1,9952983540,0,3,55,1467529698396])) ++ (([47,15650508668148,31,12560724402192,69,3,1,6445705319829,0,1,5,-4982953279800,71,4,1,6617397871596,0,2,69,-686770207068,7,-6643937706400,77,4,1,6201117036763,0,2,69,978353132264,13,-6643937706400,79,5,1,6372809588530,0,3,77,-858462758835,71,1222941415330,15,-8304922133000,87,5,1,4008979760238] ++ [0,2,71,13042090556790,23,-8304922133000,95,6,1,3764391477172,0,3,87,1467529698396,79,15650508668148,31,-9965906559600,101,4,1,4352251252797,0,2,69,8373816268128,37,-6643937706400,103,5,1,4523943804564,0,3,101,-858462758835,71,10467270335160,39,-8304922133000,109,5,1,4107662969731,0,3,101,1222941415330]) ++ ([77,10467270335160,45,-8304922133000,111,6,1,4279355521498,0,4,109,-1030155310602,103,1467529698396,79,12560724402192,47,-9965906559600,119,6,1,1915525693206,0,3,103,15650508668148,87,12560724402192,55,-9965906559600,127,7,1,1670937410140,0,4,119,1712117981462,111,18258926779506,95,14654178469224,63,-11626890986200,207,6,1,4701872178390] ++ [0,1,79,10025624460840,223,7,1,2093454067032,0,2,207,18258926779506,95,11696561870980,239,7,1,2608418111358,0,2,207,14654178469224,111,11696561870980,255,8,1,0,0,3,239,20867344890864,223,16747632536256,127,13367499281120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,207,223,239,255],36,255,-22698312493357,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2706196301506,0,12349026134221,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,207,223,239,255]⟩] [⟨1,2701219809736,0,12344049642451,[(0, 4976491770)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2701219809736,0,12344049642451,[(0, 4976491770)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨3,2872912361503,0,12687434745985,[(2, -343385103534),(1, -343385103534)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4784720893229,0,21843820544134,[(1, -4167002166986)],[5,7,13,15,23,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4956413444996,0,24109080773908,[(5, -515077655301),(3, -6250503250479)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2456631526670,0,13802422069778,[(1, 489176566132)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2628324078437,0,14317499725079,[(9, -515077655301),(3, 733764849198)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4540132610163,0,24906470472361,[(9, -6250503250479),(5, 733764849198)],[13,15,31,45,47,63,77,79,95,109,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4711825161930,0,27343423253902,[(13, -686770207068),(11, -8334004333972),(7, 978353132264)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,264494250145,0,4862180411911,[(3, 7825254334074)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2347995333638,0,13675408328476,[(19, -8334004333972),(7, 10433672445432)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,19905967079,0,3883827279647,[(19, 978353132264),(11, 10433672445432)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2103407050572,0,14301332697112,[(27, -10417505417465),(23, 1222941415330),(15, 13042090556790)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2691266826197,0,15563458343038,[(5, 6280362201096)],[37,39,45,47,55,63,101,103,109,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,2862959377964,0,16250228550106,[(37, -686770207068),(7, 8373816268128)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2446678543131,0,16532654204233,[(37, 978353132264),(13, 8373816268128)],[45,47,63,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,2618371094898,0,17391116963068,[(45, -858462758835),(39, 1222941415330),(15, 10467270335160)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,254541266606,0,3208137993316,[(39, 13042090556790),(23, 10467270335160)],[55,63,119,127,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,9952983540,0,1740608294920,[(55, 1467529698396),(47, 15650508668148),(31, 12560724402192)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,6445705319829,0,38245479440023,[(5, -4982953279800)],[69,71,77,79,87,95,101,103,109,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6617397871596,0,40682432221564,[(69, -686770207068),(7, -6643937706400)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,6201117036763,0,41063541085184,[(69, 978353132264),(13, -6643937706400)],[77,79,95,109,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,6372809588530,0,43672186418492,[(77, -858462758835),(71, 1222941415330),(15, -8304922133000)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4008979760238,0,27640341664774,[(71, 13042090556790),(23, -8304922133000)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3764391477172,0,28021677750344,[(87, 1467529698396),(79, 15650508668148),(31, -9965906559600)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨26,4352251252797,0,29871663171895,[(69, 8373816268128),(37, -6643937706400)],[101,103,109,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,4523943804564,0,30730125930730,[(101, -858462758835),(71, 10467270335160),(39, -8304922133000)],[103,111,119,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨28,4107662969731,0,30596270750024,[(101, 1222941415330),(77, 10467270335160),(45, -8304922133000)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,4279355521498,0,31626426060626,[(109, -1030155310602),(103, 1467529698396),(79, 12560724402192),(47, -9965906559600)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,1915525693206,0,15079617262582,[(103, 15650508668148),(87, 12560724402192),(55, -9965906559600)],[119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1670937410140,0,13367499281120,[(119, 1712117981462),(111, 18258926779506),(95, 14654178469224),(63, -11626890986200)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨32,4701872178390,0,35006559315762,[(79, 10025624460840)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2093454067032,0,16747632536256,[(207, 18258926779506),(95, 11696561870980)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,2608418111358,0,20867344890864,[(207, 14654178469224),(111, 11696561870980)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(239, 20867344890864),(223, 16747632536256),(127, 13367499281120)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,69,71,77,79,87,95,101,103,109,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(35, 280, 1085468408577342),(34, 63, -835112882413921),(33, 57, -649698885177051),(32, 15, -382181165972763),(31, 160, -1837777491501910),(30, 28, -393247390080756),(29, 48, -1234179363286558),(28, 8, -197929737455466),(27, 10, -264267822778102),(26, 2, -50693388854122),(25, 42, -1032657219478038),(24, 9, -229507777156371),(23, 15, -532565532885363),(22, 3, -98734049734218),(21, 4, -138411739309715),(20, 1, -31843291448373),(19, 42, -229207381840790),(18, 9, -79330237411091),(17, 15, -284772592305651),(16, 3, -57435226304266),(15, 4, -82095161905235),(14, 1, -20579975967477),(13, 18, -339162988671288),(12, 5, -64490359543872),(11, 5, -101739789408816),(10, 2, -30422933542094),(9, 8, -231296744162245),(8, 2, -54581236005309),(7, 3, -67325149602602),(6, 1, -22204159435455),(5, 3, -85949864535074),(4, 1, -26860338168573),(3, 2, -46073442210242),(2, 1, -22693336001587),(1, 1, -22693336001587),(0, 1, -22698312493357)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,59,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩,⟨5,14,[]⟩,⟨7,10,[]⟩,⟨9,17,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,42,[]⟩,⟨23,14,[]⟩,⟨27,8,[]⟩]
def batchB011 : List Choice := [⟨31,4,[]⟩,⟨37,8,[]⟩,⟨39,6,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB005 batchB011))⟩
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB005 passB011))
end NOTTKernel.R02251

namespace NOTTKernel.R02251
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,5,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02251
