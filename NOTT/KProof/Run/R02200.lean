import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066040687104,[],[[61012513113400000,4,3,4],[40083065122890000,7,4,5],[24888286542210000000,1,6],[1528912241940000000000,5,5,6],[1373261844288000,13,2,4,5],[94343838720000000,1,0],[94343838720000000,1,1],[94343838720000000,1,2],[94343838720000000,1,3],[94343838720000000,1,4],[94343838720000000,1,5]]⟩
def wire : List Int := (([7,2,-17635116102279,31,0,0,0,2545434957450,0,0,1,1,0,2580417683125,0,1,0,-34982725675,2,1,1,5061177399148,0,1,0,-2515742441698,3,2,1,5140577234370,0,2,2,-158799670444,1,-5120319102490,5,2,1,1197721454965,0,1,1,2765392456320,7,3,1,3757881006210] ++ ([0,2,5,-7680478653735,3,4148088684480,9,2,1,1916441058573,0,1,1,1327953249104,11,3,1,4476600609818,0,2,9,-7680478653735,3,1991929873656,13,3,1,533744830413,0,2,9,4148088684480,5,1991929873656,15,4,1,3093904381658,0,3,13,-10240638204980,11,5530784912640,7,2655906498208,19,3] ++ [1,2065541620456,0,1,3,9225106841742,23,4,1,682845392296,0,2,19,5530784912640,7,12300142455656,27,4,1,1401564995904,0,2,19,2655906498208,11,12300142455656,31,5,1,18868767744,0,3,27,6913481140800,23,3319883122760,15,15375178069570,34,2,1,6002225043685,0,1,2,-1882095289074,35,3])) ++ (([1,6081624878907,0,2,34,-238199505666,3,-2823142933611,39,4,1,4698928650747,0,2,35,5530784912640,7,-3764190578148,43,4,1,5417648254355,0,2,35,2655906498208,11,-3764190578148,47,5,1,4034952026195,0,3,43,6913481140800,39,3319883122760,15,-4705238222685,51,4,1,3006589264993,0,2,35,12300142455656] ++ [19,-3764190578148,55,5,1,1623893036833,0,3,51,6913481140800,39,15375178069570,23,-4705238222685,59,5,1,2342612640441,0,3,51,3319883122760,43,15375178069570,27,-4705238222685,63,6,1,959916412281,0,4,59,8296177368960,55,3983859747312,47,18450213683484,31,-5646285867222,99,4,1,5121708466626,0,1,35,3839665649124]) ++ ([103,5,1,3739012238466,0,2,99,6913481140800,39,4799582061405,107,5,1,4457731842074,0,2,99,3319883122760,43,4799582061405,111,6,1,3075035613914,0,3,107,8296177368960,103,3983859747312,47,5759498473686,115,5,1,2046672852712,0,2,99,15375178069570,51,4799582061405,119,6,1,663976624552,0,3] ++ [115,8296177368960,103,18450213683484,55,5759498473686,123,6,1,1382696228160,0,3,115,3983859747312,107,18450213683484,59,5759498473686,127,7,1,0,0,4,123,9678873597120,119,4647836371864,111,21525249297398,63,6719414885967])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],31,127,-17635116102279,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2545434957450,0,10930008487636,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2580417683125,0,10964991213311,[(0, -34982725675)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,5061177399148,0,18990104225443,[(0, -2515742441698)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5140577234370,0,19148903895887,[(2, -158799670444),(1, -5120319102490)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1197721454965,0,8199598756991,[(1, 2765392456320)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3757881006210,0,16693154597161,[(5, -7680478653735),(3, 4148088684480)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1916441058573,0,10355757567815,[(1, 1327953249104)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4476600609818,0,20286752615201,[(9, -7680478653735),(3, 1991929873656)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,533744830413,0,6207668883335,[(9, 4148088684480),(5, 1991929873656)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3093904381658,0,16448307088315,[(13, -10240638204980),(11, 5530784912640),(7, 2655906498208)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2065541620456,0,9923797054145,[(3, 9225106841742)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,682845392296,0,4393012141505,[(19, 5530784912640),(7, 12300142455656)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1401564995904,0,7986610159545,[(19, 2655906498208),(11, 12300142455656)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,18868767744,0,1073129018745,[(27, 6913481140800),(23, 3319883122760),(15, 15375178069570)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,6002225043685,0,29382758936340,[(2, -1882095289074)],[34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend [⟨15,6081624878907,0,29620958442006,[(34, -238199505666),(3, -2823142933611)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4698928650747,0,25782512915120,[(35, 5530784912640),(7, -3764190578148)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5417648254355,0,30390770324497,[(35, 2655906498208),(11, -3764190578148)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4034952026195,0,25169628569451,[(43, 6913481140800),(39, 3319883122760),(15, -4705238222685)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3006589264993,0,17320815986350,[(35, 12300142455656),(19, -3764190578148)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,1623893036833,0,10407334845550,[(51, 6913481140800),(39, 15375178069570),(23, -4705238222685)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2342612640441,0,15015592254927,[(51, 3319883122760),(43, 15375178069570),(27, -4705238222685)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,959916412281,0,6719414885967,[(59, 8296177368960),(55, 3983859747312),(47, 18450213683484),(31, -5646285867222)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5121708466626,0,28319191810394,[(35, 3839665649124)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,3739012238466,0,23098050055348,[(99, 6913481140800),(39, 4799582061405)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,4457731842074,0,28129087280604,[(99, 3319883122760),(43, 4799582061405)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,3075035613914,0,21525249297398,[(107, 8296177368960),(103, 3983859747312),(47, 5759498473686)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,2046672852712,0,12944013740824,[(99, 15375178069570),(51, 4799582061405)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,663976624552,0,4647836371864,[(115, 8296177368960),(103, 18450213683484),(55, 5759498473686)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1382696228160,0,9678873597120,[(115, 3983859747312),(107, 18450213683484),(59, 5759498473686)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 9678873597120),(119, 4647836371864),(111, 21525249297398),(63, 6719414885967)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(30, 174, 999145703893572),(29, 33, -87846923300481),(28, 33, 15648699619071),(27, 8, -55670405489210),(26, 38, -443965384699180),(25, 9, -158222584887484),(24, 9, -133067398761204),(23, 3, -59498518403432),(22, 70, -245790632021124),(21, 16, -164028709632615),(20, 16, -120186813812527),(19, 5, -66295331601513),(18, 20, -378385704570660),(17, 6, -137481208220762),(16, 6, -123106816148602),(15, 3, -71017515350804),(14, 1, -22032953833051),(13, 18, -47041125925358),(12, 5, -45576462728135),(11, 5, -34076949070407),(10, 2, -24649862461381),(9, 8, -141555960001176),(8, 2, -25106833392348),(7, 3, -63138840630138),(6, 1, -16342145578850),(5, 3, -57389083801274),(4, 1, -14904706371634),(3, 2, -43100076144865),(2, 1, -20150858543977),(1, 1, -17670098827954),(0, 1, -17635116102279)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02200

namespace NOTTKernel.R02200
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02200
