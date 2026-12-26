import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024987540641,[],[[147711017130100000,4,3,4],[181137024283900000,4,4,5],[33557597929300000,7,5,6],[18144936854190000000,1,7],[1544389550092000000000,5,6,7],[31234425800000000,1,0],[31234425800000000,1,1],[31234425800000000,1,2],[31234425800000000,1,3],[31234425800000000,1,4],[31234425800000000,1,5],[31234425800000000,1,6]]⟩
def wire : List Int := (([8,2,-14703991063075,30,0,0,0,1836357783476,0,0,1,1,0,1940767961367,0,1,0,-104410177891,2,1,1,2072635715046,0,1,0,-236277931570,3,2,1,2177045892937,0,2,2,-208820355782,1,-472555863140,5,2,1,4316108165412,0,1,1,-4750680408090,7,3,1,4684253850661] ++ ([0,2,5,-1104437055747,3,-7521623873172,9,2,1,353000727016,0,1,1,3175534468702,11,3,1,589278658586,0,2,9,-708833794710,3,4763301703053,13,3,1,2728340931061,0,2,9,-7126020612135,5,4763301703053,15,4,1,3096486616310,0,3,13,-1472582740996,11,-10028831830896,7,6351068937404,18,2] ++ [1,1495850826779,0,1,2,1153569776534,19,3,1,1600261004670,0,2,18,-313230533673,3,1730354664801,23,4,1,4107468962394,0,2,19,-10028831830896,7,2307139553068,27,4,1,12493770319,0,2,19,6351068937404,11,2307139553068,31,5,1,2519701728043,0,3,27,-12536039788620,23,7938836171755,15,2883924441335])) ++ (([39,4,1,2170799007779,0,1,7,10053819371528,47,5,1,583031773428,0,2,39,7938836171755,15,12567274214410,55,5,1,1594014119512,0,2,39,2883924441335,23,12567274214410,63,6,1,6246885161,0,3,55,9526603406106,47,3460709329602,31,15080729057292,69,3,1,4579965415578,0,1,5,-791571750498] ++ [71,4,1,4948111100827,0,2,69,-1472582740996,7,-1055429000664,77,4,1,2992198181227,0,2,69,6351068937404,13,-1055429000664,79,5,1,3360343866476,0,3,77,-1840728426245,71,7938836171755,15,-1319286250830,87,5,1,4371326212560,0,2,71,2883924441335,23,-1319286250830,95,6,1,2783558978209,0,3]) ++ ([87,9526603406106,79,3460709329602,31,-1583143500996,103,5,1,2434656257945,0,2,71,12567274214410,39,-1319286250830,111,6,1,846889023594,0,3,103,9526603406106,79,15080729057292,47,-1583143500996,119,6,1,1857871369678,0,3,103,3460709329602,87,15080729057292,55,-1583143500996,127,7,1,270104135327,0,4,119,11114370640457] ++ [111,4037494217869,95,17594183900174,63,-1847000751162,255,8,1,0,0,1,127,2160833082616])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255],30,255,-14703991063075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1836357783476,0,7527951649295,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,1940767961367,0,7632361827186,[(0, -104410177891)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩] [⟨2,2072635715046,0,9720142500465,[(0, -236277931570)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,2177045892937,0,9928962856247,[(2, -208820355782),(1, -472555863140)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4316108165412,0,19632534837523,[(1, -4750680408090)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4684253850661,0,21767197204339,[(5, -1104437055747),(3, -7521623873172)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,353000727016,0,4456827358484,[(1, 3175534468702)],[9,11,13,15,27,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,589278658586,0,5165661153194,[(9, -708833794710),(3, 4763301703053)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2728340931061,0,14869233134470,[(9, -7126020612135),(5, 4763301703053)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3096486616310,0,16341815875466,[(13, -1472582740996),(11, -10028831830896),(7, 6351068937404)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1495850826779,0,8896360003857,[(2, 1153569776534)],[18,19,23,27,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨11,1600261004670,0,9209590537530,[(18, -313230533673),(3, 1730354664801)],[19,23,27,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4107468962394,0,22407709951970,[(19, -10028831830896),(7, 2307139553068)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,12493770319,0,2858521600126,[(19, 6351068937404),(11, 2307139553068)],[27,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2519701728043,0,15394561388746,[(27, -12536039788620),(23, 7938836171755),(15, 2883924441335)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2170799007779,0,11713377832811,[(7, 10053819371528)],[39,47,55,63,103,111,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,583031773428,0,3774541661056,[(39, 7938836171755),(15, 12567274214410)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1594014119512,0,9840435737560,[(39, 2883924441335),(23, 12567274214410)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6246885161,0,313832331454,[(55, 9526603406106),(47, 3460709329602),(31, 15080729057292)],[63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4579965415578,0,25789396868936,[(5, -791571750498)],[69,71,77,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,4948111100827,0,28292204921001,[(69, -1472582740996),(7, -1055429000664)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,2992198181227,0,19438327931532,[(69, 6351068937404),(13, -1055429000664)],[77,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3360343866476,0,21279056357777,[(77, -1840728426245),(71, 7938836171755),(15, -1319286250830)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4371326212560,0,28355932780365,[(71, 2883924441335),(23, -1319286250830)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2783558978209,0,19755016982790,[(87, 9526603406106),(79, 3460709329602),(31, -1583143500996)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,2434656257945,0,15724930706591,[(71, 12567274214410),(39, -1319286250830)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,846889023594,0,6198327300485,[(103, 9526603406106),(79, 15080729057292),(47, -1583143500996)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1857871369678,0,13275203723073,[(103, 3460709329602),(87, 15080729057292),(55, -1583143500996)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,270104135327,0,2160833082616,[(119, 11114370640457),(111, 4037494217869),(95, 17594183900174),(63, -1847000751162)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(127, 2160833082616)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(29, 144, 345110741604797),(28, 144, 33950777708093),(27, 26, -220175093563249),(26, 33, -135871256571912),(25, 7, -80790452734168),(24, 45, -704529208694019),(23, 10, -217877512403741),(22, 15, -272027654454408),(21, 3, -49665109793880),(20, 4, -91126336048222),(19, 1, -20350653399554),(18, 40, -45542854765636),(17, 9, -82291092796510),(16, 11, -58535730574502),(15, 3, -35975354791096),(14, 20, -330137845821040),(13, 6, -48339785020700),(12, 6, -130371156615879),(11, 3, -41069266876715),(10, 1, -13786699218111),(9, 8, -146915078013951),(8, 2, -33554667330402),(7, 3, -33245143615401),(6, 1, -11632866772264),(5, 3, -66136812905680),(4, 1, -19559081649056),(3, 2, -30430046454533),(2, 1, -14940268994645),(1, 1, -14808401240966),(0, 1, -14703991063075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,20,[]⟩,⟨11,10,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩]
def batchB011 : List Choice := [⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R01998

namespace NOTTKernel.R01998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01998
