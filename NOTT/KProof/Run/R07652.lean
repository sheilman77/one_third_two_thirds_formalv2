import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,5,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015634988656,[],[[106542499849200000,2,1,2],[16589582957330000,7,3,4],[20128135972760000,7,4,5],[20665281130230000,7,5,6],[213084999698400000,6,6],[22335698080000000,1,0],[22335698080000000,1,1],[22335698080000000,1,2],[22335698080000000,1,3],[22335698080000000,1,4],[22335698080000000,1,5],[22335698080000000,1,6]]⟩
def wire : List Int := (([7,3,-15329134258867,26,0,0,0,2146484985636,0,0,1,1,1,2856056028040,0,1,0,-709571042404,2,1,1,13401418844,0,1,0,2133083566792,3,2,1,722972461248,0,2,2,-1419142084808,1,4266167133584,5,2,1,5484957274819,0,1,1,-5257802493558,7,3,1,3764207792432] ++ ([0,2,5,5162248447161,3,-9123705993552,15,4,1,1690681842487,0,1,7,8294103799780,23,4,1,2907834101479,0,1,7,3425494763812,31,5,1,834308151534,0,2,23,10367629749725,15,4281868454765,37,3,1,4915373626773,0,1,5,1708750944138,39,4,1,3194624144386,0,2,37,6882997929548] ++ [7,2278334592184,47,5,1,1121098194441,0,2,39,10367629749725,15,2847918240230,55,5,1,2338250453433,0,2,39,4281868454765,23,2847918240230,63,6,1,264724503488,0,3,55,12441155699670,47,5138242145718,31,3417501888276,65,2,1,2591331524552,0,1,1,529449006976,67,3,1,458247957760,0,2])) ++ ([65,6399250700376,3,794173510464,69,3,1,5220232771331,0,2,65,-7886703740337,5,794173510464,71,4,1,3499483288944,0,3,69,6882997929548,67,-12164941324736,7,1058898013952,79,5,1,1425957338999,0,2,71,10367629749725,15,1323622517440,87,5,1,2643109597991,0,2,71,4281868454765,23,1323622517440,95,6] ++ ([1,569583648046,0,3,87,12441155699670,79,5138242145718,31,1588347020928,101,4,1,4650649123285,0,2,69,2278334592184,37,1058898013952,103,5,1,2929899640898,0,3,101,8603747411935,71,2847918240230,39,1323622517440,111,6,1,856373690953,0,3,103,12441155699670,79,3417501888276,47,1588347020928,119,6,1,2073525949945] ++ [0,3,103,5138242145718,87,3417501888276,55,1588347020928,127,7,1,0,0,4,119,14514681649615,111,5994615836671,95,3987085536322,63,1853071524416])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,37,39,47,55,63,65,67,69,71,79,87,95,101,103,111,119,127],26,127,-15329134258867,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2146484985636,0,8836131099477,[],[0,1,2,3,5,7,15,23,31,37,39,47,55,63,65,67,69,71,79,87,95,101,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2856056028040,0,12388356751077,[(0, -709571042404)],[1,3,5,7,15,23,31,37,39,47,55,63,65,67,69,71,79,87,95,101,103,111,119,127]⟩] [⟨2,13401418844,0,6703047532685,[(0, 2133083566792)],[2,3,7,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,722972461248,0,8122189617493,[(2, -1419142084808),(1, 4266167133584)],[3,7,15,23,31,39,47,55,63,67,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5484957274819,0,23008794114398,[(1, -5257802493558)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3764207792432,0,17846545667237,[(5, 5162248447161),(3, -9123705993552)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,1690681842487,0,9552441867457,[(7, 8294103799780)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2907834101479,0,15638203162417,[(7, 3425494763812)],[23,31,55,63,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,834308151534,0,5270573412692,[(23, 10367629749725),(15, 4281868454765)],[31,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨9,4915373626773,0,24241941349407,[(5, 1708750944138)],[37,39,47,55,63,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,3194624144386,0,17358943419859,[(37, 6882997929548),(7, 2278334592184)],[39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1121098194441,0,6991313670134,[(39, 10367629749725),(15, 2847918240230)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2338250453433,0,14294227224086,[(39, 4281868454765),(23, 2847918240230)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,264724503488,0,1853071524416,[(55, 12441155699670),(47, 5138242145718),(31, 3417501888276)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,2591331524552,0,13727266807405,[(1, 529449006976)],[65,67,69,71,79,87,95,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,458247957760,0,7328016107029,[(65, 6399250700376),(3, 794173510464)],[67,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,5220232771331,0,26375955361313,[(65, -7886703740337),(5, 794173510464)],[69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3499483288944,0,19492957431765,[(69, 6882997929548),(67, -12164941324736),(7, 1058898013952)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1425957338999,0,9125327682040,[(71, 10367629749725),(15, 1323622517440)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2643109597991,0,16428241235992,[(71, 4281868454765),(23, 1323622517440)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,569583648046,0,3987085536322,[(87, 12441155699670),(79, 5138242145718),(31, 1588347020928)],[95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨21,4650649123285,0,27039518948276,[(69, 2278334592184),(37, 1058898013952)],[101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,2929899640898,0,18435771536341,[(101, 8603747411935),(71, 2847918240230),(39, 1323622517440)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,856373690953,0,5994615836671,[(103, 12441155699670),(79, 3417501888276),(47, 1588347020928)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,2073525949945,0,14514681649615,[(103, 5138242145718),(87, 3417501888276),(55, 1588347020928)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 14514681649615),(111, 5994615836671),(95, 3987085536322),(63, 1853071524416)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,37,39,47,55,63,65,67,69,71,79,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(25, 114, 147774069593698),(24, 33, -364822371112461),(23, 33, -153037878047853),(22, 15, -228749783357052),(21, 3, -57870483971368),(20, 28, -117028784335262),(19, 11, -170396322986622),(18, 11, -107104405519038),(17, 8, -158129220189156),(16, 2, -43898294318997),(15, 3, -33909389517561),(14, 1, -15509256294295),(13, 20, -42843539463500),(12, 7, -91460846872089),(11, 7, -52511974584345),(10, 4, -66639157423933),(9, 1, -19587756850691),(8, 6, -42431514254438),(7, 3, -50492917987906),(6, 3, -35887090880002),(5, 3, -60769402279342),(4, 1, -21296507794829),(3, 2, -26387730944570),(2, 1, -13196050692075),(1, 1, -16038705301271),(0, 1, -15329134258867)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,17,[]⟩,⟨3,8,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,4,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨65,2,[]⟩,⟨67,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07652

namespace NOTTKernel.R07652
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,5,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07652
