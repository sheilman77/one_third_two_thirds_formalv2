import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029418057198,[],[[143595106026300000,4,4,5],[42779673361550000,7,5,6],[113829404490000000,1,7],[22123851465450000000,1,8],[2068850862632000000000,5,6,8],[32686730220000000,1,0],[32686730220000000,1,1],[32686730220000000,1,2],[32686730220000000,1,3],[32686730220000000,1,4],[32686730220000000,1,5],[32686730220000000,1,6]]⟩
def wire : List Int := (([9,7,-21165848877248,26,0,0,0,2246648798145,0,0,1,1,0,2243380125123,0,1,0,3268673022,2,1,0,2243380125123,0,1,0,3268673022,3,2,1,2240111452101,0,2,2,6537346044,1,6537346044,5,2,1,5476788333323,0,1,1,-6466816416400,7,3,1,5473519660301] ++ ([0,2,5,9806019066,3,-9700224624600,11,3,1,2236842779079,0,1,3,9806019066,15,4,1,5574788224467,0,2,11,-13351781781552,7,-405074256664,21,3,1,3933031362851,0,1,5,4631270911416,23,4,1,3929762689829,0,2,21,13074692088,7,6175027881888,31,5,1,4031031253995,0,2] ++ [23,-506342820830,15,7718784852360,47,5,1,1561677256965,0,1,15,20065554837510,63,6,1,17920286493,0,2,47,9262541822832,31,24078665805012,69,3,1,5613785271192,0,1,5,-410990813607,71,4,1,5610516598170,0,2,69,13074692088,7,-547987751476,79,5,1,5711785162336,0,2,71,-506342820830])) ++ ([15,-684984689345,85,4,1,4070028300720,0,2,69,6175027881888,21,-547987751476,87,5,1,4066759627698,0,3,85,16343365110,71,7718784852360,23,-684984689345,95,6,1,4168028191864,0,3,87,-607611384996,79,9262541822832,31,-821981627214,111,6,1,1698674194834,0,2,79,24078665805012,47,-821981627214,127,7] ++ ([1,154917224362,0,3,111,10806298793304,95,28091776772514,63,-958978565083,191,7,1,6537346044,0,1,63,79680583143,255,8,1,143534283913,0,2,191,-1095975502952,127,91063523592,367,7,1,1555139910921,0,1,111,1004739987391,383,8,1,11382940449,0,2,367,12350055763776,127,1148274271304,511,9] ++ [1,0,0,2,383,102446464041,255,1291808555217])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,367,383,511],26,511,-21165848877248,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2246648798145,0,16271440552330,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend [⟨1,2243380125123,0,16268171879308,[(0, 3268673022)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,367,383,511]⟩] [⟨2,2243380125123,0,16268171879308,[(0, 3268673022)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend [⟨3,2240111452101,0,16261634533264,[(2, 6537346044),(1, 6537346044)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5476788333323,0,28492182223094,[(1, -6466816416400)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5473519660301,0,29198536039086,[(5, 9806019066),(3, -9700224624600)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2236842779079,0,16251828514198,[(3, 9806019066)],[11,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5574788224467,0,29603610295750,[(11, -13351781781552),(7, -405074256664)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3933031362851,0,23860911311678,[(5, 4631270911416)],[21,23,31,63,85,87,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3929762689829,0,23847836619590,[(21, 13074692088),(7, 6175027881888)],[23,31,63,87,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4031031253995,0,24354179440420,[(23, -506342820830),(15, 7718784852360)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1561677256965,0,9538055458240,[(15, 20065554837510)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,17920286493,0,275513635408,[(47, 9262541822832),(31, 24078665805012)],[63,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,5613785271192,0,34926257369861,[(5, -410990813607)],[69,71,79,85,87,95,111,127,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5610516598170,0,35629342512831,[(69, 13074692088),(7, -547987751476)],[71,79,87,95,111,127,255,367,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,5711785162336,0,36135685333661,[(71, -506342820830),(15, -684984689345)],[79,95,111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,4070028300720,0,28751229487973,[(69, 6175027881888),(21, -547987751476)],[85,87,95,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4066759627698,0,28734886122863,[(85, 16343365110),(71, 7718784852360),(23, -684984689345)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,4168028191864,0,29342497507859,[(87, -607611384996),(79, 9262541822832),(31, -821981627214)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1698674194834,0,12057019528649,[(79, 24078665805012),(47, -821981627214)],[111,127,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,154917224362,0,1250720735345,[(111, 10806298793304),(95, 28091776772514),(63, -958978565083)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,6537346044,0,195833052265,[(63, 79680583143)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,143534283913,0,1291808555217,[(191, -1095975502952),(127, 91063523592)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) (HAppend.hAppend [⟨23,1555139910921,0,12452502227817,[(111, 1004739987391)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,11382940449,0,102446464041,[(367, 12350055763776),(127, 1148274271304)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 102446464041),(255, 1291808555217)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(25, 140, 436046591713130),(24, 70, 240597519023368),(23, 14, -116548249330584),(22, 70, 97851221341702),(21, 14, -11846307406186),(20, 56, 119941628468064),(19, 14, -130614609154058),(18, 28, -660914159633176),(17, 10, -230039080133030),(16, 2, -45411473013031),(15, 9, -283997081872194),(14, 4, -119003401563697),(13, 1, -28040387434233),(12, 14, -12961835570188),(11, 5, -59215611390902),(10, 9, -216766925538554),(9, 4, -93792092938582),(8, 1, -22998125709210),(7, 5, -159543385578452),(6, 2, -42292473678232),(5, 3, -89332125567124),(4, 1, -27629396620626),(3, 2, -42312085716364),(2, 1, -21162580204226),(1, 1, -21162580204226),(0, 1, -21165848877248)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09123

namespace NOTTKernel.R09123
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09123
