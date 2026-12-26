import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[68424753707000000000,5,2,4],[46046113435710000,7,6,7],[2482893811573000000000,5,7,8],[361176279576000,28,5,7,5],[24828938115730000000,32,8,100,953,9530,5],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,7,-22213272432343,23,0,0,0,2573802902481,0,0,1,1,0,2632126646087,0,1,0,-58323743606,2,1,0,2563701892380,0,1,0,10101010101,3,2,1,2622025635986,0,2,2,-116647487212,1,20202020202,5,2,1,2485176128572,0,1,1,293901035030,7,3,1,2475075118471] ++ [0,2,5,30303030303,3,440851552545,11,3,1,2611924625885,0,1,3,30303030303,15,4,1,6092344069388,0,2,11,-13921677774012,7,-14469075803668,21,3,1,2543499872178,0,1,5,-174971230818,23,4,1,2533398862077,0,2,21,40404040404,7,-233294974424,31,5,1,6150667812994,0,2]) ++ ([23,-18086344754585,15,-291618718030,47,5,1,5721066779711,0,1,15,1856386448385,63,6,1,5779390523317,0,2,47,-349942461636,31,2227663738062,95,6,1,391479309878,0,1,31,34555131018696,127,7,1,20202020201,0,2,95,2598941027739,63,40314319521812,143,5,1,6082243059288,0,1,15,50505050500] ++ ([159,6,1,6140566802894,0,2,143,-349942461636,31,60606060600,175,6,1,5710965769611,0,2,143,2227663738062,47,60606060600,191,7,1,5769289513217,0,3,175,-408266205242,159,2598941027739,63,70707070700,223,7,1,381378299778,0,2,159,40314319521812,95,70707070700,255,8,1,10101010101,0,3] ++ [223,2970218317416,191,46073508024928,127,80808080800,447,8,1,5759188503116,0,1,191,80808080808,511,9,1,0,0,2,447,51832696528044,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,447,511],23,511,-22213272432343,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2573802902481,0,19272029810862,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] [⟨1,2632126646087,0,19330353554468,[(0, -58323743606)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend [⟨2,2563701892380,0,19330353554468,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend [⟨3,2622025635986,0,19447001041680,[(2, -116647487212),(1, 20202020202)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2485176128572,0,19036452519438,[(1, 293901035030)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2475075118471,0,19006149489135,[(5, 30303030303),(3, 440851552545)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2611924625885,0,23112492726102,[(3, 30303030303)],[11,15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6092344069388,0,37034170500114,[(11, -13921677774012),(7, -14469075803668)],[15,31,47,63,95,127,143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2543499872178,0,19279848503963,[(5, -174971230818)],[21,23,31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2533398862077,0,19239444463559,[(21, 40404040404),(7, -233294974424)],[23,31,63,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6150667812994,0,37325789218144,[(23, -18086344754585),(15, -291618718030)],[31,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,5721066779711,0,40136094231885,[(15, 1856386448385)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5779390523317,0,40486036693521,[(47, -349942461636),(31, 2227663738062)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,391479309878,0,2770658199448,[(31, 34555131018696)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,20202020201,0,171717171709,[(95, 2598941027739),(63, 40314319521812)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6082243059288,0,43025504468501,[(15, 50505050500)],[143,159,175,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6140566802894,0,43375446930137,[(143, -349942461636),(31, 60606060600)],[159,191,223,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5710965769611,0,45756150910595,[(143, 2227663738062),(47, 60606060600)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5769289513217,0,46164417115837,[(175, -408266205242),(159, 2598941027739),(63, 70707070700)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,381378299778,0,3061127408325,[(159, 40314319521812),(95, 70707070700)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,10101010101,0,90909090909,[(223, 2970218317416),(191, 46073508024928),(127, 80808080800)],[255,511]⟩] (List.replicate 191 (default : Site)))) (HAppend.hAppend [⟨21,5759188503116,0,51832696528044,[(191, 80808080808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 51832696528044),(255, 90909090909)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,447]⟩
def initial : Sparse.Cells := [(22, 122, 1201375575448294),(21, 38, -1328925210123556),(20, 84, 553021953869822),(19, 23, 6381963628958),(18, 38, -1331995917194260),(17, 10, -341820377580965),(16, 14, -526000438512802),(15, 5, -181145566781850),(14, 23, 57668995328892),(13, 9, -32654434799908),(12, 14, -497467512426219),(11, 5, -172116159792425),(10, 9, -343650613968172),(9, 4, -88449049325332),(8, 1, -22152666371737),(7, 5, -181398092034350),(6, 2, -44510607004595),(5, 3, -65636902070727),(4, 1, -21977695140919),(3, 2, -44571213065201),(2, 1, -22203171422242),(1, 1, -22271596175949),(0, 1, -22213272432343)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09464

namespace NOTTKernel.R09464
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09464
