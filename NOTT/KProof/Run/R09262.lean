import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,21,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013195219626,[],[[29034402228240000,7,5,6],[305872246525500000,4,6,7],[40378373119210000000,32,8,100,997,9970,5],[14661355140000000,1,0],[14661355140000000,1,1],[14661355140000000,1,2],[14661355140000000,1,3],[14661355140000000,1,4],[14661355140000000,1,5],[14661355140000000,1,6],[14661355140000000,1,7],[14661355140000000,1,8]]⟩
def wire : List Int := (([9,7,-38184341329716,25,0,0,0,4051032531544,0,0,1,1,0,4049566396030,0,1,0,1466135514,2,1,0,4049566396030,0,1,0,1466135514,3,2,1,4048100260516,0,2,2,2932271028,1,2932271028,5,2,1,4048100260516,0,1,1,2932271028,7,3,1,4046634125002] ++ [0,2,5,4398406542,3,4398406542,11,3,1,4046634125002,0,1,3,4398406542,15,4,1,4989493052342,0,2,11,-3771435709360,7,-3771435709360,21,3,1,4269309120473,0,1,5,-663626579871,23,4,1,4267842984959,0,2,21,5864542056,7,-884835439828,31,5,1,5210701912299,0,2]) ++ ([23,-4714294636700,15,-1106044299785,47,5,1,1362936626622,0,1,15,18132782128600,63,6,1,1584145486579,0,2,47,-1327253159742,31,21759338554320,79,5,1,4610069678927,0,1,15,1897116867075,95,6,1,4831278538884,0,2,79,-1327253159742,31,2276540240490,111,6,1,983513253207,0,2,79,21759338554320] ++ ([47,2276540240490,127,7,1,1204722113164,0,3,111,-1548462019699,95,25385894980040,63,2655963613905,149,4,1,7103890454744,0,1,21,-11338325337084,151,5,1,7102424319230,0,2,149,7330677570,23,-14172906671355,159,6,1,8045283246570,0,2,151,-5657153564040,31,-17007488005626,191,7,1,4418726820850,0,2] ++ [159,25385894980040,63,-19842069339897,223,7,1,7665859873155,0,2,159,2655963613905,95,-19842069339897,255,8,1,4039303447435,0,3,223,29012451405760,191,3035386987320,127,-22676650674168,479,8,1,3626556425720,0,1,223,32314427579480,511,9,1,0,0,2,479,32639007831480,255,36353731026915])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479,511],25,511,-38184341329716,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4051032531544,0,28775301805862,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479,511]⟩] [⟨1,4049566396030,0,28773835670348,[(0, 1466135514)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,4049566396030,0,28773835670348,[(0, 1466135514)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,4048100260516,0,28770903399320,[(2, 2932271028),(1, 2932271028)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4048100260516,0,28770903399320,[(1, 2932271028)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4046634125002,0,28766504992778,[(5, 4398406542),(3, 4398406542)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4046634125002,0,28766504992778,[(3, 4398406542)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4989493052342,0,32537940702138,[(11, -3771435709360),(7, -3771435709360)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4269309120473,0,33383952426328,[(5, -663626579871)],[21,23,31,63,95,127,149,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4267842984959,0,33378087884272,[(21, 5864542056),(7, -884835439828)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5210701912299,0,38092382520972,[(23, -4714294636700),(15, -1106044299785)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1362936626622,0,14405158573538,[(15, 18132782128600)],[47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1584145486579,0,16333043966652,[(47, -1327253159742),(31, 21759338554320)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4610069678927,0,33887956887368,[(15, 1897116867075)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4831278538884,0,39062975332787,[(79, -1327253159742),(31, 2276540240490)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,983513253207,0,12128618333048,[(79, 21759338554320),(47, 2276540240490)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1204722113164,0,13677080352747,[(111, -1548462019699),(95, 25385894980040),(63, 2655963613905)],[127,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,7103890454744,0,59125190107805,[(21, -11338325337084)],[149,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,7102424319230,0,59117859430235,[(149, 7330677570),(23, -14172906671355)],[151,159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,8045283246570,0,64775012994275,[(151, -5657153564040),(31, -17007488005626)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,4418726820850,0,39389118014235,[(159, 25385894980040),(63, -19842069339897)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,7665859873155,0,64953435410960,[(159, 2655963613905),(95, -19842069339897)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,4039303447435,0,36353731026915,[(223, 29012451405760),(191, 3035386987320),(127, -22676650674168)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨23,3626556425720,0,32639007831480,[(223, 32314427579480)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 32639007831480),(255, 36353731026915)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(24, 122, 173156408293504),(23, 28, -746718715928623),(22, 94, -3411267811589323),(21, 28, -1651522688154063),(20, 28, -1076780137896078),(19, 14, -834379341555236),(18, 5, -262885035678348),(17, 1, -50181894840129),(16, 38, -718591734927038),(15, 10, -199140913307495),(14, 14, -576537866434939),(13, 5, -200249316794585),(12, 14, -320014355302844),(11, 5, -119070990486960),(10, 9, -390141146006054),(9, 4, -156018844830369),(8, 1, -38843569503045),(7, 5, -209734901129960),(6, 2, -76351089033264),(5, 3, -114526633549896),(4, 1, -38179942923174),(3, 2, -76359885846348),(2, 1, -38182875194202),(1, 1, -38182875194202),(0, 1, -38184341329716)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨11,13,[]⟩,⟨15,12,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,10,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09262

namespace NOTTKernel.R09262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,21,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09262
