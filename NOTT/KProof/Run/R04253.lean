import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064041825808,[],[[137726403318400000,4,3,4],[42398878380220000,7,4,5],[16759705834900000,4,5,6],[23215607270960000000,1,7],[1901695571575000000000,5,5,7],[80052282260000000,1,0],[80052282260000000,1,1],[80052282260000000,1,2],[80052282260000000,1,3],[80052282260000000,1,4],[80052282260000000,1,5],[80052282260000000,1,6]]⟩
def wire : List Int := (([8,2,-20016849466988,30,0,0,0,2377597324674,0,0,1,1,0,2469856918064,0,1,0,-92259593390,2,1,1,2369592096448,0,1,0,8005228226,3,2,1,5429572449402,0,2,2,-6119960705908,1,-5919431062676,5,2,1,2461851689838,0,1,1,16010456452,7,3,1,5534033108640] ++ ([0,2,5,-9216544256406,3,-313381977714,9,2,1,984322835039,0,1,1,2971068166050,11,3,1,3944038366377,0,2,9,-8879146594014,3,4456602249075,13,3,1,976317606813,0,2,9,24015684678,5,4456602249075,15,4,1,4048499025615,0,3,13,-12288725675208,11,-417842636952,7,5942136332100,23,4] ++ [1,1509315131820,0,1,7,16098871907280,31,5,1,23781048795,0,2,23,7427670415125,15,20123589884100,35,3,1,5678265791852,0,1,3,-746080027350,39,4,1,5782726451090,0,2,35,-417842636952,7,-994773369800,43,4,1,4192731708827,0,2,35,5942136332100,11,-994773369800,47,5,1,4297192368065])) ++ (([0,3,43,-522303296190,39,7427670415125,15,-1243466712250,55,5,1,1758008474270,0,2,39,20123589884100,23,-1243466712250,63,6,1,272474391245,0,3,55,8913204498150,47,24148307860920,31,-1492160054700,71,4,1,5681423872916,0,1,7,-589563057104,79,5,1,4195889789891,0,2,71,7427670415125,15,-736953821380] ++ [87,5,1,1656705896096,0,2,71,20123589884100,23,-736953821380,95,6,1,171171813071,0,3,87,8913204498150,79,24148307860920,31,-884344585656,103,5,1,5930117215366,0,2,71,-1243466712250,39,-736953821380,111,6,1,4444583132341,0,3,103,8913204498150,79,-1492160054700,47,-884344585656,119,6,1,1905399238546]) ++ ([0,3,103,24148307860920,87,-1492160054700,55,-884344585656,127,7,1,419865155521,0,4,119,10398738581175,111,28173025837740,95,-1740853397150,63,-1031735349932,231,6,1,5510252059845,0,1,103,2519190933126,239,7,1,4024717976820,0,2,231,10398738581175,111,2939056088647,247,7,1,1485534083025,0,2,231,28173025837740] ++ [119,2939056088647,255,8,1,0,0,3,247,11884272664200,239,32197743814560,127,3358921244168])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255],30,255,-20016849466988,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2377597324674,0,11471411727592,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2469856918064,0,11563671320982,[(0, -92259593390)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,2369592096448,0,17826922900145,[(0, 8005228226)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5429572449402,0,23946883606053,[(2, -6119960705908),(1, -5919431062676)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2461851689838,0,13025189719329,[(1, 16010456452)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5534033108640,0,24260265583767,[(5, -9216544256406),(3, -313381977714)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,984322835039,0,8592603154932,[(1, 2971068166050)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3944038366377,0,20439470508510,[(9, -8879146594014),(3, 4456602249075)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,976317606813,0,8568587470254,[(9, 24015684678),(5, 4456602249075)],[13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4048499025615,0,20857313145462,[(13, -12288725675208),(11, -417842636952),(7, 5942136332100)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1509315131820,0,8161393676487,[(7, 16098871907280)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,23781048795,0,733723261362,[(23, 7427670415125),(15, 20123589884100)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5678265791852,0,30946137639534,[(3, -746080027350)],[35,39,43,47,55,63,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5782726451090,0,31363980276486,[(35, -417842636952),(7, -994773369800)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,4192731708827,0,25953190458966,[(35, 5942136332100),(11, -994773369800)],[43,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4297192368065,0,26475493755156,[(43, -522303296190),(39, 7427670415125),(15, -1243466712250)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1758008474270,0,11240390392386,[(39, 20123589884100),(23, -1243466712250)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,272474391245,0,2327185894236,[(55, 8913204498150),(47, 24148307860920),(31, -1492160054700)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5681423872916,0,30654862229268,[(7, -589563057104)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4195889789891,0,25766375707938,[(71, 7427670415125),(15, -736953821380)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,1656705896096,0,10531272345168,[(71, 20123589884100),(23, -736953821380)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,171171813071,0,1618067847018,[(87, 8913204498150),(79, 24148307860920),(31, -884344585656)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5930117215366,0,37905967686263,[(71, -1243466712250),(39, -736953821380)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4444583132341,0,31531947081908,[(103, 8913204498150),(79, -1492160054700),(47, -884344585656)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1905399238546,0,13757659825343,[(103, 24148307860920),(87, -1492160054700),(55, -884344585656)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,419865155521,0,3358921244168,[(119, 10398738581175),(111, 28173025837740),(95, -1740853397150),(63, -1031735349932)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5510252059845,0,40057298501940,[(103, 2519190933126)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4024717976820,0,32197743814560,[(231, 10398738581175),(111, 2939056088647)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1485534083025,0,11884272664200,[(231, 28173025837740),(119, 2939056088647)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 11884272664200),(239, 32197743814560),(127, 3358921244168)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(29, 199, 1239378263050517),(28, 30, -110298549679628),(27, 45, -891310006179561),(26, 8, -210687345222650),(25, 124, 19053933051674),(24, 22, -189654645109132),(23, 37, -872557644886250),(22, 8, -230840872687658),(21, 28, -52337655777152),(20, 6, -59499669028280),(19, 11, -259585232151334),(18, 3, -83862441054796),(17, 37, -50652222890338),(16, 8, -76472849267106),(15, 18, -421105212888950),(14, 5, -114010880625540),(13, 5, -139563262389212),(12, 2, -53649505122424),(11, 11, -42635577614342),(10, 3, -33797136161644),(9, 8, -192110171770873),(8, 2, -32750521564501),(7, 3, -69261328057916),(6, 1, -17138040894328),(5, 3, -82093751883484),(4, 1, -20093098603926),(3, 2, -52157345067724),(2, 1, -20008844238762),(1, 1, -20109109060378),(0, 1, -20016849466988)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,10,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,7,[]⟩,⟨31,5,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04253

namespace NOTTKernel.R04253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04253
