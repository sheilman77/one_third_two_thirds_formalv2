import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,21,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018865370970,[],[[29166519699970000,7,5,6],[339614031621500000,4,6,7],[36872077137880000000,32,8,100,997,9970,5],[20961523300000000,1,0],[20961523300000000,1,1],[20961523300000000,1,2],[20961523300000000,1,3],[20961523300000000,1,4],[20961523300000000,1,5],[20961523300000000,1,6],[20961523300000000,1,7],[20961523300000000,1,8]]⟩
def wire : List Int := (([9,7,-34589003103074,28,0,0,0,3706073084755,0,0,1,1,0,3703976932425,0,1,0,2096152330,2,1,0,3703976932425,0,1,0,2096152330,3,2,1,3701880780095,0,2,2,4192304660,1,4192304660,5,2,1,3701880780095,0,1,1,4192304660,7,3,1,3699784627765] ++ ([0,2,5,6288456990,3,6288456990,11,3,1,3699784627765,0,1,3,6288456990,15,4,1,4669861337599,0,2,11,-3880306839336,7,-3880306839336,21,3,1,3947023642786,0,1,5,-735428588073,23,4,1,3944927490456,0,2,21,8384609320,7,-980571450764,31,5,1,4915004200290,0,2] ++ [23,-4850383549170,15,-1225714313455,47,5,1,1026179368130,0,1,15,18218409847345,63,6,1,1271322230821,0,2,47,-1470857176146,31,21862091816814,79,5,1,3941037824031,0,1,15,3644117567840,95,6,1,4186180686722,0,2,79,-1470857176146,31,4372941081408,111,6,1,297355854562,0,2,79,21862091816814])) ++ ([47,4372941081408,127,7,1,542498717253,0,3,111,-1716000038837,95,25505773786283,63,5101764594976,149,4,1,7093828791651,0,1,21,-12587220595460,151,5,1,7091732639321,0,2,149,10480761650,23,-15734025744325,159,6,1,8061809349155,0,2,151,-5820460259004,31,-18880830893190,191,7,1,4418127379686,0,2] ++ ([159,25505773786283,63,-22027636042055,223,7,1,7332985835587,0,2,159,5101764594976,95,-22027636042055,255,8,1,3689303866118,0,3,223,29149455755752,191,5830588108544,127,-25174441190920,407,6,1,3402428773203,0,1,151,22135823196708,415,7,1,4372505483037,0,2,407,-6790536968838,159,25825127062826,447,8,1,728823513568] ++ [0,2,415,29149455755752,191,29514430928944,479,8,1,3643681969469,0,2,415,5830588108544,223,29514430928944,511,9,1,0,0,3,479,32793137725221,447,6559411622112,255,33203734795062])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511],28,511,-34589003103074,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3706073084755,0,25036914568702,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3703976932425,0,25034818416372,[(0, 2096152330)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] [⟨2,3703976932425,0,25034818416372,[(0, 2096152330)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3701880780095,0,25030626111712,[(2, 4192304660),(1, 4192304660)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3701880780095,0,25030626111712,[(1, 4192304660)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3699784627765,0,25024337654722,[(5, 6288456990),(3, 6288456990)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3699784627765,0,25024337654722,[(3, 6288456990)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4669861337599,0,28904644494058,[(11, -3880306839336),(7, -3880306839336)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3947023642786,0,30151151076082,[(5, -735428588073)],[21,23,31,63,95,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3944927490456,0,30142766466762,[(21, 8384609320),(7, -980571450764)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4915004200290,0,34993150015932,[(23, -4850383549170),(15, -1225714313455)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1026179368130,0,10686234646713,[(15, 18218409847345)],[47,63,111,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1271322230821,0,13131058199118,[(47, -1470857176146),(31, 21862091816814)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3941037824031,0,28175385382119,[(15, 3644117567840)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4186180686722,0,33535067390425,[(79, -1470857176146),(31, 4372941081408)],[95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨15,297355854562,0,6313293565305,[(79, 21862091816814),(47, 4372941081408)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨16,542498717253,0,8029293604142,[(111, -1716000038837),(95, 25505773786283),(63, 5101764594976)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨17,7093828791651,0,51064634367384,[(21, -12587220595460)],[149,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,7091732639321,0,51054153605734,[(149, 10480761650),(23, -15734025744325)],[151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,8061809349155,0,61533994440690,[(151, -5820460259004),(31, -18880830893190)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4418127379686,0,36073842551056,[(159, 25505773786283),(63, -22027636042055)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7332985835587,0,62307568654165,[(159, 5101764594976),(95, -22027636042055)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3689303866118,0,33203734795062,[(223, 29149455755752),(191, 5830588108544),(127, -25174441190920)],[255,511]⟩])) (HAppend.hAppend (List.replicate 151 (default : Site)) (HAppend.hAppend [⟨23,3402428773203,0,28918330409026,[(151, 22135823196708)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4372505483037,0,35708867377864,[(407, -6790536968838),(159, 25825127062826)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,728823513568,0,6559411622112,[(415, 29149455755752),(191, 29514430928944)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3643681969469,0,32793137725221,[(415, 5830588108544),(223, 29514430928944)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 32793137725221),(447, 6559411622112),(255, 33203734795062)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(27, 188, 382497450254779),(26, 47, -1239437982406474),(25, 47, -280449550415045),(24, 19, -626169566944688),(23, 5, -142132621606138),(22, 94, -3068335906984181),(21, 28, -1550453655534554),(20, 28, -1034523708840077),(19, 14, -811636039373924),(18, 5, -252811737589678),(17, 1, -47905363829617),(16, 38, -506171005554878),(15, 10, -144079528717265),(14, 14, -501855415901524),(13, 5, -174063077302950),(12, 14, -271581597885345),(11, 5, -101191615905425),(10, 9, -359794522450516),(9, 4, -141980751544411),(8, 1, -35318143234157),(7, 5, -192283665142150),(6, 2, -69152852378188),(5, 3, -103729278567282),(4, 1, -34582714646084),(3, 2, -69165429292168),(2, 1, -34586906950744),(1, 1, -34586906950744),(0, 1, -34589003103074)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,39,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,25,[]⟩,⟨11,26,[]⟩,⟨15,20,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,14,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R09259

namespace NOTTKernel.R09259
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,21,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09259
