import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,7,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061759060160,[],[[34646964323870000,7,4,5],[339231952640200000,4,5,6],[18822727804570000000,1,7],[1268431143274000000000,5,6,7],[77198825200000000,1,0],[77198825200000000,1,1],[77198825200000000,1,2],[77198825200000000,1,3],[77198825200000000,1,4],[77198825200000000,1,5],[77198825200000000,1,6]]⟩
def wire : List Int := (([8,2,-15434186547023,30,0,0,0,1936311958095,0,0,1,1,0,1928592075575,0,1,0,7719882520,2,1,1,1928592075575,0,1,0,7719882520,3,2,1,3028983352847,0,2,2,-2200782554544,1,-2200782554544,5,2,1,1920872193055,0,1,1,15439765040,7,3,1,4536655475124] ++ ([0,2,5,-7847349846207,3,-4523016366831,9,2,1,1920872193055,0,1,1,15439765040,11,3,1,3021263470327,0,2,9,-3301173831816,3,23159647560,13,3,1,1913152310535,0,2,9,23159647560,5,23159647560,15,4,1,4528935592604,0,3,13,-10463133128276,11,-6030688489108,7,30879530080,23,4] ++ [1,203088861948,0,1,7,17334266452704,31,5,1,195368979428,0,2,23,38599412600,15,21667833065880,35,3,1,2846679514790,0,1,3,546911514171,39,4,1,4354351637067,0,2,35,-6030688489108,7,729215352228,43,4,1,2838959632270,0,2,35,30879530080,11,729215352228,47,5,1,4346631754547])) ++ (([0,3,43,-7538360611385,39,38599412600,15,911519190285,55,5,1,20785023891,0,2,39,21667833065880,23,911519190285,63,6,1,13065141371,0,3,55,46319295120,47,26001399679056,31,1093823028342,71,4,1,5137431970936,0,1,7,-2403105983248,79,5,1,5129712088416,0,2,71,38599412600,15,-3003882479060] ++ [87,5,1,803865357760,0,2,71,21667833065880,23,-3003882479060,95,6,1,796145475240,0,3,87,46319295120,79,26001399679056,31,-3604658974872,103,5,1,4955128132879,0,2,71,911519190285,39,-3003882479060,111,6,1,4947408250359,0,3,103,46319295120,79,1093823028342,47,-3604658974872,119,6,1,621561519703]) ++ ([0,3,103,26001399679056,87,1093823028342,55,-3604658974872,127,7,1,613841637183,0,4,119,54039177640,111,30334966292232,95,1276126866399,63,-4205435470684,207,6,1,4515870451233,0,1,79,3683049823098,223,7,1,182303838057,0,2,207,30334966292232,95,4296891460281,239,7,1,4333566613176,0,2,207,1276126866399] ++ [111,4296891460281,255,8,1,0,0,3,239,34668532905408,223,1458430704456,127,4910733097464])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255],30,255,-15434186547023,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1936311958095,0,11173212366242,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1928592075575,0,11165492483722,[(0, 7719882520)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,1928592075575,0,12273603643514,[(0, 7719882520)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3028983352847,0,14474386198058,[(2, -2200782554544),(1, -2200782554544)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1920872193055,0,11150052718682,[(1, 15439765040)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4536655475124,0,18997402564889,[(5, -7847349846207),(3, -4523016366831)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1920872193055,0,13026980240286,[(1, 15439765040)],[9,11,13,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3021263470327,0,17436265231894,[(9, -3301173831816),(3, 23159647560)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1913152310535,0,13003820592726,[(9, 23159647560),(5, 23159647560)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4528935592604,0,23466953721002,[(13, -10463133128276),(11, -6030688489108),(7, 30879530080)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,203088861948,0,1663136112185,[(7, 17334266452704)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,195368979428,0,1799120655122,[(23, 38599412600),(15, 21667833065880)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2846679514790,0,16388761498672,[(3, 546911514171)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4354351637067,0,22419449987780,[(35, -6030688489108),(7, 729215352228)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2838959632270,0,19168336694451,[(35, 30879530080),(11, 729215352228)],[43,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4346631754547,0,26706697305836,[(43, -7538360611385),(39, 38599412600),(15, 911519190285)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,20785023891,0,751616921900,[(39, 21667833065880),(23, 911519190285)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,13065141371,0,705297626780,[(55, 46319295120),(47, 26001399679056),(31, 1093823028342)],[63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5137431970936,0,27469474525737,[(7, -2403105983248)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5129712088416,0,31756721843793,[(71, 38599412600),(15, -3003882479060)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,803865357760,0,5801641459857,[(71, 21667833065880),(23, -3003882479060)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,796145475240,0,5755322164737,[(87, 46319295120),(79, 26001399679056),(31, -3604658974872)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4955128132879,0,30966171954160,[(71, 911519190285),(39, -3003882479060)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4947408250359,0,35245699389696,[(103, 46319295120),(79, 1093823028342),(47, -3604658974872)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,621561519703,0,4964772275104,[(103, 26001399679056),(87, 1093823028342),(55, -3604658974872)],[119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,613841637183,0,4910733097464,[(119, 54039177640),(111, 30334966292232),(95, 1276126866399),(63, -4205435470684)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4515870451233,0,31793396996688,[(79, 3683049823098)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,182303838057,0,1458430704456,[(207, 30334966292232),(95, 4296891460281)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4333566613176,0,34668532905408,[(207, 1276126866399),(111, 4296891460281)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 34668532905408),(223, 1458430704456),(127, 4910733097464)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 211, 1269600355736481),(28, 48, -1036132459299014),(27, 39, 93813952001681),(26, 11, -249350654836893),(25, 124, -117980417985090),(24, 22, -63317713710594),(23, 37, -959804184022907),(22, 8, -198646394940325),(21, 28, -110832983263846),(20, 6, -34332482666024),(19, 11, -289864202890971),(18, 3, -74768225867170),(17, 37, 12261408447729),(16, 8, -16075699907769),(15, 18, -418812332316637),(14, 5, -85831650167161),(13, 5, -111593314248710),(12, 2, -34160675409752),(11, 11, -33278361223595),(10, 3, -15556108559314),(9, 8, -191180715429121),(8, 2, -30775734503806),(7, 3, -53920379874253),(6, 1, -15411026899463),(5, 3, -67558907917426),(4, 1, -15411026899463),(3, 2, -35254498438094),(2, 1, -15426466664503),(1, 1, -15426466664503),(0, 1, -15434186547023)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,13,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,21,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04250

namespace NOTTKernel.R04250
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,7,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04250
