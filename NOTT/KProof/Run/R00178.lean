import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218547084058047213126118,[],[[2008470284213907224615270000,7,2,3],[31409687995082061395715800000,4,3,4],[3360616240169808567861010000,7,4,5],[299417726914200000,24,5,1214711769170000,7714446721778647],[6392191480078688543530000000,1,0],[6392191480078688543530000000,1,1],[6392191480078688543530000000,1,2],[6392191480078688543530000000,1,3],[6392191480078688543530000000,1,4],[6392191480078688543530000000,1,5]]⟩
def wire : List Int := (([6,0,-16114577570054,30,0,0,1,3713388474257,0,0,1,1,1,4307336474579,0,1,0,-593948000322,2,1,1,3896370431595,0,1,0,-182981957338,3,2,1,4490318431917,0,2,2,-1187896000644,1,-365963914676,5,2,1,2237653913956,0,1,1,4139365121246,7,3,1,2420635871294] ++ ([0,2,5,-548945872014,3,6209047681869,9,2,1,3181511179981,0,1,1,2251650589196,11,3,1,3364493137319,0,2,9,-548945872014,3,3377475883794,13,3,1,1111828619358,0,2,9,6209047681869,5,3377475883794,15,4,1,1294810576696,0,3,13,-731927829352,11,8278730242492,7,4503301178392,18,2] ++ [1,2834403831797,0,1,2,2123933199596,19,3,1,3428351832119,0,2,18,-1781844000966,3,3185899799394,23,4,1,1358669271496,0,2,19,8278730242492,7,4247866399192,27,4,1,2302526537521,0,2,19,4503301178392,11,4247866399192,31,5,1,232843976898,0,3,27,10348412803115,23,5629126472990,15,5309832998990])) ++ (([32,1,1,3480544497359,0,1,0,232843976898,33,2,1,4074492497681,0,2,32,-1187896000644,1,465687953796,34,2,1,3663526454697,0,2,32,-365963914676,2,465687953796,35,3,1,4257474455019,0,3,34,-1781844000966,33,-548945872014,3,698531930694,37,3,1,2004809937058,0,2,33,6209047681869] ++ [5,698531930694,39,4,1,2187791894396,0,3,37,-731927829352,35,8278730242492,7,931375907592,41,3,1,2948667203083,0,2,33,3377475883794,9,698531930694,43,4,1,3131649160421,0,3,41,-731927829352,35,4503301178392,11,931375907592,45,4,1,878984642460,0,3,41,8278730242492,37,4503301178392,13,931375907592]) ++ ([47,5,1,1061966599798,0,4,45,-914909786690,43,10348412803115,39,5629126472990,15,1164219884490,50,3,1,2601559854899,0,2,34,3185899799394,18,698531930694,51,4,1,3195507855221,0,3,50,-2375792001288,35,4247866399192,19,931375907592,55,5,1,1125825294598,0,3,51,10348412803115,39,5309832998990,23,1164219884490] ++ [59,5,1,2069682560623,0,3,51,5629126472990,43,5309832998990,27,1164219884490,63,6,1,0,0,4,59,12418095363738,55,6754951767588,47,6371799598788,31,1397063861388])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,32,33,34,35,37,39,41,43,45,47,50,51,55,59,63],30,63,-16114577570054,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3713388474257,0,12897862035744,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,32,33,34,35,37,39,41,43,45,47,50,51,55,59,63]⟩] (HAppend.hAppend [⟨1,4307336474579,0,13491810036066,[(0, -593948000322)],[1,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨2,3896370431595,0,15647009775500,[(0, -182981957338)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,4490318431917,0,17419245720639,[(2, -1187896000644),(1, -365963914676)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2237653913956,0,9352444914820,[(1, 4139365121246)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2420635871294,0,11210198038770,[(5, -548945872014),(3, 6209047681869)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3181511179981,0,12184016712895,[(1, 2251650589196)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3364493137319,0,14985627102870,[(9, -548945872014),(3, 3377475883794)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1111828619358,0,5974969031026,[(9, 6209047681869),(5, 3377475883794)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1294810576696,0,6706896860378,[(13, -731927829352),(11, 8278730242492),(7, 4503301178392)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2834403831797,0,13523076575904,[(2, 2123933199596)],[18,19,23,27,31,50,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,3428351832119,0,15304920576870,[(18, -1781844000966),(3, 3185899799394)],[19,23,27,31,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1358669271496,0,7026190334378,[(19, 8278730242492),(7, 4247866399192)],[23,31,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2302526537521,0,11745476664503,[(19, 4503301178392),(11, 4247866399192)],[27,31,59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,232843976898,0,1397063861388,[(27, 10348412803115),(23, 5629126472990),(15, 5309832998990)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3480544497359,0,14981342671715,[(0, 232843976898)],[32,33,34,35,37,39,41,43,45,47,50,51,55,59,63]⟩] (HAppend.hAppend [⟨16,4074492497681,0,16169238672359,[(32, -1187896000644),(1, 465687953796)],[33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨17,3663526454697,0,17913472368809,[(32, -365963914676),(2, 465687953796)],[34,35,39,43,47,50,51,55,59,63]⟩])) (HAppend.hAppend [⟨18,4257474455019,0,20279656314270,[(34, -1781844000966),(33, -548945872014),(3, 698531930694)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2004809937058,0,9960190990490,[(33, 6209047681869),(5, 698531930694)],[37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,2187791894396,0,12000926071778,[(37, -731927829352),(35, 8278730242492),(7, 931375907592)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,2948667203083,0,13735620054590,[(33, 3377475883794),(9, 698531930694)],[41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3131649160421,0,16720212401903,[(41, -731927829352),(35, 4503301178392),(11, 931375907592)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,878984642460,0,5456889812098,[(41, 8278730242492),(37, 4503301178392),(13, 931375907592)],[45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨24,1061966599798,0,6371799598788,[(45, -914909786690),(43, 10348412803115),(39, 5629126472990),(15, 1164219884490)],[47,63]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨25,2601559854899,0,14727572569415,[(34, 3185899799394),(18, 698531930694)],[50,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨26,3195507855221,0,17103364570703,[(50, -2375792001288),(35, 4247866399192),(19, 931375907592)],[51,55,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1125825294598,0,6754951767588,[(51, 10348412803115),(39, 5309832998990),(23, 1164219884490)],[55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2069682560623,0,12418095363738,[(51, 5629126472990),(43, 5309832998990),(27, 1164219884490)],[59,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(59, 12418095363738),(55, 6754951767588),(47, 6371799598788),(31, 1397063861388)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,32,33,34,35,37,39,41,43,45,47,50,51,55,59]⟩
def initial : Sparse.Cells := [(29, 120, 260424053646325),(28, 30, -246562139312880),(27, 30, -133299267389880),(26, 12, -165389026698208),(25, 3, -39182863879742),(24, 40, -194910362191130),(23, 8, -50311524645167),(22, 12, -158725018476368),(21, 3, -40315858493278),(20, 12, -120970727835368),(19, 3, -32765000365078),(18, 6, -103216497189468),(17, 2, -32079569081428),(16, 2, -33312467210380),(15, 1, -15881733593156),(14, 20, -22808852578845),(13, 6, -60700927109004),(12, 6, -41823781788504),(11, 3, -44143615743062),(10, 1, -14173626327796),(9, 8, -58628043329887),(8, 2, -17439511864647),(7, 3, -42810814098694),(6, 1, -14456874981180),(5, 3, -35259955970494),(4, 1, -12569160449130),(3, 2, -34559945013088),(2, 1, -16297559527392),(1, 1, -16708525570376),(0, 1, -16114577570054)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00178

namespace NOTTKernel.R00178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00178
