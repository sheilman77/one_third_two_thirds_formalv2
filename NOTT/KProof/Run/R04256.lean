import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034174805281,[],[[66307045118000000,4,3,4],[33410646235530000,7,4,5],[311230984960700000,4,5,6],[20529560914150000000,1,7],[834870834906000000000,5,6,7],[42718506600000000,1,0],[42718506600000000,1,1],[42718506600000000,1,2],[42718506600000000,1,3],[42718506600000000,1,4],[42718506600000000,1,5],[42718506600000000,1,6]]⟩
def wire : List Int := (([8,2,-16794627784130,27,0,0,0,2082859046032,0,0,1,1,0,2126858724218,0,1,0,-43999678186,2,1,1,2078587195372,0,1,0,4271850660,3,2,1,3179584642794,0,2,2,-2201994894844,1,-2105451837152,5,2,1,2122586873558,0,1,1,8543701320,7,3,1,4285031312938] ++ ([0,2,5,-6487333318140,3,-3316340010432,9,2,1,1411244893533,0,1,1,1431227661370,11,3,1,2463970812109,0,2,9,-3158177755728,3,2146841492055,13,3,1,1406973042873,0,2,9,12815551980,5,2146841492055,15,4,1,3569417482253,0,3,13,-8649777757520,11,-4421786680576,7,2862455322740,23,4] ++ [1,724072148875,0,1,7,14243836656252,31,5,1,8458318190,0,2,23,3578069153425,15,17804795820315,35,3,1,3177491409029,0,1,3,6279701295,39,4,1,4282938079173,0,2,35,-4421786680576,7,8372935060,43,4,1,2461877578344,0,2,35,2862455322740,11,8372935060,47,5,1,3567324248488])) ++ ([0,3,43,-5527233350720,39,3578069153425,15,10466168825,55,5,1,721978915110,0,2,39,17804795820315,23,10466168825,63,6,1,6365084425,0,3,55,4293682984110,47,21365754984378,31,12559402590,71,4,1,5496751485022,0,1,7,-4846880688336,79,5,1,4781137654337,0,2,71,3578069153425,15,-6058600860420] ++ ([87,5,1,1935792320959,0,2,71,17804795820315,23,-6058600860420,95,6,1,1220178490274,0,3,87,4293682984110,79,21365754984378,31,-7270321032504,103,5,1,5494658251257,0,2,71,10466168825,39,-6058600860420,111,6,1,4779044420572,0,3,103,4293682984110,79,12559402590,47,-7270321032504,119,6,1,1933699087194] ++ [0,3,103,21365754984378,87,12559402590,55,-7270321032504,127,7,1,1218085256509,0,4,119,5009296814795,111,24926714148441,95,14652636355,63,-8482041204588,255,8,1,0,0,1,127,9744682052072])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255],27,255,-16794627784130,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2082859046032,0,11830261848033,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,2126858724218,0,11874261526219,[(0, -43999678186)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,2078587195372,0,13578771154475,[(0, 4271850660)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,3179584642794,0,15780766049319,[(2, -2201994894844),(1, -2105451837152)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2122586873558,0,12577059804924,[(1, 8543701320)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4285031312938,0,19097106059751,[(5, -6487333318140),(3, -3316340010432)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1411244893533,0,10443033864849,[(1, 1431227661370)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2463970812109,0,14658209389813,[(9, -3158177755728),(3, 2146841492055)],[11,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1406973042873,0,10430218312869,[(9, 12815551980),(5, 2146841492055)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3569417482253,0,19079996070389,[(13, -8649777757520),(11, -4421786680576),(7, 2862455322740)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,724072148875,0,4853269403499,[(7, 14243836656252)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,8458318190,0,1275200250074,[(23, 3578069153425),(15, 17804795820315)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3177491409029,0,18939332971333,[(3, 6279701295)],[35,39,43,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,4282938079173,0,23361119651909,[(35, -4421786680576),(7, 8372935060)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2461877578344,0,17101162481142,[(35, 2862455322740),(11, 8372935060)],[43,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3567324248488,0,22628395831862,[(43, -5527233350720),(39, 3578069153425),(15, 10466168825)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,721978915110,0,5556323831594,[(39, 17804795820315),(23, 10466168825)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6365084425,0,1262640847484,[(55, 4293682984110),(47, 21365754984378),(31, 12559402590)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,5496751485022,0,31857813492852,[(7, -4846880688336)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,4781137654337,0,31125089672805,[(71, 3578069153425),(15, -6058600860420)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1935792320959,0,14053017672537,[(71, 17804795820315),(23, -6058600860420)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1220178490274,0,9759334688427,[(87, 4293682984110),(79, 21365754984378),(31, -7270321032504)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,5494658251257,0,36119733851245,[(71, 10466168825),(39, -6058600860420)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4779044420572,0,34671396200513,[(103, 4293682984110),(79, 12559402590),(47, -7270321032504)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1933699087194,0,14753978866867,[(103, 21365754984378),(87, 12559402590),(55, -7270321032504)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1218085256509,0,9744682052072,[(119, 5009296814795),(111, 24926714148441),(95, 14652636355),(63, -8482041204588)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 9744682052072)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(26, 124, 408436567055261),(25, 124, -799904007401667),(24, 22, -237550893398882),(23, 37, -996831123785803),(22, 8, -227317627597361),(21, 28, -227976398318129),(20, 6, -72343601672131),(19, 11, -292311996750458),(18, 3, -82427169292790),(17, 37, -56613294564844),(16, 8, -50728492159922),(15, 18, -380823338154282),(14, 5, -84382165974878),(13, 5, -114628852508946),(12, 2, -37923870725192),(11, 11, -44132671270814),(10, 3, -25155017259026),(9, 8, -172150228034583),(8, 2, -30077826517907),(7, 3, -52208324700346),(6, 1, -15407399800946),(5, 3, -67886527227782),(4, 1, -16830083760996),(3, 2, -37936430127782),(2, 1, -16790355933470),(1, 1, -16838627462316),(0, 1, -16794627784130)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB014 : List Choice := [⟨55,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R04256

namespace NOTTKernel.R04256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04256
