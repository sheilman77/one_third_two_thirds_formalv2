import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,3,15,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055934957750,[],[[21293299241400000,3,4,5,4],[50041072933960000,7,5,6],[478295971419000000,6,6],[79907082500000000,1,0],[79907082500000000,1,1],[79907082500000000,1,2],[79907082500000000,1,3],[79907082500000000,1,4],[79907082500000000,1,5],[79907082500000000,1,6]]⟩
def wire : List Int := (([7,3,-37025587547526,26,0,0,0,6527480793131,0,0,1,1,1,6519490084881,0,1,0,7990708250,3,2,1,6531302144926,0,1,1,-23624120090,5,2,1,6511499376631,0,1,1,15981416500,7,3,1,6523311436676,0,2,5,-35436180135,3,23972124750,11,3,1,6523311436676] ++ ([0,1,3,23972124750,15,4,1,6515320728426,0,2,11,31962833000,7,31962833000,19,3,1,6290575675968,0,1,3,722179406874,23,4,1,6282584967718,0,2,19,31962833000,7,962905875832,27,4,1,6282584967718,0,2,19,31962833000,11,962905875832,31,5,1,6274594259468,0,3] ++ [27,39953541250,23,39953541250,15,1203632344790,47,5,1,472384851421,0,1,15,30214679385025,63,6,1,231658382463,0,2,47,1444358813748,31,36257615262030,64,1,1,6295822410668,0,1,0,231658382463,65,2,1,6287831702418,0,2,64,15981416500,1,463316764926,67,3,1,6299643762463,0,2])) ++ ([65,-35436180135,3,694975147389,69,3,1,6279840994168,0,2,65,23972124750,5,694975147389,71,4,1,6291653054213,0,3,69,-47248240180,67,31962833000,7,926633529852,75,4,1,6291653054213,0,2,67,31962833000,11,926633529852,79,5,1,6283662345963,0,3,75,39953541250,71,39953541250,15,1158291912315] ++ ([83,4,1,6058917293505,0,2,67,962905875832,19,926633529852,87,5,1,6050926585255,0,3,83,39953541250,71,1203632344790,23,1158291912315,91,5,1,6050926585255,0,3,83,39953541250,75,1203632344790,27,1158291912315,95,6,1,6042935877005,0,4,91,47944249500,87,47944249500,79,1444358813748,31,1389950294778] ++ [111,6,1,240726468958,0,2,79,36257615262030,47,1389950294778,127,7,1,0,0,3,111,1685085282706,95,42300551139035,63,1621608677241])))
def view : Image := ⟨[0,1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111,127],26,127,-37025587547526,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6527480793131,0,33301145653629,[],[0,1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,6519490084881,0,33293154945379,[(0, 7990708250)],[1,3,5,7,11,15,19,23,27,31,47,63,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,6531302144926,0,33336581833764,[(1, -23624120090)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨3,6511499376631,0,33277173528879,[(1, 15981416500)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨4,6523311436676,0,33312609709014,[(5, -35436180135),(3, 23972124750)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨5,6523311436676,0,33312609709014,[(3, 23972124750)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6515320728426,0,33280646876014,[(11, 31962833000),(7, 31962833000)],[15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨7,6290575675968,0,37951140313521,[(3, 722179406874)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨8,6282584967718,0,37919177480521,[(19, 31962833000),(7, 962905875832)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,6282584967718,0,37919177480521,[(19, 31962833000),(11, 962905875832)],[27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,6274594259468,0,37879223939271,[(27, 39953541250),(23, 39953541250),(15, 1203632344790)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,472384851421,0,3065967490989,[(15, 30214679385025)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,231658382463,0,1621608677241,[(47, 1444358813748),(31, 36257615262030)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6295822410668,0,37975359387056,[(0, 231658382463)],[64,65,67,69,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨14,6287831702418,0,37959377970556,[(64, 15981416500),(1, 463316764926)],[65,67,69,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,6299643762463,0,38014616918986,[(65, -35436180135),(3, 694975147389)],[67,71,75,79,83,87,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,6279840994168,0,37935405845806,[(65, 23972124750),(5, 694975147389)],[69,71,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6291653054213,0,37982654085986,[(69, -47248240180),(67, 31962833000),(7, 926633529852)],[71,79,87,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,6291653054213,0,37982654085986,[(67, 31962833000),(11, 926633529852)],[75,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6283662345963,0,37942700544736,[(75, 39953541250),(71, 39953541250),(15, 1158291912315)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6058917293505,0,42388448929785,[(67, 962905875832),(19, 926633529852)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,6050926585255,0,42348495388535,[(83, 39953541250),(71, 1203632344790),(23, 1158291912315)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6050926585255,0,42348495388535,[(83, 39953541250),(75, 1203632344790),(27, 1158291912315)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,6042935877005,0,42300551139035,[(91, 47944249500),(87, 47944249500),(79, 1444358813748),(31, 1389950294778)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,240726468958,0,1685085282706,[(79, 36257615262030),(47, 1389950294778)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 1685085282706),(95, 42300551139035),(63, 1621608677241)],[127]⟩]))))))).toArray,[1,3,5,7,11,15,19,23,27,31,47,63,64,65,67,69,71,75,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(25, 77, 367755371247486),(24, 18, -16650117588729),(23, 48, -1680330587179086),(22, 10, -353047603500714),(21, 15, -528992014578717),(20, 4, -142253036390304),(19, 15, -544352574785445),(18, 4, -145744072800924),(17, 8, -291587159443323),(16, 3, -109590923848800),(15, 3, -109749345995160),(14, 2, -73332227822913),(13, 1, -36793929165063),(12, 11, -13859609196738),(11, 3, -20331622618068),(10, 8, -287921985116154),(9, 2, -72341421678276),(8, 3, -108415567405355),(7, 1, -36319041552492),(6, 3, -110975660773143),(5, 1, -37017248834616),(4, 2, -74054300437527),(3, 1, -37001615422776),(2, 1, -37041220959366),(1, 1, -37017596839276),(0, 1, -37025587547526)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,17,[1,2,3,4,6,8,9,11,12,14,15]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10901

namespace NOTTKernel.R10901
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,3,15,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10901
