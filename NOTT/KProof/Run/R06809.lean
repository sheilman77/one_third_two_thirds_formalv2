import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,1,35],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10111111111111,[],[[596833477829000000000,5,1,3],[92563688272550000,2,3,4],[37759463783600000,7,4,5],[19038462050530000000,1,6],[1887973189180000000000,5,5,6],[158730158730000000,1,0],[158730158730000000,1,1],[158730158730000000,1,2],[158730158730000000,1,3],[158730158730000000,1,4],[158730158730000000,1,5]]⟩
def wire : List Int := (([7,3,-13104076152441,26,0,0,0,2595917778119,0,0,1,1,1,5406529423768,0,1,0,-2810611645649,2,1,1,1386377806588,0,1,0,1209539971531,3,2,1,4196989452237,0,2,2,-5621223291298,1,2419079943062,5,2,1,5390656407895,0,1,1,31746031746,7,3,1,4181116436364] ++ ([0,2,5,3628619914593,3,47619047619,11,3,1,2926676148742,0,1,3,3810939910485,15,4,1,2910803132869,0,2,11,63492063492,7,5081253213980,21,3,1,2511599306772,0,1,5,8637171303369,23,4,1,1302059335241,0,2,21,4838159886124,7,11516228404492,31,5,1,31746031746,0,2] ++ [23,6351566517475,15,14395285505615,33,2,1,5390656407895,0,1,1,31746031746,35,3,1,4181116436364,0,2,33,3628619914593,3,47619047619,37,3,1,5374783392022,0,2,33,47619047619,5,47619047619,39,4,1,4165243420491,0,3,37,4838159886124,35,63492063492,7,63492063492,43,4,1,2910803132869])) ++ ([0,2,35,5081253213980,11,63492063492,47,5,1,2894930116996,0,3,43,79365079365,39,6351566517475,15,79365079365,53,4,1,2495726290899,0,2,37,11516228404492,21,63492063492,55,5,1,1286186319368,0,3,53,6047699857655,39,14395285505615,23,79365079365,63,6,1,15873015873,0,3,55,7621879820970] ++ ([47,17274342606738,31,95238095238,99,4,1,4165243420491,0,1,35,63492063492,103,5,1,4149370404618,0,2,99,79365079365,39,79365079365,107,5,1,2894930116996,0,2,99,6351566517475,43,79365079365,111,6,1,2879057101123,0,3,107,95238095238,103,7621879820970,47,95238095238,119,6,1,1270313303495] ++ [0,2,103,17274342606738,55,95238095238,127,7,1,0,0,3,119,8892193124465,111,20153399707861,63,111111111111])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,99,103,107,111,119,127],26,127,-13104076152441,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2595917778119,0,13710079856168,[],[0,1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,5406529423768,0,20064992945063,[(0, -2810611645649)],[1,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,99,103,107,111,119,127]⟩] [⟨2,1386377806588,0,12500539884637,[(0, 1209539971531)],[2,3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,4196989452237,0,18121763175935,[(2, -5621223291298),(1, 2419079943062)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5390656407895,0,20033246913317,[(1, 31746031746)],[5,7,15,21,23,31,37,39,47,53,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4181116436364,0,18074144128316,[(5, 3628619914593),(3, 47619047619)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2926676148742,0,14665126775456,[(3, 3810939910485)],[11,15,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2910803132869,0,14601634711964,[(11, 63492063492),(7, 5081253213980)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2511599306772,0,11396075609948,[(5, 8637171303369)],[21,23,31,53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1302059335241,0,6557915723824,[(21, 4838159886124),(7, 11516228404492)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,31746031746,0,206349206349,[(23, 6351566517475),(15, 14395285505615)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,5390656407895,0,25344538241847,[(1, 31746031746)],[33,35,37,39,43,47,53,55,63,99,103,107,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,4181116436364,0,22191768501188,[(33, 3628619914593),(3, 47619047619)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5374783392022,0,25296919194228,[(33, 47619047619),(5, 47619047619)],[37,39,47,53,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4165243420491,0,22128276437696,[(37, 4838159886124),(35, 63492063492),(7, 63492063492)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2910803132869,0,17464818797214,[(35, 5081253213980),(11, 63492063492)],[43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2894930116996,0,17385453717849,[(43, 79365079365),(39, 6351566517475),(15, 79365079365)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,2495726290899,0,13780690789736,[(37, 11516228404492),(21, 63492063492)],[53,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,1286186319368,0,7732990932081,[(53, 6047699857655),(39, 14395285505615),(23, 79365079365)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,15873015873,0,111111111111,[(55, 7621879820970),(47, 17274342606738),(31, 95238095238)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 35 (default : Site)) (HAppend.hAppend [⟨20,4165243420491,0,26245900810568,[(35, 63492063492)],[99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,4149370404618,0,26166535731203,[(99, 79365079365),(39, 79365079365)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,2894930116996,0,20248637803099,[(99, 6351566517475),(43, 79365079365)],[107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,2879057101123,0,20153399707861,[(107, 95238095238),(103, 7621879820970),(47, 95238095238)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,1270313303495,0,8892193124465,[(103, 17274342606738),(55, 95238095238)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 8892193124465),(111, 20153399707861),(63, 111111111111)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,33,35,37,39,43,47,53,55,63,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(25, 105, 1025934687112853),(24, 26, 40203830639206),(23, 37, -297188492890742),(22, 8, -74717644765114),(21, 11, -150061234472006),(20, 3, -42979974893273),(19, 42, 301379872270780),(18, 15, -1181274991476),(17, 3, -15820467027949),(16, 18, -158726482160480),(15, 5, -51189194821091),(14, 8, -107954275451748),(13, 2, -31670645437450),(12, 3, -43170451083749),(11, 1, -15882941766344),(10, 9, 35164122329760),(9, 4, -11029376447124),(8, 1, -7245770462975),(7, 5, -51189194821091),(6, 2, -23389487506266),(5, 3, -43170451083749),(4, 1, -15882941766344),(3, 2, -31011367327236),(2, 1, -11894536180910),(1, 1, -15914687798090),(0, 1, -13104076152441)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06809

namespace NOTTKernel.R06809
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,1,35],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06809
