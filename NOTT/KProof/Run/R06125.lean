import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,15,143],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[31176416831200000,0,6,7],[8193029989130000,8,2,3],[41846180634550000,7,6,7],[1940689450434000000000,5,7,8],[249848352933000,12,5,7],[2493776965954000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-21889010688113,30,0,0,0,2584686056862,-14962661795724,0,1,1,0,2574585046761,-14962661795724,1,0,10101010101,2,1,1,2574585046761,0,1,0,10101010101,3,2,1,2564484036660,0,2,2,20202020202,1,20202020202,5,2,1,1745181037747,-14962661795724,1,1,1658808018028,7,3,1,1735080027646] ++ ([0,2,5,30303030303,3,2488212027042,9,2,1,3383787035573,-14962661795724,1,1,-1618403977624,11,3,1,3373686025472,0,2,9,30303030303,3,-2427605966436,13,3,1,2554383026559,-14962661795724,2,9,2488212027042,5,-2427605966436,15,4,1,5525058286564,0,3,13,-11882701040020,11,-8605489044368,7,-15159913035672,23,4] ++ [1,1724979017545,0,1,7,40404040404,31,5,1,5514957276463,0,2,23,-18949891294590,15,50505050505,39,4,1,1475130664612,0,1,7,1039797452136,47,5,1,5265108923530,0,2,39,-18949891294590,15,1299746815170,55,5,1,1465029654511,0,2,39,50505050505,23,1299746815170,63,6,1,5255007913429])) ++ (([0,3,55,-22739869553508,47,60606060606,31,1559696178204,95,6,1,280151383236,0,1,31,31408835359362,127,7,1,20202020202,0,2,95,1819645541238,63,36643641252589,143,5,1,6068044791983,0,1,15,-2403168358783,159,6,1,6057943781882,0,2,143,60606060606,31,-2946154864202,175,6,1,5808095428949] ++ [0,2,143,1559696178204,47,-2946154864202,191,7,1,5797994418848,0,3,175,70707070707,159,1819645541238,63,-3489141369621,223,7,1,823137888655,0,2,159,36643641252589,95,-3800905537933,255,8,1,563188525621,0,3,223,2079594904272,191,41878447145816,127,-4343892043352,399,6,1,5504856266362,0,1,143,3379131153726]) ++ ([415,7,1,5494755256261,0,2,399,70707070707,159,3942319679347,431,7,1,5244906903328,0,2,399,1819645541238,175,3942319679347,447,8,1,5234805893227,0,3,431,80808080808,415,2079594904272,191,4505508204968,479,8,1,259949363034,0,2,415,41878447145816,223,4505508204968,511,9,1,0,0,3] ++ [479,2339544267306,447,47113253039043,255,5068696730589])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],30,511,-21889010688113,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2584686056862,-14962661795724,16743010392083,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2574585046761,-14962661795724,16732909381982,[(0, 10101010101)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2574585046761,0,17552212380895,[(0, 10101010101)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2564484036660,0,17532010360693,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1745181037747,-14962661795724,15074101363954,[(1, 1658808018028)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1735080027646,0,15043798333651,[(5, 30303030303),(3, 2488212027042)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3383787035573,-14962661795724,24609301625364,[(1, -1618403977624)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3373686025472,0,25398301593974,[(9, 30303030303),(3, -2427605966436)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2554383026559,-14962661795724,22121089598322,[(9, 2488212027042),(5, -2427605966436)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5525058286564,0,34003790638342,[(13, -11882701040020),(11, -8605489044368),(7, -15159913035672)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1724979017545,0,15003394293247,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5514957276463,0,33953285587837,[(23, -18949891294590),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1475130664612,0,14679081436823,[(7, 1039797452136)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5265108923530,0,37429052000432,[(39, -18949891294590),(15, 1299746815170)],[47,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1465029654511,0,14628576386318,[(39, 50505050505),(23, 1299746815170)],[55,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5255007913429,0,37368445939826,[(55, -22739869553508),(47, 60606060606),(31, 1559696178204)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,280151383236,0,2544450228475,[(31, 31408835359362)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,20202020202,0,724804687237,[(95, 1819645541238),(63, 36643641252589)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6068044791983,0,43549299785469,[(15, -2403168358783)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6057943781882,0,43488693724863,[(143, 60606060606),(31, -2946154864202)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,5808095428949,0,47017850947112,[(143, 1559696178204),(47, -2946154864202)],[175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5797994418848,0,46947143876405,[(175, 70707070707),(159, 1819645541238),(63, -3489141369621)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,823137888655,0,6845052472274,[(159, 36643641252589),(95, -3800905537933)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,563188525621,0,5068696730589,[(223, 2079594904272),(191, 41878447145816),(127, -4343892043352)],[255,511]⟩] (List.replicate 143 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5504856266362,0,44288698483829,[(143, 3379131153726)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5494755256261,0,44217991413122,[(399, 70707070707),(159, 3942319679347)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5244906903328,0,47194061119851,[(399, 1819645541238),(175, 3942319679347)],[431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5234805893227,0,47113253039043,[(431, 80808080808),(415, 2079594904272),(191, 4505508204968)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,259949363034,0,2339544267306,[(415, 41878447145816),(223, 4505508204968)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 2339544267306),(447, 47113253039043),(255, 5068696730589)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(29, 312, 3082162646295413),(28, 57, 282882054179998),(27, 120, -3824153009777916),(26, 27, -853216173271680),(25, 27, -892192516329228),(24, 8, -261881142980672),(23, 135, 152215155342214),(22, 30, -90808748576846),(21, 66, -2434438742302056),(20, 19, -680796268528505),(19, 19, -705781103821805),(18, 8, -288914192210480),(17, 39, 20509077159828),(16, 11, -39446867636969),(15, 28, -986082111229313),(14, 6, -110570219707789),(13, 11, -371951942237435),(12, 3, -55811397534809),(11, 11, -384944056589951),(10, 3, -58809577770005),(9, 8, -269688845340216),(8, 2, -73582132846462),(7, 3, -72039637873825),(6, 1, -38459975451360),(5, 3, -58930789891217),(4, 1, -35182763455708),(3, 2, -43717415315620),(2, 1, -21878909678012),(1, 1, -36841571473736),(0, 1, -36851672483837)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,26,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06125

namespace NOTTKernel.R06125
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,15,143],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06125
