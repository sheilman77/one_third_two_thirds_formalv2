import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,47,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006532041149,[],[[534862757116300000,0,4,5],[314308222838700000,0,7,8],[13300998697900000,4,6,7],[4923239557210000,7,7,8],[1765912515498000000,32,8,500,5119,10238,5],[7257823500000000,1,0],[7257823500000000,1,1],[7257823500000000,1,2],[7257823500000000,1,3],[7257823500000000,1,4],[7257823500000000,1,5],[7257823500000000,1,6],[7257823500000000,1,7],[7257823500000000,1,8]]⟩
def wire : List Int := ((([9,7,-11596637128904,36,0,0,0,889488298896,0,0,1,1,0,888762516546,0,1,0,725782350,2,1,0,888762516546,0,1,0,725782350,3,2,1,888036734196,0,2,2,1451564700,1,1451564700,5,2,1,888036734196,0,1,1,1451564700,7,3,1,887310951846] ++ [0,2,5,2177347050,3,2177347050,11,3,1,1009678071041,0,1,3,-364924010535,15,4,1,1018635415744,0,2,11,-35829378812,7,-525297855592,21,3,1,887310951846,0,1,5,2177347050,23,4,1,886585169496,0,2,21,2903129400,7,2903129400,31,5,1,1017909633394,0,2]) ++ ([23,-656622319490,15,3628911750,43,4,1,1008952288691,0,1,11,5351530700563,47,5,1,1027592760447,0,2,43,-93202358780,15,5303840847648,63,6,1,1026866978097,0,2,47,4354694100,31,-53744068218,79,5,1,875216519363,0,1,15,717094481905,95,6,1,874490737013,0,2,79,4354694100] ++ [31,860513378286,111,6,1,884173864066,0,2,79,5294883502945,47,860513378286,127,7,1,883448081716,0,3,111,5080476450,95,-62701412921,63,1003932274667,175,6,1,535502763109,0,1,47,2952539984028,191,7,1,534776980759,0,2,175,5080476450,63,3444629981366,239,7,1,392083866728,0,2])) ++ (([175,1003932274667,111,3444629981366,255,8,1,391358084378,0,3,239,5806258800,191,1147351171048,127,3936719978704,267,4,1,618319986663,0,1,11,4708514565899,271,5,1,627277331366,0,2,267,-44786723515,15,5099872650277,287,6,1,626551549016,0,2,271,4354694100,31,5491230734655,299,5,1,617594204313] ++ [0,2,267,5352256482913,43,5099872650277,303,6,1,636234676069,0,3,299,-111842830536,271,5294883502945,47,5491230734655,319,7,1,635508893719,0,3,303,5080476450,287,-62701412921,63,5882588819033,335,6,1,483858434985,0,2,271,860513378286,79,5491230734655,351,7,1,483132652635,0,3,335,5080476450]) ++ ([287,1003932274667,95,5882588819033,367,7,1,492815779688,0,3,335,5285926158242,303,1003932274667,111,5882588819033,383,8,1,492089997338,0,4,367,5806258800,351,-71658757624,319,1147351171048,127,6273946903411,431,7,1,144144678731,0,2,303,3444629981366,175,2739506590646,447,8,1,143418896381,0,3,431,5806258800] ++ [319,3936719978704,191,3130864675024,495,8,1,725782350,0,3,431,1147351171048,367,3936719978704,239,3130864675024,511,9,1,0,0,4,495,6532041150,447,1290770067429,383,4428809976042,255,3522222759402])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511],36,511,-11596637128904,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,889488298896,0,7163156159611,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩] [⟨1,888762516546,0,7162430377261,[(0, 725782350)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend [⟨2,888762516546,0,7162430377261,[(0, 725782350)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩] [⟨3,888036734196,0,7160978812561,[(2, 1451564700),(1, 1451564700)],[3,7,11,15,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,888036734196,0,7160978812561,[(1, 1451564700)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,887310951846,0,7158801465511,[(5, 2177347050),(3, 2177347050)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1009678071041,0,7780320188539,[(3, -364924010535)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1018635415744,0,7816149567351,[(11, -35829378812),(7, -525297855592)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,887310951846,0,7158801465511,[(5, 2177347050)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,886585169496,0,7155898336111,[(21, 2903129400),(7, 2903129400)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1017909633394,0,7812520655601,[(23, -656622319490),(15, 3628911750)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,1008952288691,0,6752727428092,[(11, 5351530700563)],[43,47,63,111,127,175,191,239,255,299,303,319,367,383,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1027592760447,0,6845929786872,[(43, -93202358780),(15, 5303840847648)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1026866978097,0,7866264723819,[(47, 4354694100),(31, -53744068218)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,875216519363,0,7400596019285,[(15, 717094481905)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,874490737013,0,7396241325185,[(79, 4354694100),(31, 860513378286)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,884173864066,0,6582026697540,[(79, 5294883502945),(47, 860513378286)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,883448081716,0,7458942738106,[(111, 5080476450),(95, -62701412921),(63, 1003932274667)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨18,535502763109,0,3893389802844,[(47, 2952539984028)],[175,191,239,255,431,447,495,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,534776980759,0,4421634742453,[(175, 5080476450),(63, 3444629981366)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,392083866728,0,3137396716174,[(175, 1003932274667),(111, 3444629981366)],[239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,391358084378,0,3522222759402,[(239, 5806258800),(191, 1147351171048),(127, 3936719978704)],[255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,618319986663,0,5124356603797,[(11, 4708514565899)],[267,271,287,299,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,627277331366,0,5169143327312,[(267, -44786723515),(15, 5099872650277)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,626551549016,0,5164788633212,[(271, 4354694100),(31, 5491230734655)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,617594204313,0,4486670363028,[(267, 5352256482913),(43, 5099872650277)],[299,303,319,367,383,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨26,636234676069,0,4598513193564,[(299, -111842830536),(271, 5294883502945),(47, 5491230734655)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,635508893719,0,5227490046133,[(303, 5080476450),(287, -62701412921),(63, 5882588819033)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨28,483858434985,0,4362231694868,[(271, 860513378286),(79, 5491230734655)],[335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,483132652635,0,4357151218418,[(335, 5080476450),(287, 1003932274667),(95, 5882588819033)],[351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,492815779688,0,3943252019854,[(335, 5285926158242),(303, 1003932274667),(111, 5882588819033)],[367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,492089997338,0,4428809976042,[(367, 5806258800),(351, -71658757624),(319, 1147351171048),(127, 6273946903411)],[383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨32,144144678731,0,1153883212198,[(303, 3444629981366),(175, 2739506590646)],[431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,143418896381,0,1290770067429,[(431, 5806258800),(319, 3936719978704),(191, 3130864675024)],[447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨34,725782350,0,6532041150,[(431, 1147351171048),(367, 3936719978704),(239, 3130864675024)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(495, 6532041150),(447, 1290770067429),(383, 4428809976042),(255, 3522222759402)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,175,191,239,255,267,271,287,299,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(35, 444, 502183999875432),(34, 86, 209509317483220),(33, 98, -34693483790434),(32, 25, 26202644042771),(31, 176, -517261682893154),(30, 42, -20524807959570),(29, 42, -241825853395912),(28, 12, -72713063345003),(27, 50, -201490203026357),(26, 18, -28418947767973),(25, 4, -6813186370252),(24, 16, -109292585546036),(23, 7, -49435115862215),(22, 2, -14501738452980),(21, 84, -357764640644302),(20, 19, -49680965807205),(19, 23, -128396967737600),(18, 7, -26558293988366),(17, 42, -371528342056369),(16, 12, -71485757517900),(15, 14, -158300330083407),(14, 5, -56757694804065),(13, 16, -156988316786240),(12, 7, -47226073876562),(11, 2, -13215706183652),(10, 9, -109309029154416),(9, 4, -46357517221616),(8, 1, -11592282434804),(7, 5, -60343167213590),(6, 2, -23918767584778),(5, 3, -34776847304412),(4, 1, -11594459781854),(3, 2, -23188919563708),(2, 1, -11595911346554),(1, 1, -11595911346554),(0, 1, -11596637128904)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,59,[]⟩]
def batchB002 : List Choice := [⟨7,39,[]⟩,⟨11,26,[]⟩,⟨15,18,[]⟩]
def batchB005 : List Choice := [⟨21,80,[1,30,31,33,50,51,53,59,60,72,74,76,77]⟩]
def batchB006 : List Choice := [⟨23,41,[1,12,13,15,21,33,35,37,38]⟩,⟨31,19,[15,16]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,5,[4]⟩,⟨79,8,[]⟩,⟨95,5,[3]⟩,⟨111,0,[]⟩,⟨127,3,[2]⟩,⟨175,2,[]⟩,⟨191,2,[]⟩]
def batchB017 : List Choice := [⟨239,2,[]⟩,⟨255,1,[]⟩,⟨267,5,[]⟩,⟨271,4,[]⟩,⟨287,2,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB017)))⟩
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB006 passB017)))
end NOTTKernel.R08733

namespace NOTTKernel.R08733
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,47,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08733
