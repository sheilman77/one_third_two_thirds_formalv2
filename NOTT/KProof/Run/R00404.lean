import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,7,23],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022265923798,[],[[66261352390300000,4,1,2],[26922009121870000,7,2,3],[33146886406120000,7,3,4],[189891289420000000,1,5],[17959890678830000000,1,6],[1521880418986000000000,5,4,6],[31808462570000000,1,0],[31808462570000000,1,1],[31808462570000000,1,2],[31808462570000000,1,3],[31808462570000000,1,4]]⟩
def wire : List Int := (([7,3,-12964685400980,26,0,0,0,1879120692647,0,0,1,1,1,4939070928267,0,1,0,-3059950235620,2,1,1,1165088057947,0,1,0,714032634700,3,2,1,4225038293567,0,2,2,-6119900471240,1,1428065269400,5,2,1,2188917892462,0,1,1,5500306071610,7,3,1,1474885257762] ++ ([0,2,5,2142097904100,3,8250459107415,9,2,1,3489536491961,0,1,1,2899068872612,11,3,1,2775503857261,0,2,9,2142097904100,3,4348603308918,13,3,1,739383456156,0,2,9,8250459107415,5,4348603308918,15,4,1,25350821456,0,3,13,2856130538800,11,11000612143220,7,5798137745224,17,2] ++ [1,5206817884650,0,1,1,-535493912766,19,3,1,4492785249950,0,2,17,2142097904100,3,-803240869149,21,3,1,2456664848845,0,2,17,8250459107415,5,-803240869149,23,4,1,1742632214145,0,3,21,2856130538800,19,11000612143220,7,-1070987825532,25,3,1,3757283448344,0,2,17,4348603308918,9,-803240869149])) ++ ([27,4,1,3043250813644,0,3,25,2856130538800,19,5798137745224,11,-1070987825532,29,4,1,1007130412539,0,3,25,11000612143220,21,5798137745224,13,-1070987825532,31,5,1,293097777839,0,4,29,3570163173500,27,13750765179025,23,7247672181530,15,-1338734781915,39,4,1,1455896128820,0,1,7,75956515768,47,5] ++ ([1,6361692514,0,2,39,7247672181530,15,94945644710,55,5,1,1723643085203,0,2,39,-1338734781915,23,94945644710,63,6,1,274108648897,0,3,55,8697206617836,47,-1606481738298,31,113934773652,87,5,1,1468523565248,0,1,23,1370543244485,95,6,1,18989128942,0,2,87,8697206617836,31,1644651893382] ++ [119,6,1,1449534436306,0,2,87,113934773652,55,1644651893382,127,7,1,0,0,3,119,10146741054142,95,132923902594,63,1918760542279])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,87,95,119,127],26,127,-12964685400980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1879120692647,0,9049953464790,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend [⟨1,4939070928267,0,13112264368019,[(0, -3059950235620)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,87,95,119,127]⟩] [⟨2,1165088057947,0,8335920830090,[(0, 714032634700)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend [⟨3,4225038293567,0,14455821301330,[(2, -6119900471240),(1, 1428065269400)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2188917892462,0,7611958296409,[(1, 5500306071610)],[5,7,13,15,21,23,29,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1474885257762,0,6205362193915,[(5, 2142097904100),(3, 8250459107415)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3489536491961,0,11513814094906,[(1, 2899068872612)],[9,11,13,15,25,27,29,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2775503857261,0,11407836591911,[(9, 2142097904100),(3, 4348603308918)],[11,15,27,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,739383456156,0,3263354987491,[(9, 8250459107415),(5, 4348603308918)],[13,15,29,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,25350821456,0,407224448691,[(13, 2856130538800),(11, 11000612143220),(7, 5798137745224)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,5206817884650,0,19396335822115,[(1, -535493912766)],[17,19,21,23,25,27,29,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,4492785249950,0,20025860120726,[(17, 2142097904100),(3, -803240869149)],[19,23,27,31,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,2456664848845,0,11145876714700,[(17, 8250459107415),(5, -803240869149)],[21,23,29,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1742632214145,0,9025247977506,[(21, 2856130538800),(19, 11000612143220),(7, -1070987825532)],[23,31,55,63,87,95,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3757283448344,0,16348351112696,[(17, 4348603308918),(9, -803240869149)],[25,27,29,31,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3043250813644,0,15528340975001,[(25, 2856130538800),(19, 5798137745224),(11, -1070987825532)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1007130412539,0,5347738969476,[(25, 11000612143220),(21, 5798137745224),(13, -1070987825532)],[29,31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,293097777839,0,1777575795976,[(29, 3570163173500),(27, 13750765179025),(23, 7247672181530),(15, -1338734781915)],[31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1455896128820,0,7559950985511,[(7, 75956515768)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6361692514,0,312278803981,[(39, 7247672181530),(15, 94945644710)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1723643085203,0,10615967160115,[(39, -1338734781915),(23, 94945644710)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,274108648897,0,1918760542279,[(55, 8697206617836),(47, -1606481738298),(31, 113934773652)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1468523565248,0,8830130520430,[(23, 1370543244485)],[87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,18989128942,0,132923902594,[(87, 8697206617836),(31, 1644651893382)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,1449534436306,0,10146741054142,[(87, 113934773652),(55, 1644651893382)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 10146741054142),(95, 132923902594),(63, 1918760542279)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(25, 109, 213685519912877),(24, 19, -113862573488223),(23, 38, 61719117125442),(22, 8, -47011834928610),(21, 52, -31785760250120),(20, 11, -85853387576031),(19, 11, -17162131868471),(18, 3, -24620567503476),(17, 30, -10186257690096),(16, 6, -25372884536496),(15, 8, -90491645871965),(14, 2, -26140333873585),(13, 8, -57976180884490),(12, 2, -19637240876090),(11, 3, -48991636988284),(10, 1, -16560129549366),(9, 8, -15044146067265),(8, 2, -11050833912645),(7, 3, -35253385846772),(6, 1, -13125566763988),(5, 3, -24848437050780),(4, 1, -10524329564990),(3, 2, -32967123604720),(2, 1, -12250652766280),(1, 1, -16024635636600),(0, 1, -12964685400980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,7,[]⟩,⟨3,0,[]⟩,⟨5,13,[]⟩,⟨7,6,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00404

namespace NOTTKernel.R00404
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,7,23],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00404
