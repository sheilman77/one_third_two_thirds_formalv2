import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063039138741,[],[[50000000000000000,7,6,7],[2363141292912000000000,5,7,8],[26368587070880000000,32,8,100,953,9530,5],[70043487490000000,1,0],[70043487490000000,1,1],[70043487490000000,1,2],[70043487490000000,1,3],[70043487490000000,1,4],[70043487490000000,1,5],[70043487490000000,1,6],[70043487490000000,1,7],[70043487490000000,1,8]]⟩
def wire : List Int := (([9,7,-23864442411005,22,0,0,0,2699897845829,0,0,1,1,0,2692893497080,0,1,0,7004348749,2,1,0,2692893497080,0,1,0,7004348749,3,2,1,2685889148331,0,2,2,14008697498,1,14008697498,5,2,1,2685889148331,0,1,1,14008697498,7,3,1,2678884799582] ++ [0,2,5,21013046247,3,21013046247,11,3,1,2678884799582,0,1,3,21013046247,15,4,1,6277771743745,0,2,11,-14395547776652,7,-14395547776652,21,3,1,2678884799582,0,1,5,21013046247,23,4,1,2671880450833,0,2,21,28017394996,7,28017394996,31,5,1,6270767394996,0,2]) ++ ([23,-17994434720815,15,35021743745,47,5,1,6270767394996,0,1,15,35021743745,63,6,1,6263763046247,0,2,47,42026092494,31,42026092494,95,6,1,21013046247,0,1,31,37498526092494,127,7,1,14008697498,0,2,95,49030441243,63,43748280441243,143,5,1,6544484809172,0,1,15,-1333565327135] ++ ([159,6,1,6537480460423,0,2,143,42026092494,31,-1600278392562,175,6,1,6537480460423,0,2,143,42026092494,47,-1600278392562,191,7,1,6530476111674,0,3,175,49030441243,159,49030441243,63,-1866991457989,223,7,1,287726111674,0,2,159,43748280441243,95,-1866991457989,255,8,1,280721762925,0,3] ++ [223,56034789992,191,49998034789992,127,-2133704523416,511,9,1,0,0,1,255,2526495866325])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,511],22,511,-23864442411005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2699897845829,0,20015956643321,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] [⟨1,2692893497080,0,20008952294572,[(0, 7004348749)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2692893497080,0,20008952294572,[(0, 7004348749)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2685889148331,0,19994943597074,[(2, 14008697498),(1, 14008697498)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2685889148331,0,19994943597074,[(1, 14008697498)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2678884799582,0,19973930550827,[(5, 21013046247),(3, 21013046247)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2678884799582,0,23579821843739,[(3, 21013046247)],[11,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6277771743745,0,37975369620391,[(11, -14395547776652),(7, -14395547776652)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2678884799582,0,19973930550827,[(5, 21013046247)],[21,23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2671880450833,0,19945913155831,[(21, 28017394996),(7, 28017394996)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6270767394996,0,37940347876646,[(23, -17994434720815),(15, 35021743745)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6270767394996,0,44183097876646,[(15, 35021743745)],[47,63,127,175,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6263763046247,0,44141071784152,[(47, 42026092494),(31, 42026092494)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,21013046247,0,441821784152,[(31, 37498526092494)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,14008697498,0,392791342909,[(95, 49030441243),(63, 43748280441243)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6544484809172,0,46372837190054,[(15, -1333565327135)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6537480460423,0,46330811097560,[(143, 42026092494),(31, -1600278392562)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,6537480460423,0,52573561097560,[(143, 42026092494),(47, -1600278392562)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,6530476111674,0,52524530656317,[(175, 49030441243),(159, 49030441243),(63, -1866991457989)],[191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,287726111674,0,2582530656317,[(159, 43748280441243),(95, -1866991457989)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,280721762925,0,2526495866325,[(223, 56034789992),(191, 49998034789992),(127, -2133704523416)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨21,0,0,0,[(255, 2526495866325)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(21, 84, 573530458305328),(20, 84, 361304805534028),(19, 23, 5069623037049),(18, 38, -1539841231504006),(17, 10, -396463620368920),(16, 14, -570020068516488),(15, 5, -197757647111490),(14, 23, 43937495850041),(13, 9, -20583311501964),(12, 14, -548396392796584),(11, 5, -190914711757090),(10, 9, -358070046334410),(9, 4, -95177595694060),(8, 1, -23822416318511),(7, 5, -191089820475815),(6, 2, -47644832637022),(5, 3, -71467248955533),(4, 1, -23843429364758),(3, 2, -47686858729516),(2, 1, -23857438062256),(1, 1, -23857438062256),(0, 1, -23864442411005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09466

namespace NOTTKernel.R09466
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09466
