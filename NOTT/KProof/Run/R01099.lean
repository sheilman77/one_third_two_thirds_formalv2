import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,2],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010359170504,[],[[208600381943300000,4,3,4],[101464666063600000,4,5,6],[32562362906890000,7,6,7],[182155661462100000000,25,7,20,173],[12948963130000000,1,0],[12948963130000000,1,1],[12948963130000000,1,2],[12948963130000000,1,3],[12948963130000000,1,4],[12948963130000000,1,5],[12948963130000000,1,6],[12948963130000000,1,7]]⟩
def wire : List Int := ((([8,4,-28604702070815,35,0,0,0,3653472399742,0,0,1,1,1,3804038581484,0,1,0,-150566181742,2,1,1,4461515033480,0,1,0,-808042633738,3,2,1,4612081215222,0,2,2,-301132363484,1,-1616085267476,5,2,1,3802743685171,0,1,1,2589792626,7,3,1,4836513673859] ++ [0,2,5,-3101309966064,3,-673297375911,9,2,1,1564878787684,0,1,1,4478319587600,11,3,1,2372921421422,0,2,9,-2424127901214,3,6717479381400,13,3,1,1563583891371,0,2,9,3884688939,5,6717479381400,15,4,1,2597353880059,0,3,13,-4135079954752,11,-897729834548,7,8956639175200,23,4]) ++ ([1,6843227795820,0,1,7,-8026856487844,31,5,1,4604068002020,0,2,23,11195798969000,15,-10033570609805,39,4,1,3746705840016,0,1,7,4359231335372,47,5,1,1507546046216,0,2,39,11195798969000,15,5449039169215,55,5,1,5753419961977,0,2,39,-10033570609805,23,5449039169215,63,6,1,3514260168177] ++ [0,3,55,13434958762800,47,-12040284731766,31,6538847003058,87,5,1,3717139462509,0,1,23,15630441666555,95,6,1,1477979668709,0,2,87,13434958762800,31,18756529999866,119,6,1,2627331628666,0,2,87,6538847003058,55,18756529999866,127,7,1,388171834866,0,3,119,15674118556600,95,7628654836901,63,21882618333177])) ++ (([130,2,1,4073343198614,0,1,2,776343669732,131,3,1,4223909380356,0,2,130,-451698545226,3,1164515504598,135,4,1,4448341838993,0,2,131,-897729834548,7,1552687339464,139,4,1,1984749586556,0,2,131,8956639175200,11,1552687339464,143,5,1,2209182045193,0,3,139,-1122162293185,135,11195798969000] ++ [15,1940859174330,151,5,1,6455055960954,0,2,135,-10033570609805,23,1940859174330,159,6,1,4215896167154,0,3,151,13434958762800,143,-12040284731766,31,2329031009196,167,5,1,3358534005150,0,2,135,5449039169215,39,1940859174330,175,6,1,1119374211350,0,3,167,13434958762800,143,6538847003058,47,2329031009196,183,6]) ++ ([1,5365248127111,0,3,167,-12040284731766,151,6538847003058,55,2329031009196,191,7,1,3126088333311,0,4,183,15674118556600,175,-14046998853727,159,7628654836901,63,2717202844062,215,6,1,3328967627643,0,2,151,18756529999866,87,2329031009196,223,7,1,1089807833843,0,3,215,15674118556600,159,21882618333177,95,2717202844062,247,7] ++ [1,2239159793800,0,3,215,7628654836901,183,21882618333177,119,2717202844062,255,8,1,0,0,4,247,17913278350400,223,8718462670744,191,25008706666488,127,3105374678928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,130,131,135,139,143,151,159,167,175,183,191,215,223,247,255],35,255,-28604702070815,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3653472399742,0,18593305589599,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,130,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨1,3804038581484,0,18743871771341,[(0, -150566181742)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,4461515033480,0,23915364632922,[(0, -808042633738)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,130,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] [⟨3,4612081215222,0,24216496996406,[(2, -301132363484),(1, -1616085267476)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3802743685171,0,20979146876202,[(1, 2589792626)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4836513673859,0,27353386624754,[(5, -3101309966064),(3, -673297375911)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1564878787684,0,14265552183741,[(1, 4478319587600)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2372921421422,0,17499017615006,[(9, -2424127901214),(3, 6717479381400)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1563583891371,0,14261667494802,[(9, 3884688939),(5, 6717479381400)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2597353880059,0,18396747449554,[(13, -4135079954752),(11, -897729834548),(7, 8956639175200)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6843227795820,0,39799429945184,[(7, -8026856487844)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4604068002020,0,29490559515695,[(23, 11195798969000),(15, -10033570609805)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3746705840016,0,24143507249339,[(7, 4359231335372)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1507546046216,0,12947708280339,[(39, 11195798969000),(15, 5449039169215)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5753419961977,0,37536023235394,[(39, -10033570609805),(23, 5449039169215)],[55,63,119,127,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3514260168177,0,24987993012105,[(55, 13434958762800),(47, -12040284731766),(31, 6538847003058)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,3717139462509,0,24168988278629,[(23, 15630441666555)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1477979668709,0,10734029515829,[(87, 13434958762800),(31, 18756529999866)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,2627331628666,0,18779493235528,[(87, 6538847003058),(55, 18756529999866)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,388171834866,0,3105374678928,[(119, 15674118556600),(95, 7628654836901),(63, 21882618333177)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,4073343198614,0,24883333152608,[(2, 776343669732)],[130,131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨21,4223909380356,0,25335031697834,[(130, -451698545226),(3, 1164515504598)],[131,135,139,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,4448341838993,0,28696353784819,[(131, -897729834548),(7, 1552687339464)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,1984749586556,0,16378392522634,[(131, 8956639175200),(11, 1552687339464)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2209182045193,0,17500554815819,[(139, -1122162293185),(135, 11195798969000),(15, 1940859174330)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,6455055960954,0,43149111227210,[(135, -10033570609805),(23, 1940859174330)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,4215896167154,0,30601081003921,[(151, 13434958762800),(143, -12040284731766),(31, 2329031009196)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,3358534005150,0,24396666575561,[(135, 5449039169215),(39, 1940859174330)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,1119374211350,0,10961707812761,[(167, 13434958762800),(143, 6538847003058),(47, 2329031009196)],[175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨29,5365248127111,0,39795896683577,[(167, -12040284731766),(151, 6538847003058),(55, 2329031009196)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3126088333311,0,25008706666488,[(183, 15674118556600),(175, -14046998853727),(159, 7628654836901),(63, 2717202844062)],[191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨31,3328967627643,0,24392581227344,[(151, 18756529999866),(87, 2329031009196)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1089807833843,0,8718462670744,[(215, 15674118556600),(159, 21882618333177),(95, 2717202844062)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨33,2239159793800,0,17913278350400,[(215, 7628654836901),(183, 21882618333177),(119, 2717202844062)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,0,0,0,[(247, 17913278350400),(223, 8718462670744),(191, 25008706666488),(127, 3105374678928)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,130,131,135,139,143,151,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(34, 294, 306517831333298),(33, 45, -569689444096443),(32, 66, -561261104209547),(31, 12, -244589664978691),(30, 132, -3177182589630366),(29, 24, -816633868221026),(28, 40, -570515976268836),(27, 9, -219856547631551),(26, 40, -1233171674810892),(25, 9, -349910469775319),(24, 20, -427903072066325),(23, 6, -128667668006370),(22, 6, -178165240410060),(21, 3, -86844299158921),(20, 1, -28636401034821),(19, 51, -226388481369194),(18, 9, -149647434532344),(17, 14, -184934760243112),(16, 3, -70475058229754),(15, 28, -752387834648708),(14, 6, -211328097310960),(13, 11, -200067266598476),(12, 3, -80208119759771),(11, 11, -361086408300284),(10, 3, -117366383229419),(9, 8, -197038857099425),(8, 2, -46308263054549),(7, 3, -73351348391441),(6, 1, -24276948664957),(5, 3, -93285813765887),(4, 1, -28752678459931),(3, 2, -60085230588070),(2, 1, -29412744704553),(1, 1, -28755268252557),(0, 1, -28604702070815)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,12,[]⟩,⟨3,12,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩]
def batchB005 : List Choice := [⟨9,37,[32,33]⟩,⟨11,11,[7]⟩,⟨13,10,[7]⟩,⟨15,9,[6]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,5,[3]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨87,2,[]⟩]
def batchB016 : List Choice := [⟨95,4,[2,3]⟩,⟨119,2,[]⟩,⟨127,3,[1,2]⟩,⟨130,7,[]⟩,⟨131,6,[]⟩,⟨135,4,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB016))⟩
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB016))
end NOTTKernel.R01099

namespace NOTTKernel.R01099
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,2],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01099
