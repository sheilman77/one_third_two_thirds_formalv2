import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005819699969,[],[[121686302050000000,0,4,5],[465165076524200000,0,6,7],[17547657011800000,7,4,5],[4178363296900000,4,6,7],[116746844005500000000,25,7,20,173],[7274624960000000,1,0],[7274624960000000,1,1],[7274624960000000,1,2],[7274624960000000,1,3],[7274624960000000,1,4],[7274624960000000,1,5],[7274624960000000,1,6],[7274624960000000,1,7]]⟩
def wire : List Int := (([8,4,-21588780666863,29,0,0,0,2340756580075,0,0,1,1,1,2340029117579,0,1,0,727462496,2,1,1,2340029117579,0,1,0,727462496,3,2,1,2339301655083,0,2,2,1454924992,1,1454924992,5,2,1,2339301655083,0,1,1,1454924992,7,3,1,2774721207616] ++ ([0,2,5,-1306258657599,3,-1306258657599,9,2,1,2342343503564,0,1,1,-4628771970,11,3,1,2341616041068,0,2,9,2182387488,3,-6943157955,13,3,1,2341616041068,0,2,9,2182387488,5,-6943157955,15,4,1,2777035593601,0,3,13,-1741678210132,11,-1741678210132,7,-9257543940,23,4] ++ [1,583081028912,0,1,7,8766560714816,31,5,1,585395414897,0,2,23,-11571929925,15,10958200893520,39,4,1,4531801294781,0,1,7,-5811457328160,47,5,1,4534115680766,0,2,39,-11571929925,15,-7568537415325,55,5,1,2340161116077,0,2,39,10958200893520,23,-8785400435825,63,6,1,2342475502062])) ++ ([0,3,55,-13886315910,47,13149841072224,31,-10542480522990,73,3,1,2296790559619,0,1,9,136658831835,75,4,1,2296063097123,0,2,73,2909849984,11,182211775780,77,4,1,2296063097123,0,2,73,2909849984,13,182211775780,79,5,1,2731482649656,0,3,77,-2177097762665,75,-2177097762665,15,227764719725] ++ ([95,6,1,539842470952,0,2,79,13149841072224,31,273317663670,111,6,1,4488562736821,0,2,79,-9325617502490,47,273317663670,127,7,1,2296922558117,0,3,111,15341481250928,95,-12299560610155,63,318870607615,167,5,1,2234878736664,0,1,39,16136263555827,175,6,1,2237193122649,0,2,167,-13886315910] ++ [47,18433186113944,183,6,1,43238557960,0,2,167,13149841072224,55,18433186113944,191,7,1,45552943945,0,3,183,-16200701895,175,15341481250928,63,20730108672061,239,7,1,2191640178704,0,2,175,318870607615,111,16078457906819,255,8,1,0,0,3,239,17533121429632,191,364423551560,127,18375380464936])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,167,175,183,191,239,255],29,255,-21588780666863,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2340756580075,0,13800050033231,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,2340029117579,0,13799322570735,[(0, 727462496)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,2340029117579,0,13799322570735,[(0, 727462496)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,2339301655083,0,13797867645743,[(2, 1454924992),(1, 1454924992)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2339301655083,0,13797867645743,[(1, 1454924992)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2774721207616,0,15104126303342,[(5, -1306258657599),(3, -1306258657599)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2342343503564,0,15567842589327,[(1, -4628771970)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2341616041068,0,15565660201839,[(9, 2182387488),(3, -6943157955)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2341616041068,0,15565660201839,[(9, 2182387488),(5, -6943157955)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2777035593601,0,17307338411971,[(13, -1741678210132),(11, -1741678210132),(7, -9257543940)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,583081028912,0,6337565588526,[(7, 8766560714816)],[23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,585395414897,0,6349137518451,[(23, -11571929925),(15, 10958200893520)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4531801294781,0,29634327477716,[(7, -5811457328160)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4534115680766,0,31844092144775,[(39, -11571929925),(15, -7568537415325)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2340161116077,0,18680364756641,[(39, 10958200893520),(23, -8785400435825)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2342475502062,0,18694251072551,[(55, -13886315910),(47, 13149841072224),(31, -10542480522990)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,2296790559619,0,17051473014324,[(9, 136658831835)],[73,75,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2296063097123,0,17048563164340,[(73, 2909849984),(11, 182211775780)],[75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2296063097123,0,17048563164340,[(73, 2909849984),(13, 182211775780)],[77,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2731482649656,0,19225660927005,[(77, -2177097762665),(75, -2177097762665),(15, 227764719725)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,539842470952,0,6075819854781,[(79, 13149841072224),(31, 273317663670)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4488562736821,0,33611579336451,[(79, -9325617502490),(47, 273317663670)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2296922558117,0,18375380464936,[(111, 15341481250928),(95, -12299560610155),(63, 318870607615)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2234878736664,0,13498063921889,[(39, 16136263555827)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,2237193122649,0,15705904802488,[(167, -13886315910),(47, 18433186113944)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,43238557960,0,348222849665,[(167, 13149841072224),(55, 18433186113944)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,45552943945,0,364423551560,[(183, -16200701895),(175, 15341481250928),(63, 20730108672061)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,2191640178704,0,17533121429632,[(175, 318870607615),(111, 16078457906819)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 17533121429632),(191, 364423551560),(127, 18375380464936)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(28, 171, 96638708834047),(27, 40, -562249785520846),(26, 51, 52823498859412),(25, 9, -9628942316376),(24, 14, -167053079713134),(23, 3, -37704152127921),(22, 80, -1583875900014239),(21, 26, -817700799891616),(20, 26, -288620960671218),(19, 15, -348750715763769),(18, 3, -64272730769137),(17, 4, -85684060430687),(16, 1, -21456023144502),(15, 28, -565572453124723),(14, 6, -121973430088791),(13, 11, -332072315890867),(12, 3, -86112942795402),(11, 11, -140124355291179),(10, 3, -42378888666474),(9, 8, -185376357983090),(8, 2, -43184041026179),(7, 3, -64777582463509),(6, 1, -21592681976337),(5, 3, -68678570810922),(4, 1, -21586598279375),(3, 2, -43173196558750),(2, 1, -21588053204367),(1, 1, -21588053204367),(0, 1, -21588780666863)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,80,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,39,[]⟩]
def batchB003 : List Choice := [⟨5,39,[]⟩,⟨7,21,[]⟩,⟨9,17,[]⟩,⟨11,8,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,18,[14,15,16,17]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨73,5,[]⟩,⟨75,3,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,5,[1,2,3,4]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R01028

namespace NOTTKernel.R01028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01028
