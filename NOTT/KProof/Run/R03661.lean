import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10093502770832,[],[[50000000000000000,7,4,5],[28825420053770000000,1,7],[2129145840977000000000,5,5,7],[116878463540000000,1,0],[116878463540000000,1,1],[116878463540000000,1,2],[116878463540000000,1,3],[116878463540000000,1,4],[116878463540000000,1,5],[116878463540000000,1,6]]⟩
def wire : List Int := (([8,2,-25753371175625,29,0,0,0,2964356929855,0,0,1,1,0,2952669083501,0,1,0,11687846354,2,1,1,6324564924478,0,1,0,-3360207994623,3,2,1,6312877078124,0,2,2,23375692708,1,-6720415989246,5,2,1,2940981237147,0,1,1,23375692708,7,3,1,6301189231770] ++ ([0,2,5,-10080623983869,3,35063539062,9,2,1,2940981237147,0,1,1,23375692708,11,3,1,6301189231770,0,2,9,-10080623983869,3,35063539062,13,3,1,2929293390793,0,2,9,35063539062,5,35063539062,15,4,1,6289501385416,0,3,13,-13440831978492,11,46751385416,7,46751385416,23,4] ++ [1,46751385416,0,1,7,25017751385416,31,5,1,35063539062,0,2,23,58439231770,15,31272189231770,34,2,1,7054585396170,0,1,2,-1460040943384,35,3,1,7042897549816,0,2,34,35063539062,3,-2190061415076,39,4,1,7031209703462,0,2,35,46751385416,7,-2920081886768,43,4,1,7031209703462])) ++ (([0,2,35,46751385416,11,-2920081886768,47,5,1,7019521857108,0,3,43,58439231770,39,58439231770,15,-3650102358460,55,5,1,776771857108,0,2,39,31272189231770,23,-3650102358460,63,6,1,765084010754,0,3,55,70127078124,47,37526627078124,31,-4380122830152,71,4,1,6289501385416,0,1,7,46751385416] ++ [79,5,1,6277813539062,0,2,71,58439231770,15,58439231770,87,5,1,35063539062,0,2,71,31272189231770,23,58439231770,95,6,1,23375692708,0,3,87,70127078124,79,37526627078124,31,70127078124,103,5,1,7019521857108,0,2,71,-3650102358460,39,58439231770,111,6,1,7007834010754,0,3]) ++ ([103,70127078124,79,-4380122830152,47,70127078124,119,6,1,765084010754,0,3,103,37526627078124,87,-4380122830152,55,70127078124,127,7,1,753396164400,0,4,119,81814924478,111,43781064924478,95,-5110143301844,63,81814924478,239,7,1,6254437846354,0,1,111,5273773150800,255,8,1,0,0,2,239,50035502770832] ++ [127,6027169315200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255],29,255,-25753371175625,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2964356929855,0,16017783263859,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,2952669083501,0,16006095417505,[(0, 11687846354)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,6324564924478,0,26121782940436,[(0, -3360207994623)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,6312877078124,0,26098407247728,[(2, 23375692708),(1, -6720415989246)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2940981237147,0,15982719724797,[(1, 23375692708)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6301189231770,0,26063343708666,[(5, -10080623983869),(3, 35063539062)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2940981237147,0,18853573883820,[(1, 23375692708)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6301189231770,0,32306093708666,[(9, -10080623983869),(3, 35063539062)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2929293390793,0,18818510344758,[(9, 35063539062),(5, 35063539062)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6289501385416,0,32259342323250,[(13, -13440831978492),(11, 46751385416),(7, 46751385416)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,46751385416,0,1045592323250,[(7, 25017751385416)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,35063539062,0,987153091480,[(23, 58439231770),(15, 31272189231770)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7054585396170,0,37533115474050,[(2, -1460040943384)],[34,35,39,43,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,7042897549816,0,37498051934988,[(34, 35063539062),(3, -2190061415076)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7031209703462,0,37451300549572,[(35, 46751385416),(7, -2920081886768)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7031209703462,0,43694050549572,[(35, 46751385416),(11, -2920081886768)],[43,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7019521857108,0,43635611317802,[(43, 58439231770),(39, 58439231770),(15, -3650102358460)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,776771857108,0,6179111317802,[(39, 31272189231770),(23, -3650102358460)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,765084010754,0,6108984239678,[(55, 70127078124),(47, 37526627078124),(31, -4380122830152)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6289501385416,0,32259342323250,[(7, 46751385416)],[71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6277813539062,0,38443653091480,[(71, 58439231770),(15, 58439231770)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,35063539062,0,987153091480,[(71, 31272189231770),(23, 58439231770)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,23375692708,0,917026013356,[(87, 70127078124),(79, 37526627078124),(31, 70127078124)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,7019521857108,0,43635611317802,[(71, -3650102358460),(39, 58439231770)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,7007834010754,0,49808234239678,[(103, 70127078124),(79, -4380122830152),(47, 70127078124)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,765084010754,0,6108984239678,[(103, 37526627078124),(87, -4380122830152),(55, 70127078124)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,753396164400,0,6027169315200,[(119, 81814924478),(111, 43781064924478),(95, -5110143301844),(63, 81814924478)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,6254437846354,0,50035502770832,[(111, 5273773150800)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 50035502770832),(127, 6027169315200)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(28, 172, 1567974458871196),(27, 40, -1220110794582080),(26, 132, -8921206986404),(25, 24, -71316482368448),(24, 40, -1431061720614080),(23, 9, -310112605910077),(22, 28, -24824523083876),(21, 6, -25376820973614),(20, 11, -369027880148867),(19, 3, -97140853182117),(18, 40, -95113220614080),(17, 9, -47917105910077),(16, 20, -705773568689060),(15, 6, -202372081043200),(14, 6, -202372081043200),(13, 3, -96470982200779),(12, 1, -30573620113632),(11, 11, -44404880148867),(10, 3, -22227853182117),(9, 8, -272529858516220),(8, 2, -51366488195002),(7, 3, -97281107338365),(6, 1, -25718307636563),(5, 3, -97281107338365),(4, 1, -25718307636563),(3, 2, -61552302796057),(2, 1, -29113579170248),(1, 1, -25741683329271),(0, 1, -25753371175625)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,24,[]⟩,⟨7,16,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,23,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,2,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03661

namespace NOTTKernel.R03661
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03661
