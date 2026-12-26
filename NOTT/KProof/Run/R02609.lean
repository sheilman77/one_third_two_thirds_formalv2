import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,7,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018912993480,[],[[106865889934200000,4,3,4],[228505226665400000,4,4,5],[33231444170020000,7,5,6],[22874163908390000000,1,7],[1038092150348000000000,5,6,7],[23641241850000000,1,0],[23641241850000000,1,1],[23641241850000000,1,2],[23641241850000000,1,3],[23641241850000000,1,4],[23641241850000000,1,5],[23641241850000000,1,6]]⟩
def wire : List Int := (([8,2,-19087555532714,30,0,0,0,2303965260131,0,0,1,1,0,2379399503819,0,1,0,-75434243688,2,1,1,2301601135946,0,1,0,2364124185,3,2,1,2621185552519,0,2,2,-639168833146,1,-483572097400,5,2,1,2377035379634,0,1,1,4728248370,7,3,1,4649232928541] ++ ([0,2,5,-6816592646721,3,-6084142128066,9,2,1,1230578112420,0,1,1,2297642782798,11,3,1,1472364161120,0,2,9,-725358146100,3,3446464174197,13,3,1,1228213988235,0,2,9,7092372555,5,3446464174197,15,4,1,3500411537142,0,3,13,-9088790195628,11,-8112189504088,7,4595285565596,19,3] ++ [1,1158277888138,0,1,3,4388722993143,23,4,1,3186325264160,0,2,19,-8112189504088,7,5851630657524,27,4,1,9456496739,0,2,19,4595285565596,11,5851630657524,31,5,1,2037503872761,0,3,27,-10140236880110,23,5744106956995,15,7314538321905,39,4,1,2616457304150,0,1,7,8131102497564,47,5])) ++ (([1,1467635912751,0,2,39,5744106956995,15,10163878121955,55,5,1,1153549639769,0,2,39,7314538321905,23,10163878121955,63,6,1,4728248370,0,3,55,6892928348394,47,8777445986286,31,12196653746346,71,4,1,5893828920662,0,1,7,-4978383968484,79,5,1,4745007529263,0,2,71,5744106956995,15,-6222979960605] ++ [87,5,1,4430921256281,0,2,71,7314538321905,23,-6222979960605,95,6,1,3282099864882,0,3,87,6892928348394,79,8777445986286,31,-7467575952726,103,5,1,3861053296271,0,2,71,10163878121955,39,-6222979960605,111,6,1,2712231904872,0,3,103,6892928348394,79,12196653746346,47,-7467575952726,119,6,1,2398145631890]) ++ ([0,3,103,8777445986286,87,12196653746346,55,-7467575952726,127,7,1,1249324240491,0,4,119,8041749739793,111,10240353650667,95,14229429370737,63,-8712171944847,207,6,1,3495683288772,0,1,79,7495945442946,223,7,1,2032775624391,0,2,207,10240353650667,95,8745269683437,239,7,1,1462907664381,0,2,207,14229429370737] ++ [111,8745269683437,255,8,1,0,0,3,239,11703261315048,223,16262204995128,127,9994593923928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],30,255,-19087555532714,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2303965260131,0,10687319895851,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2379399503819,0,10762754139539,[(0, -75434243688)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,2301601135946,0,11683678570910,[(0, 2364124185)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2621185552519,0,12322847404056,[(2, -639168833146),(1, -483572097400)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2377035379634,0,14581420065891,[(1, 4728248370)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4649232928541,0,23620991146944,[(5, -6816592646721),(3, -6084142128066)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1230578112420,0,8465111356741,[(1, 2297642782798)],[9,11,13,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1472364161120,0,9190469502841,[(9, -725358146100),(3, 3446464174197)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1228213988235,0,11134955891694,[(9, 7092372555),(5, 3446464174197)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3500411537142,0,20223746087322,[(13, -9088790195628),(11, -8112189504088),(7, 4595285565596)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1158277888138,0,7934124410913,[(3, 4388722993143)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,3186325264160,0,18339228449430,[(19, -8112189504088),(7, 5851630657524)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,9456496739,0,3338838845317,[(19, 4595285565596),(11, 5851630657524)],[27,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2037503872761,0,13479075725427,[(27, -10140236880110),(23, 5744106956995),(15, 7314538321905)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2616457304150,0,15489888649380,[(7, 8131102497564)],[39,47,55,63,103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1467635912751,0,10059867965367,[(39, 5744106956995),(15, 10163878121955)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1153549639769,0,8175350327475,[(39, 7314538321905),(23, 10163878121955)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4728248370,0,1282421979081,[(55, 6892928348394),(47, 8777445986286),(31, 12196653746346)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5893828920662,0,36977667771962,[(7, -4978383968484)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4745007529263,0,32431601320941,[(71, 5744106956995),(15, -6222979960605)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4430921256281,0,30232997410067,[(71, 7314538321905),(23, -6222979960605)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3282099864882,0,24224023294665,[(87, 6892928348394),(79, 8777445986286),(31, -7467575952726)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,3861053296271,0,26813789650007,[(71, 10163878121955),(39, -6222979960605)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2712231904872,0,20234947574595,[(103, 6892928348394),(79, 12196653746346),(47, -7467575952726)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2398145631890,0,18036343663721,[(103, 8777445986286),(87, 12196653746346),(55, -7467575952726)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,1249324240491,0,9994593923928,[(119, 8041749739793),(111, 10240353650667),(95, 14229429370737),(63, -8712171944847)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3495683288772,0,25932690685785,[(79, 7495945442946)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2032775624391,0,16262204995128,[(207, 10240353650667),(95, 8745269683437)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1462907664381,0,11703261315048,[(207, 14229429370737),(111, 8745269683437)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 11703261315048),(223, 16262204995128),(127, 9994593923928)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 211, 376207714900565),(28, 39, -327745351757179),(27, 48, -613247139315478),(26, 11, -231426435028028),(25, 124, -1159142471646866),(24, 22, -338782264944376),(23, 28, -497710190943494),(22, 6, -133747271021434),(21, 37, -818039572731956),(20, 8, -208397521000281),(19, 11, -313881834900434),(18, 3, -92449212451814),(17, 37, -172397364279092),(16, 8, -87134771189337),(15, 11, -143458510841810),(14, 3, -53120753053670),(13, 18, -313039182318471),(12, 5, -53916711932214),(11, 5, -106777023711157),(10, 2, -30593476129191),(9, 8, -188881103634765),(8, 2, -32570051974884),(7, 3, -50068698906787),(6, 1, -16865346993604),(5, 3, -77514060546362),(4, 1, -19158261528032),(3, 2, -39370922115477),(2, 1, -19085191408529),(1, 1, -19162989776402),(0, 1, -19087555532714)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,29,[]⟩,⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,29,[]⟩,⟨11,17,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,19,[]⟩,⟨23,4,[]⟩,⟨27,8,[]⟩,⟨31,2,[]⟩]
def batchB012 : List Choice := [⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB012))
end NOTTKernel.R02609

namespace NOTTKernel.R02609
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,7,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02609
