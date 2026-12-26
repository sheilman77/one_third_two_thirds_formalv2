import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003166926640,[],[[386518621866600000,0,3,4],[568824352588800000,0,4,5],[504990010710000000,1,6],[3968629860350000000,1,7],[3958658300000000,1,0],[3958658300000000,1,1],[3958658300000000,1,2],[3958658300000000,1,3],[3958658300000000,1,4],[3958658300000000,1,5]]⟩
def wire : List Int := (([8,7,-7336332161605,23,0,0,0,449737182086,0,0,1,1,0,449341316256,0,1,0,395865830,2,1,0,449341316256,0,1,0,395865830,3,2,1,448945450426,0,2,2,791731660,1,791731660,5,2,1,448945450426,0,1,1,791731660,7,3,1,448549584596] ++ [0,2,5,1187597490,3,1187597490,11,3,1,448549584596,0,1,3,1187597490,15,4,1,448153718766,0,2,11,1583463320,7,1583463320,21,3,1,448549584596,0,1,5,3866373816156,23,4,1,448153718766,0,2,21,1583463320,7,3866769681986,31,5,1,447757852936,0,2]) ++ ([23,1979329150,15,1979329150,37,3,1,448549584596,0,1,5,5689431123378,39,4,1,448153718766,0,2,37,1583463320,7,5689826989208,47,5,1,447757852936,0,2,39,1979329150,15,5690222855038,53,4,1,448153718766,0,2,37,3866769681986,21,1583463320,55,5,1,447757852936,0,3] ++ ([53,1979329150,39,3867165547816,23,1979329150,63,6,1,447361987106,0,3,55,2375194980,47,2375194980,31,2375194980,95,6,1,397258851865,0,1,31,302994006426,127,7,1,396862986035,0,2,95,2771060810,63,353493007497,181,5,1,51290732731,0,1,53,1984314930175,183,6,1,50894866901] ++ [0,2,181,2375194980,55,2381177916210,191,7,1,50499001071,0,2,183,2771060810,63,2778040902245,255,8,1,0,0,2,191,403992008568,127,3174903888280])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255],23,255,-7336332161605,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,449737182086,0,3190346093243,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩] [⟨1,449341316256,0,3189950227413,[(0, 395865830)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩]) (HAppend.hAppend [⟨2,449341316256,0,3189950227413,[(0, 395865830)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,448945450426,0,3189158495753,[(2, 791731660),(1, 791731660)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,448945450426,0,3189158495753,[(1, 791731660)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,448549584596,0,3187970898263,[(5, 1187597490),(3, 1187597490)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,448549584596,0,3187970898263,[(3, 1187597490)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,448153718766,0,3186387434943,[(11, 1583463320),(7, 1583463320)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,448549584596,0,2395036657853,[(5, 3866373816156)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,448153718766,0,2789920314738,[(21, 1583463320),(7, 3866769681986)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,447757852936,0,3184408105793,[(23, 1979329150),(15, 1979329150)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,448549584596,0,3187970898263,[(5, 5689431123378)],[37,39,47,53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,448153718766,0,3186387434943,[(37, 1583463320),(7, 5689826989208)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,447757852936,0,3184408105793,[(39, 1979329150),(15, 5690222855038)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,448153718766,0,2393453194533,[(37, 3866769681986),(21, 1583463320)],[53,55,63,127,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,447757852936,0,2787940985588,[(53, 1979329150),(39, 3867165547816),(23, 1979329150)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,447361987106,0,3182032910813,[(55, 2375194980),(47, 2375194980),(31, 2375194980)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,397258851865,0,3177674949090,[(31, 302994006426)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,396862986035,0,3174903888280,[(95, 2771060810),(63, 353493007497)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨19,51290732731,0,409138264358,[(53, 1984314930175)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,50894866901,0,406763069378,[(181, 2375194980),(55, 2381177916210)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,50499001071,0,403992008568,[(183, 2771060810),(63, 2778040902245)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 403992008568),(127, 3174903888280)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191]⟩
def initial : Sparse.Cells := [(22, 77, 51041545781251),(21, 40, 26710049443006),(20, 12, 20328166443570),(19, 2, 2722498816960),(18, 37, -109299627870835),(17, 9, -47785856634897),(16, 28, -71436514993144),(15, 10, -6210861925450),(14, 2, -1246131043390),(13, 9, -14779355834403),(12, 4, -6576519909668),(11, 1, -1645713440737),(10, 9, -50512802692731),(9, 4, -13868749138556),(8, 1, -3468770747959),(7, 5, -36661867516525),(6, 2, -14667913933250),(5, 3, -22001870899875),(4, 1, -7335144564115),(3, 2, -14670289128230),(2, 1, -7335936295775),(1, 1, -7335936295775),(0, 1, -7336332161605)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩]
def batchB001 : List Choice := [⟨5,31,[]⟩,⟨7,18,[]⟩,⟨11,25,[]⟩,⟨15,9,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩]
def batchB007 : List Choice := [⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R08424

namespace NOTTKernel.R08424
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08424
