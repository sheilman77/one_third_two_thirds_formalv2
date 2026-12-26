import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029861476176,[],[[6954735404920000,7,0,1],[175861308539800000,4,4,5],[27703223075670000,7,5,6],[23215044406530000,7,6,7],[122704331294500000000,25,7,20,173],[37326845220000000,1,0],[37326845220000000,1,1],[37326845220000000,1,2],[37326845220000000,1,3],[37326845220000000,1,4],[37326845220000000,1,5],[37326845220000000,1,6],[37326845220000000,1,7]]⟩
def wire : List Int := (([8,1,-18307304479287,32,0,0,0,2656808050552,0,0,1,1,1,1784741877049,0,1,0,872066173503,2,1,1,3925558835247,0,1,0,-1268750784695,3,2,1,3053492661744,0,2,2,1744132347006,1,-2537501569390,5,2,1,1909036225144,0,1,1,-248588696190,7,3,1,3177787009839] ++ ([0,2,5,-3806252354085,3,-372883044285,11,3,1,3738323586768,0,1,3,-2054492775072,15,4,1,3990644967480,0,2,11,-1009285522848,7,-3251431830564,21,3,1,18663422608,0,1,5,5671118407608,23,4,1,1287414207303,0,2,21,-5075003138780,7,7561491210144,31,5,1,2100272164944,0,2] ++ [23,-4064289788205,15,9451864012680,47,5,1,2158612418627,0,1,15,9160162744265,63,6,1,268239616091,0,2,47,11342236815216,31,10992195293118,75,4,1,3606398840436,0,1,11,527698985328,79,5,1,3858720221148,0,2,75,-1261606903560,15,659623731660,95,6,1,1968347418612,0,2,79,11342236815216])) ++ (([31,791548477992,111,6,1,2026687672295,0,2,79,10992195293118,47,791548477992,127,7,1,136314869759,0,3,111,13232609617752,95,12824227841971,63,923473224324,130,2,1,3789243965488,0,1,2,272629739518,131,3,1,2917177791985,0,2,130,2616198520509,3,408944609277,135,4,1,3041472140080,0,2] ++ [131,-497177392380,7,545259479036,139,4,1,3602008717009,0,2,131,-2739323700096,11,545259479036,143,5,1,3854330097721,0,3,139,-1261606903560,135,-4064289788205,15,681574348795,151,5,1,1151099337544,0,2,135,9451864012680,23,681574348795,159,6,1,1963957295185,0,3,151,-4877147745846,143,11342236815216,31,817889218554]) ++ ([175,6,1,2022297548868,0,2,143,10992195293118,47,817889218554,191,7,1,131924746332,0,3,175,13232609617752,159,12824227841971,63,954204088313,203,5,1,3470083970677,0,2,139,659623731660,75,681574348795,207,6,1,3722405351389,0,3,203,-1513928284272,143,791548477992,79,817889218554,223,7,1,1832032548853] ++ [0,3,207,13232609617752,159,923473224324,95,954204088313,239,7,1,1890372802536,0,3,207,12824227841971,175,923473224324,111,954204088313,255,8,1,0,0,4,239,15122982420288,223,14656260390824,191,1055397970656,127,1090518958072])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,130,131,135,139,143,151,159,175,191,203,207,223,239,255],32,255,-18307304479287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2656808050552,0,10157100310023,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,130,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1784741877049,0,9285034136520,[(0, 872066173503)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] [⟨2,3925558835247,0,17870248076747,[(0, -1268750784695)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,130,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3053492661744,0,16126115729741,[(2, 1744132347006),(1, -2537501569390)],[3,7,11,15,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1909036225144,0,9533622832710,[(1, -248588696190)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3177787009839,0,16498998774026,[(5, -3806252354085),(3, -372883044285)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3738323586768,0,21444375841919,[(3, -2054492775072)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,3990644967480,0,22453661364767,[(11, -1009285522848),(7, -3251431830564)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,18663422608,0,3862504425102,[(5, 5671118407608)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1287414207303,0,8937507563882,[(21, -5075003138780),(7, 7561491210144)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2100272164944,0,13001797352087,[(23, -4064289788205),(15, 9451864012680)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2158612418627,0,13351838874185,[(15, 9160162744265)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,268239616091,0,2009602058969,[(47, 11342236815216),(31, 10992195293118)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,3606398840436,0,23995376711699,[(11, 527698985328)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3858720221148,0,25256983615259,[(75, -1261606903560),(15, 659623731660)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,1968347418612,0,13914746800043,[(79, 11342236815216),(31, 791548477992)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2026687672295,0,14323128575824,[(79, 10992195293118),(47, 791548477992)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,136314869759,0,1090518958072,[(111, 13232609617752),(95, 12824227841971),(63, 923473224324)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨18,3789243965488,0,20573363207590,[(2, 272629739518)],[130,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨19,2917177791985,0,17957164687081,[(130, 2616198520509),(3, 408944609277)],[131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,3041472140080,0,18454342079461,[(131, -497177392380),(7, 545259479036)],[135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,3602008717009,0,23960255724283,[(131, -2739323700096),(11, 545259479036)],[139,143,159,175,191,203,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,3854330097721,0,25221862627843,[(139, -1261606903560),(135, -4064289788205),(15, 681574348795)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,1151099337544,0,9002478066781,[(135, 9451864012680),(23, 681574348795)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1963957295185,0,13879625812627,[(151, -4877147745846),(143, 11342236815216),(31, 817889218554)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2022297548868,0,14288007588408,[(143, 10992195293118),(47, 817889218554)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,131924746332,0,1055397970656,[(175, 13232609617752),(159, 12824227841971),(63, 954204088313)],[191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,3470083970677,0,26374941724304,[(139, 659623731660),(75, 681574348795)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3722405351389,0,27888870008576,[(203, -1513928284272),(143, 791548477992),(79, 817889218554)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1832032548853,0,14656260390824,[(207, 13232609617752),(159, 923473224324),(95, 954204088313)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1890372802536,0,15122982420288,[(207, 12824227841971),(175, 923473224324),(111, 954204088313)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 15122982420288),(223, 14656260390824),(191, 1055397970656),(127, 1090518958072)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,130,131,135,139,143,151,159,175,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(31, 256, 746295190342377),(30, 63, -612751412171817),(29, 81, -865098614791692),(28, 30, -642228238762821),(27, 7, -138912084077809),(26, 70, -17600279048552),(25, 21, -245259926848417),(24, 35, -462978109651926),(23, 10, -108576527422595),(22, 16, -357298288235939),(21, 5, -102715101062061),(20, 6, -113570262554362),(19, 3, -53674000577551),(18, 1, -19303425524464),(17, 42, -17839141965394),(16, 12, -140833468590269),(15, 16, -204459383173853),(14, 7, -153810368636919),(13, 2, -40858250371638),(12, 14, -49453876226368),(11, 5, -67926209395136),(10, 9, -137168608545374),(9, 4, -54443746339493),(8, 1, -12012708594366),(7, 5, -113727023116461),(6, 2, -41913648342294),(5, 3, -60040508236779),(4, 1, -17683827001974),(3, 2, -37804662792150),(2, 1, -19576055263982),(1, 1, -17435238305784),(0, 1, -18307304479287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,12,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,15,[12,13]⟩,⟨23,7,[3]⟩,⟨31,4,[]⟩,⟨47,2,[]⟩,⟨63,4,[1]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def batchB029 : List Choice := [⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB029)⟩
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB029 : batchB029.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB029)
end NOTTKernel.R07122

namespace NOTTKernel.R07122
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07122
