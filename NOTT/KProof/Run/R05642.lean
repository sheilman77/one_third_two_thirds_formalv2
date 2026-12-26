import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,103],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085760381393,[],[[36819053789920000,7,4,5],[29457599639910000,7,5,6],[1579523655252000000000,5,6,7],[213287346514000,12,3,6],[1579523655252000000,27,8688],[107200476740000000,1,0],[107200476740000000,1,1],[107200476740000000,1,2],[107200476740000000,1,3],[107200476740000000,1,4],[107200476740000000,1,5],[107200476740000000,1,6],[107200476740000000,1,7]]⟩
def wire : List Int := (([8,6,-11536423700265,30,0,0,0,1665284036642,-9477141931512,0,1,1,0,1654563988968,-9477141931512,1,0,10720047674,2,1,1,1654563988968,0,1,0,10720047674,3,2,1,1643843941294,0,2,2,21440095348,1,21440095348,5,2,1,3955536235596,-9477141931512,1,1,-4601944493256,7,3,1,4859953769871] ++ ([0,2,5,-2713252602825,3,-9648329485731,9,2,1,1430556594780,-9477141931512,1,1,448014788376,11,3,1,1419836547106,0,2,9,32160143022,3,672022182564,13,3,1,3731528841408,-9477141931512,2,9,-6902916739884,5,672022182564,15,4,1,4635946375683,0,3,13,-3617670137100,11,-12864439314308,7,896029576752,23,4] ++ [1,252190761257,0,1,7,18431052034456,31,5,1,28183367069,0,2,23,1120036970940,15,23038815043070,39,4,1,4853210498149,0,1,7,26973086888,47,5,1,4629203103961,0,2,39,1120036970940,15,33716358610,55,5,1,245447489535,0,2,39,23038815043070,23,33716358610,63,6,1,21440095347])) ++ (([0,3,55,1344044365128,47,27646578051684,31,40459630332,69,3,1,3944816187923,-9477141931512,1,5,32160143019,71,4,1,4849233722198,0,2,69,-3617670137100,7,42880190692,77,4,1,3720808793735,-9477141931512,2,69,896029576752,13,42880190692,79,5,1,4625226328010,0,3,77,-4522087671375,71,1120036970940,15,53600238365] ++ [87,5,1,241470713584,0,2,71,23038815043070,23,53600238365,95,6,1,17463319396,0,3,87,1344044365128,79,27646578051684,31,64320286038,103,5,1,4842490450476,0,2,71,33716358610,39,53600238365,111,6,1,4618483056288,0,3,103,1344044365128,79,40459630332,47,64320286038,119,6,1,234727441862]) ++ ([0,3,103,27646578051684,87,40459630332,55,64320286038,127,7,1,10720047674,0,4,119,1568051759316,111,32254341060298,95,47202902054,63,75040333711,231,6,1,4831770402802,0,1,103,64320286044,239,7,1,4607763008614,0,2,231,1568051759316,111,75040333718,247,7,1,224007394188,0,2,231,32254341060298] ++ [119,75040333718,255,8,1,0,0,3,247,1792059153504,239,36862104068912,127,85760381392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255],30,255,-11536423700265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1665284036642,-9477141931512,10132203232171,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1654563988968,-9477141931512,10121483184497,[(0, 10720047674)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1654563988968,0,10121483184497,[(0, 10720047674)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1643843941294,0,10100043089149,[(2, 21440095348),(1, 21440095348)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3955536235596,-9477141931512,17035119972055,[(1, -4601944493256)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4859953769871,0,19748372574880,[(5, -2713252602825),(3, -9648329485731)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1430556594780,-9477141931512,10403819441268,[(1, 448014788376)],[9,11,13,15,31,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1419836547106,0,10371659298246,[(9, 32160143022),(3, 672022182564)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3731528841408,-9477141931512,19618428475454,[(9, -6902916739884),(5, 672022182564)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4635946375683,0,23236098612554,[(13, -3617670137100),(11, -12864439314308),(7, 896029576752)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,252190761257,0,1317320540424,[(7, 18431052034456)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,28183367069,0,197283569484,[(23, 1120036970940),(15, 23038815043070)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4853210498149,0,24543660123301,[(7, 26973086888)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4629203103961,0,27807378766787,[(39, 1120036970940),(15, 33716358610)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,245447489535,0,1504845080231,[(39, 23038815043070),(23, 33716358610)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,21440095347,0,160800715103,[(55, 1344044365128),(47, 27646578051684),(31, 40459630332)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,3944816187923,-9477141931512,20898152554544,[(5, 32160143019)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4849233722198,0,24515822691644,[(69, -3617670137100),(7, 42880190692)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3720808793735,-9477141931512,23257453663755,[(69, 896029576752),(13, 42880190692)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4625226328010,0,27779541335130,[(77, -4522087671375),(71, 1120036970940),(15, 53600238365)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,241470713584,0,1477007648574,[(71, 23038815043070),(23, 53600238365)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,17463319396,0,132963283446,[(87, 1344044365128),(79, 27646578051684),(31, 64320286038)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4842490450476,0,29300390192392,[(71, 33716358610),(39, 53600238365)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4618483056288,0,32340101441690,[(103, 1344044365128),(79, 40459630332),(47, 64320286038)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,234727441862,0,1653812140708,[(103, 27646578051684),(87, 40459630332),(55, 64320286038)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,10720047674,0,85760381392,[(119, 1568051759316),(111, 32254341060298),(95, 47202902054),(63, 75040333711)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4831770402802,0,34046400213802,[(103, 64320286044)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4607763008614,0,36862104068912,[(231, 1568051759316),(111, 75040333718)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,224007394188,0,1792059153504,[(231, 32254341060298),(119, 75040333718)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 1792059153504),(239, 36862104068912),(127, 85760381392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(29, 181, 1610114059647612),(28, 27, 146958431588791),(27, 40, -794613519915367),(26, 7, -141049863824585),(25, 114, 725122704594412),(24, 20, 60727101316930),(23, 33, -667016349418688),(22, 7, -141500105826893),(21, 33, 133561084800520),(20, 7, 5732525753651),(19, 15, -308370746597412),(18, 3, -76981355406610),(17, 4, -80730604402472),(16, 1, -25572629934340),(15, 28, 98437752607806),(14, 6, 2299495899832),(13, 11, -227868225151677),(12, 3, -61065167573956),(11, 11, 11384801166707),(10, 3, -5852930731252),(9, 8, -170432899359421),(8, 2, -52390515430406),(7, 3, -32710011470551),(6, 1, -20554830795727),(5, 3, -61146086834620),(4, 1, -25604790077359),(3, 2, -23008527114486),(2, 1, -11525703652591),(1, 1, -21002845584103),(0, 1, -21013565631777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨9,5,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,1,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05642

namespace NOTTKernel.R05642
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,103],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05642
