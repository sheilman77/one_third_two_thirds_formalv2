import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057896102295,[],[[22168094061600000,3,6,7,6],[47634852481890000,7,7,8],[50148338111950000000,25,8,100,943],[64329002550000000,1,0],[64329002550000000,1,1],[64329002550000000,1,2],[64329002550000000,1,3],[64329002550000000,1,4],[64329002550000000,1,5],[64329002550000000,1,6],[64329002550000000,1,7],[64329002550000000,1,8]]⟩
def wire : List Int := (([9,1,-42996550714820,30,0,0,0,5072729913488,0,0,1,1,1,5066297013233,0,1,0,6432900255,2,1,1,5066297013233,0,1,0,6432900255,3,2,1,5059864112978,0,2,2,12865800510,1,12865800510,5,2,1,6243828371416,0,1,1,-2355062716366,7,3,1,6237395471161] ++ ([0,2,5,19298700765,3,-3532594074549,15,4,1,6251578898384,0,1,7,-56733708892,23,4,1,6230962570906,0,1,7,25731601020,31,5,1,6245145998129,0,2,23,-70917136115,15,32164501275,47,5,1,6245145998129,0,1,15,32164501275,63,6,1,6238713097874,0,2,47,38597401530] ++ [31,38597401530,79,5,1,6002848730036,0,1,15,1243650841740,95,6,1,5996415829781,0,2,79,38597401530,31,1492381010088,111,6,1,5996415829781,0,2,79,38597401530,47,1492381010088,127,7,1,5989982929526,0,3,111,45030301785,95,45030301785,63,1741111178436,191,7,1,506511631609,0,1])) ++ (([63,40125410263855,255,8,1,257781463261,0,2,191,1989841346784,127,45857611730120,261,3,1,5986046908155,0,1,5,773344389783,263,4,1,5979614007900,0,2,261,25731601020,7,1031125853044,271,5,1,5993797435123,0,2,263,-70917136115,15,1288907316305,279,5,1,5973181107645,0,2,263,32164501275] ++ [23,1288907316305,287,6,1,5987364534868,0,3,279,-85100563338,271,38597401530,31,1546688779566,303,6,1,5987364534868,0,2,271,38597401530,47,1546688779566,319,7,1,5980931634613,0,3,303,45030301785,287,45030301785,63,1804470242827,335,6,1,5745067266775,0,2,271,1492381010088,79,1546688779566,351,7]) ++ ([1,5738634366520,0,3,335,45030301785,287,1741111178436,95,1804470242827,367,7,1,5738634366520,0,3,335,45030301785,303,1741111178436,111,1804470242827,383,8,1,5732201466265,0,4,367,51463202040,351,51463202040,319,1989841346784,127,2062251706088,447,8,1,248730168348,0,2,319,45857611730120,191,2062251706088,511,9] ++ [1,0,0,3,447,2238571515132,383,51589813196385,255,2320033169349])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511],30,511,-42996550714820,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5072729913488,0,40906349977726,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5066297013233,0,40899917077471,[(0, 6432900255)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5066297013233,0,40899917077471,[(0, 6432900255)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5059864112978,0,40887051276961,[(2, 12865800510),(1, 12865800510)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6243828371416,0,44438944052275,[(1, -2355062716366)],[5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6237395471161,0,44419645351510,[(5, 19298700765),(3, -3532594074549)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6251578898384,0,44496995387880,[(7, -56733708892)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6230962570906,0,44393913750490,[(7, 25731601020)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6245145998129,0,44464830886605,[(23, -70917136115),(15, 32164501275)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6245145998129,0,44464830886605,[(15, 32164501275)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6238713097874,0,44426233485075,[(47, 38597401530),(31, 38597401530)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6002848730036,0,48261272602784,[(15, 1243650841740)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5996415829781,0,48222675201254,[(79, 38597401530),(31, 1492381010088)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5996415829781,0,48222675201254,[(79, 38597401530),(47, 1492381010088)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5989982929526,0,48177644899469,[(111, 45030301785),(95, 45030301785),(63, 1741111178436)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,506511631609,0,4300823221220,[(63, 40125410263855)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,257781463261,0,2320033169349,[(191, 1989841346784),(127, 45857611730120)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5986046908155,0,48114009085994,[(5, 773344389783)],[261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,5979614007900,0,48088277484974,[(261, 25731601020),(7, 1031125853044)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5993797435123,0,48179810948567,[(263, -70917136115),(15, 1288907316305)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5973181107645,0,48056112983699,[(263, 32164501275),(23, 1288907316305)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5987364534868,0,48141213547037,[(279, -85100563338),(271, 38597401530),(31, 1546688779566)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5987364534868,0,48141213547037,[(271, 38597401530),(47, 1546688779566)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5980931634613,0,48096183245252,[(303, 45030301785),(287, 45030301785),(63, 1804470242827)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5745067266775,0,51686306700210,[(271, 1492381010088),(79, 1546688779566)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5738634366520,0,51641276398425,[(335, 45030301785),(287, 1741111178436),(95, 1804470242827)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5738634366520,0,51641276398425,[(335, 45030301785),(303, 1741111178436),(111, 1804470242827)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5732201466265,0,51589813196385,[(367, 51463202040),(351, 51463202040),(319, 1989841346784),(127, 2062251706088)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,248730168348,0,2238571515132,[(319, 45857611730120),(191, 2062251706088)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2238571515132),(383, 51589813196385),(255, 2320033169349)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 209, 1306445880328721),(28, 48, 10794141070922),(27, 128, -5486651318236189),(26, 26, -1122592100861292),(25, 39, -1682279634386842),(24, 10, -434429111917481),(23, 39, -1742369356873906),(22, 10, -448240056198782),(21, 20, -896748124654778),(20, 7, -314071300238669),(19, 7, -314731022717965),(18, 4, -179798300988370),(17, 1, -44571836141148),(16, 33, -5205558958145),(15, 9, -53843624884644),(14, 24, -1069853187717437),(13, 6, -268611169004201),(12, 9, -402615156586596),(11, 3, -134784822608830),(10, 9, -414972317259339),(9, 3, -138419281630225),(8, 6, -276900412242884),(7, 3, -138268379204314),(6, 3, -138515775134050),(5, 3, -138345574007374),(4, 1, -45345180530931),(3, 2, -85954504028110),(2, 1, -42990117814565),(1, 1, -42990117814565),(0, 1, -42996550714820)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07761

namespace NOTTKernel.R07761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07761
