import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059122861388,[],[[165840566770100000,4,6,7],[2469485335714000000000,5,7,8],[3402623660870000,28,5,7,5],[24694853357140000000,32,8,100,997,9970,5],[65692068210000000,1,0],[65692068210000000,1,1],[65692068210000000,1,2],[65692068210000000,1,3],[65692068210000000,1,4],[65692068210000000,1,5],[65692068210000000,1,6],[65692068210000000,1,7],[65692068210000000,1,8]]⟩
def wire : List Int := (([9,7,-19708615993770,27,0,0,0,2528608197101,0,0,1,1,0,2522038990280,0,1,0,6569206821,2,1,0,2522038990280,0,1,0,6569206821,3,2,1,2515469783459,0,2,2,13138413642,1,13138413642,5,2,1,2515469783459,0,1,1,13138413642,7,3,1,2508900576638] ++ ([0,2,5,19707620463,3,19707620463,11,3,1,2508900576638,0,1,3,19707620463,15,4,1,5092548638140,0,2,11,-10334592246008,7,-10334592246008,21,3,1,2629632509247,0,1,5,-342488177364,23,4,1,2623063302426,0,2,21,26276827284,7,-456650903152,31,5,1,5206711363928,0,2] ++ [23,-12918240307510,15,-570813628940,47,5,1,1683355770449,0,1,15,17045964338455,63,6,1,1797518496237,0,2,47,-684976354728,31,20455157206146,85,4,1,843925702117,0,1,21,7142827228520,87,5,1,837356495296,0,2,85,32846034105,23,8928534035650,95,6,1,3421004556798,0,2,87,-15501888369012])) ++ ([31,10714240842780,127,7,1,11811689107,0,2,95,23864350073837,63,12499947649910,143,5,1,5087306155854,0,1,15,26212411430,159,6,1,5201468881642,0,2,143,-684976354728,31,31454893716,175,6,1,1678113288163,0,2,143,20455157206146,47,31454893716,191,7,1,1792276013951,0,3,175,-799139080516] ++ ([159,23864350073837,63,36697376002,223,7,1,3415762074512,0,2,159,12499947649910,95,36697376002,255,8,1,6569206821,0,3,223,27273542941528,191,14285654457040,127,41939858288,415,7,1,5194899674821,0,1,159,45984447747,447,8,1,1785706807130,0,2,415,27273542941528,191,52553654568,479,8,1,3409192867691] ++ [0,2,415,14285654457040,223,52553654568,511,9,1,0,0,3,479,30682735809219,447,16071361264170,255,59122861389])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,415,447,479,511],27,511,-19708615993770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2528608197101,0,15316417130226,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2522038990280,0,15309847923405,[(0, 6569206821)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2522038990280,0,16968253591105,[(0, 6569206821)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2515469783459,0,16955115177463,[(2, 13138413642),(1, 13138413642)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2515469783459,0,15296709509763,[(1, 13138413642)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2508900576638,0,16935407557000,[(5, 19707620463),(3, 19707620463)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2508900576638,0,18627406107306,[(3, 19707620463)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5092548638140,0,28961998353314,[(11, -10334592246008),(7, -10334592246008)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2629632509247,0,15639197687127,[(5, -342488177364)],[21,23,31,63,85,87,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2623063302426,0,17392058460152,[(21, 26276827284),(7, -456650903152)],[23,31,63,87,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5206711363928,0,33056167575733,[(23, -12918240307510),(15, -570813628940)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1683355770449,0,11916034014859,[(15, 17045964338455)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1797518496237,0,12601010369587,[(47, -684976354728),(31, 20455157206146)],[63,127,191,255,447,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,843925702117,0,8496370458607,[(21, 7142827228520)],[85,87,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,837356495296,0,8463524424502,[(85, 32846034105),(23, 8928534035650)],[87,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3421004556798,0,23965412793514,[(87, -15501888369012),(31, 10714240842780)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,11811689107,0,101062719677,[(95, 23864350073837),(63, 12499947649910)],[127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5087306155854,0,34000795444059,[(15, 26212411430)],[143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5201468881642,0,38209127392266,[(143, -684976354728),(31, 31454893716)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1678113288163,0,13545638237913,[(143, 20455157206146),(47, 31454893716)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1792276013951,0,14344777318429,[(175, -799139080516),(159, 23864350073837),(63, 36697376002)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3415762074512,0,27332665802917,[(159, 12499947649910),(95, 36697376002)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6569206821,0,59122861389,[(223, 27273542941528),(191, 14285654457040),(127, 41939858288)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5194899674821,0,43344904205698,[(159, 45984447747)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1785706807130,0,16071361264170,[(415, 27273542941528),(191, 52553654568)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,3409192867691,0,30682735809219,[(415, 14285654457040),(223, 52553654568)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 30682735809219),(447, 16071361264170),(255, 59122861389)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(26, 188, 1207609688459072),(25, 42, -821823447254908),(24, 52, -446113288659813),(23, 14, -437314577459223),(22, 94, 345603185679189),(21, 28, -585979534522149),(20, 38, -392625351255566),(19, 10, -112243985739785),(18, 14, -437958359727681),(17, 5, -149887902937110),(16, 28, 16519683694536),(15, 14, -323534205157236),(14, 5, -57524261836821),(13, 1, -12888569322151),(12, 14, -169046279280686),(11, 5, -64789143301985),(10, 9, -284928669060375),(9, 4, -80382674691375),(8, 1, -20031396550671),(7, 5, -150018964994260),(6, 2, -39338401505688),(5, 3, -59007602258532),(4, 1, -19688908373307),(3, 2, -39377816746614),(2, 1, -19702046786949),(1, 1, -19702046786949),(0, 1, -19708615993770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09358

namespace NOTTKernel.R09358
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09358
