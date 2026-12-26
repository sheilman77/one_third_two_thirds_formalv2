import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,71],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055241574048,[],[[25324364151200000,7,4,5],[33345177756260000,7,5,6],[18592868929720000000,1,7],[1482136079410000000000,5,6,7],[798528033628000,13,3,5,6],[69051967560000000,1,0],[69051967560000000,1,1],[69051967560000000,1,2],[69051967560000000,1,3],[69051967560000000,1,4],[69051967560000000,1,5],[69051967560000000,1,6]]⟩
def wire : List Int := (([8,5,-14617761167223,32,0,0,0,1907623270262,0,0,1,1,0,1900718073506,0,1,0,6905196756,2,1,0,1900718073506,0,1,0,6905196756,3,2,0,1893812876750,0,2,2,13810393512,1,13810393512,5,2,1,1893812876750,0,1,1,13810393512,7,3,1,4827275223515] ++ ([0,2,5,-8800387040295,3,-8800387040295,9,2,1,1095284843122,0,1,1,1610866460768,11,3,1,1088379646366,0,2,9,20715590268,3,2416299691152,13,3,1,1088379646366,0,2,9,20715590268,5,2416299691152,15,4,1,4021841993131,0,3,13,-11733849387060,11,-11733849387060,7,3221732921536,23,4] ++ [1,1658496540661,0,1,7,12675114731416,31,5,1,853063310277,0,2,23,4027166151920,15,15843893414270,39,4,1,3988022306750,0,1,7,3357011667060,47,5,1,3182589076366,0,2,39,4027166151920,15,4196264583825,55,5,1,819243623896,0,2,39,15843893414270,23,4196264583825,63,6,1,13810393512])) ++ (([0,3,55,4832599382304,47,19012672097124,31,5035517500590,71,4,1,5190615643565,0,1,7,-1453361680200,79,5,1,4385182413181,0,2,71,4027166151920,15,-1816702100250,87,5,1,2021836960711,0,2,71,15843893414270,23,-1816702100250,95,6,1,1216403730327,0,3,87,4832599382304,79,19012672097124,31,-2180042520300] ++ [103,5,1,4351362726800,0,2,71,4196264583825,39,-1816702100250,111,6,1,3545929496416,0,3,103,4832599382304,79,5035517500590,47,-2180042520300,119,6,1,1182584043946,0,3,103,19012672097124,87,5035517500590,55,-2180042520300,127,7,1,377150813562,0,4,119,5638032612688,111,22181450779978,95,5874770417355,63,-2543382940350]) ++ ([199,5,1,4813464830003,0,1,71,1885754067810,207,6,1,4008031599619,0,2,199,4832599382304,79,2262904881372,215,6,1,1644686147149,0,2,199,19012672097124,87,2262904881372,223,7,1,839252916765,0,3,215,5638032612688,207,22181450779978,95,2640055694934,231,6,1,3974211913238,0,2,199,5035517500590] ++ [103,2262904881372,239,7,1,3168778682854,0,3,231,5638032612688,207,5874770417355,111,2640055694934,247,7,1,805433230384,0,3,231,22181450779978,215,5874770417355,119,2640055694934,255,8,1,0,0,4,247,6443465843072,239,25350229462832,223,6714023334120,127,3017206508496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255],32,255,-14617761167223,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1907623270262,0,11257872343738,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1900718073506,0,11250967146982,[(0, 6905196756)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨2,1900718073506,0,12049495180610,[(0, 6905196756)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1893812876750,0,12035684787098,[(2, 13810393512),(1, 13810393512)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1893812876750,0,12035684787098,[(1, 13810393512)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4827275223515,0,22177802265691,[(5, -8800387040295),(3, -8800387040295)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1095284843122,0,9640100686214,[(1, 1610866460768)],[9,11,13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1088379646366,0,9619385095946,[(9, 20715590268),(3, 2416299691152)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1088379646366,0,9619385095946,[(9, 20715590268),(5, 2416299691152)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4021841993131,0,21353234483006,[(13, -11733849387060),(11, -11733849387060),(7, 3221732921536)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1658496540661,0,9502687534275,[(7, 12675114731416)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,853063310277,0,5509341068736,[(23, 4027166151920),(15, 15843893414270)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3988022306750,0,21150316364720,[(7, 3357011667060)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3182589076366,0,19486495665270,[(39, 4027166151920),(15, 4196264583825)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,819243623896,0,5306422950450,[(39, 15843893414270),(23, 4196264583825)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,13810393512,0,473823568146,[(55, 4832599382304),(47, 19012672097124),(31, 5035517500590)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5190615643565,0,29534650036044,[(7, -1453361680200)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4385182413181,0,27904649022975,[(71, 4027166151920),(15, -1816702100250)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2021836960711,0,13690756621774,[(71, 15843893414270),(23, -1816702100250)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1216403730327,0,8891976925851,[(87, 4832599382304),(79, 19012672097124),(31, -2180042520300)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4351362726800,0,27667911218308,[(71, 4196264583825),(39, -1816702100250)],[103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,3545929496416,0,25198657288474,[(103, 4832599382304),(79, 5035517500590),(47, -2180042520300)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1182584043946,0,8655239121184,[(103, 19012672097124),(87, 5035517500590),(55, -2180042520300)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,377150813562,0,3017206508496,[(119, 5638032612688),(111, 22181450779978),(95, 5874770417355),(63, -2543382940350)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,4813464830003,0,31330908357551,[(71, 1885754067810)],[199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4008031599619,0,28895474114098,[(199, 4832599382304),(79, 2262904881372)],[207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1644686147149,0,12318236260427,[(199, 19012672097124),(87, 2262904881372)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,839252916765,0,6714023334120,[(215, 5638032612688),(207, 22181450779978),(95, 2640055694934)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3974211913238,0,28624916623050,[(199, 5035517500590),(103, 2262904881372)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3168778682854,0,25350229462832,[(231, 5638032612688),(207, 5874770417355),(111, 2640055694934)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,805433230384,0,6443465843072,[(231, 22181450779978),(215, 5874770417355),(119, 2640055694934)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 6443465843072),(239, 25350229462832),(223, 6714023334120),(127, 3017206508496)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(31, 240, 1286710342164198),(30, 36, -23768122572702),(29, 51, -771040009195425),(28, 9, -167746097191113),(27, 51, -100136588561793),(26, 9, -62917437717108),(25, 14, -288207001604219),(24, 3, -68895120688920),(23, 102, 6658335632382),(22, 18, -93131580949290),(21, 28, -521997549215407),(20, 6, -127534958292195),(19, 28, -184216313132502),(18, 6, -64637762607792),(17, 11, -258701632757303),(16, 3, -74552382892350),(15, 28, -9840279294327),(14, 6, -32167742513787),(13, 11, -196166779242923),(12, 3, -60121262850570),(11, 11, -75031439406295),(10, 3, -32166953657502),(9, 8, -181697131518713),(8, 2, -25160019805234),(7, 3, -37340765691037),(6, 1, -12999989509699),(5, 3, -70192297851750),(4, 1, -14597045576955),(3, 2, -29194091153910),(2, 1, -14610855970467),(1, 1, -14610855970467),(0, 1, -14617761167223)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01372

namespace NOTTKernel.R01372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,71],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01372
