import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,7,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012506910983,[],[[251123330745700000,0,4,5],[109521338326600000,4,3,4],[148262571189800000,4,4,5],[24554637986890000,7,5,6],[14841890757710000000,1,7],[972838086791000000000,5,6,7],[15633638730000000,1,0],[15633638730000000,1,1],[15633638730000000,1,2],[15633638730000000,1,3],[15633638730000000,1,4],[15633638730000000,1,5],[15633638730000000,1,6]]⟩
def wire : List Int := (([8,2,-12968106337800,29,0,0,0,1495132622878,0,0,1,1,0,1573300793307,0,1,0,-78168170429,2,1,1,1681235945133,0,1,0,-186103322255,3,2,1,1759404115562,0,2,2,-156336340858,1,-372206644510,5,2,1,1571737429434,0,1,1,3126727746,7,3,1,3448919517472] ++ ([0,2,5,-5631546264114,3,-5068546205730,9,2,1,396792511867,0,1,1,2353016562880,11,3,1,582895834122,0,2,9,-558309966765,3,3529524844320,13,3,1,395229147994,0,2,9,4690091619,5,3529524844320,15,4,1,2272411236032,0,3,13,-7508728352152,11,-6758061607640,7,4706033125760,18,2] ++ [1,1104593566501,0,1,2,1153284757264,19,3,1,1182761736930,0,2,18,-234504511287,3,1729927135896,23,4,1,2872277138840,0,2,19,-6758061607640,7,2306569514528,27,4,1,6253455490,0,2,19,4706033125760,11,2306569514528,31,5,1,1695768857400,0,3,27,-8447577009550,23,5882541407200,15,2883211893160])) ++ (([39,4,1,1756277387818,0,1,7,9281801826073,47,5,1,579769106378,0,2,39,5882541407200,15,10974443955727,55,5,1,1179635009186,0,2,39,2883211893160,23,8463210648270,63,6,1,3126727746,0,3,55,7059049688640,47,3459854271792,31,10155852777924,71,4,1,3957143778706,0,1,7,-2032897044936] ++ [79,5,1,2780635497266,0,2,71,5882541407200,15,-2541121306170,87,5,1,3380501400074,0,2,71,2883211893160,23,-2541121306170,95,6,1,2203993118634,0,3,87,7059049688640,79,3459854271792,31,-3049345567404,103,5,1,2264501649052,0,2,71,10974443955727,39,-2541121306170,111,6,1,1087993367612,0,3]) ++ ([103,7059049688640,79,12667086085381,47,-3049345567404,119,6,1,1687859270420,0,3,103,3459854271792,87,10155852777924,55,-3049345567404,127,7,1,511350988980,0,4,119,8235557970080,111,4036496650424,95,11848494907578,63,-3557569828638,239,7,1,576642378632,0,1,111,3579456922860,255,8,1,0,0,2,239,4613139029056] ++ [127,4090807911840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255],29,255,-12968106337800,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1495132622878,0,6264621791790,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1573300793307,0,6342789962219,[(0, -78168170429)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1681235945133,0,7866327223313,[(0, -186103322255)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,1759404115562,0,8077608210424,[(2, -156336340858),(1, -372206644510)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1571737429434,0,9593099246454,[(1, 3126727746)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3448919517472,0,18278335880046,[(5, -5631546264114),(3, -5068546205730)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,396792511867,0,3989773399339,[(1, 2353016562880)],[9,11,13,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,582895834122,0,4548083366104,[(9, -558309966765),(3, 3529524844320)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,395229147994,0,6063574402134,[(9, 4690091619),(5, 3529524844320)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2272411236032,0,13572302754286,[(13, -7508728352152),(11, -6758061607640),(7, 4706033125760)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,1104593566501,0,6713042466049,[(2, 1153284757264)],[18,19,23,27,31,55,63,87,95,119,127,255]⟩] [⟨11,1182761736930,0,6947546977336,[(18, -234504511287),(3, 1729927135896)],[19,23,27,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2872277138840,0,16055498420112,[(19, -6758061607640),(7, 2306569514528)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6253455490,0,2241513851576,[(19, 4706033125760),(11, 2306569514528)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1695768857400,0,10689090861126,[(27, -8447577009550),(23, 5882541407200),(15, 2883211893160)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1756277387818,0,9875633762194,[(7, 9281801826073)],[39,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,579769106378,0,3993092354994,[(39, 5882541407200),(15, 10974443955727)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1179635009186,0,7592287771842,[(39, 2883211893160),(23, 8463210648270)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3126727746,0,533238083202,[(55, 7059049688640),(47, 3459854271792),(31, 10155852777924)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3957143778706,0,25281698498410,[(7, -2032897044936)],[71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2780635497266,0,19399157091210,[(71, 5882541407200),(15, -2541121306170)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3380501400074,0,22482218659844,[(71, 2883211893160),(23, -2541121306170)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2203993118634,0,15939302819418,[(87, 7059049688640),(79, 3459854271792),(31, -3049345567404)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2264501649052,0,15186354250904,[(71, 10974443955727),(39, -2541121306170)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1087993367612,0,8127304562264,[(103, 7059049688640),(79, 12667086085381),(47, -3049345567404)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1687859270420,0,12326365881920,[(103, 3459854271792),(87, 10155852777924),(55, -3049345567404)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,511350988980,0,4090807911840,[(119, 8235557970080),(111, 4036496650424),(95, 11848494907578),(63, -3557569828638)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,576642378632,0,4613139029056,[(111, 3579456922860)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 4613139029056),(127, 4090807911840)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(28, 160, 188657942052601),(27, 28, -57909974347364),(26, 132, -422586620776483),(25, 24, -224620144236317),(24, 28, -158134768187444),(23, 6, -64034944927336),(22, 40, -594143341479272),(21, 9, -172636489087040),(20, 11, -192158942898949),(19, 3, -61639504744517),(18, 40, -88000667524842),(17, 9, -72666400747373),(16, 11, -50090324190746),(15, 3, -27695408131490),(14, 20, -269950842332675),(13, 6, -45388339752200),(12, 6, -104399892184983),(11, 3, -35504602295938),(10, 1, -12000924902791),(9, 8, -127838091926672),(8, 2, -20202190789893),(7, 3, -30921545377126),(6, 1, -10693257945349),(5, 3, -55540813609709),(4, 1, -13043147780483),(3, 2, -26729027153652),(2, 1, -13154209660055),(1, 1, -13046274508229),(0, 1, -12968106337800)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,36,[]⟩,⟨3,23,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩]
def batchB004 : List Choice := [⟨9,32,[]⟩,⟨11,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨18,15,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩]
def batchB011 : List Choice := [⟨27,8,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R02021

namespace NOTTKernel.R02021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,7,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02021
