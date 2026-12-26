import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028892861520,[],[[68878841963200000,4,1,2],[31215198739420000,7,2,3],[53172920919600000,4,4,5],[87458138818000000000,5,3,5],[28528609843350000,7,5,6],[271764337407500000,6,6],[41275516460000000,1,0],[41275516460000000,1,1],[41275516460000000,1,2],[41275516460000000,1,3],[41275516460000000,1,4],[41275516460000000,1,5],[41275516460000000,1,6]]⟩
def wire : List Int := (([7,3,-20738370240278,32,0,0,0,2796680032540,0,0,1,1,1,4667827612777,0,1,0,-1871147580237,2,1,1,2053620264313,0,1,0,743059768227,3,2,1,3963477730980,0,2,2,-3819714933334,1,1408699763594,5,2,1,1404971045204,0,1,1,6525713135146,7,3,1,700621163407] ++ ([0,2,5,2113049645391,3,9788569702719,9,2,1,7610303657437,0,1,1,-5884952089320,11,3,1,6905953775640,0,2,9,2113049645391,3,-8827428133980,13,3,1,4386156976294,0,2,9,9672440043429,5,-8943557793270,15,4,1,3681807094497,0,3,13,2817399527188,11,12896586724572,7,-11924743724360,19,3] ++ [1,3388911083709,0,1,3,1723699941813,23,4,1,126054516136,0,2,19,13051426270292,7,2298266589084,27,4,1,6331387128369,0,2,19,-11769904178640,11,2298266589084,31,5,1,3107240447226,0,3,27,16120733405715,23,-14905929655450,15,2872833236355,45,4,1,1400567304242,0,1,13,11942358688208,47,5])) ++ (([1,696217422445,0,2,45,3521749408985,15,14927948360260,63,6,1,121650775174,0,2,47,3447399883626,31,17913538032312,65,2,1,4546176837603,0,1,1,243301550348,67,3,1,3841826955806,0,2,65,2113049645391,3,364952325522,69,3,1,1283320270030,0,2,65,9788569702719,5,364952325522,71,4] ++ [1,578970388233,0,3,69,2817399527188,67,13051426270292,7,486603100696,73,3,1,7488652882263,0,2,65,-8827428133980,9,364952325522,75,4,1,6784303000466,0,3,73,2817399527188,67,-11769904178640,11,486603100696,77,4,1,4264506201120,0,3,73,12896586724572,69,-11924743724360,13,486603100696,79,5,1,3560156319323]) ++ ([0,4,77,3521749408985,75,16120733405715,71,-14905929655450,15,608253875870,83,4,1,3267260308535,0,2,67,2298266589084,19,486603100696,87,5,1,4403740962,0,3,83,16314282837865,71,2872833236355,23,608253875870,91,5,1,6209736353195,0,3,83,-14712380223300,75,2872833236355,27,608253875870,95,6,1,2985589672052] ++ [0,4,91,19344880086858,87,-17887115586540,79,3447399883626,31,729904651044,109,5,1,1278916529068,0,2,77,14927948360260,45,608253875870,111,6,1,574566647271,0,3,109,4226099290782,79,17913538032312,47,729904651044,127,7,1,0,0,3,111,4021966530897,95,20899127704364,63,851555426218])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127],32,127,-20738370240278,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2796680032540,0,12630447120390,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩] (HAppend.hAppend [⟨1,4667827612777,0,14557295363315,[(0, -1871147580237)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩] [⟨2,2053620264313,0,11887387352163,[(0, 743059768227)],[2,3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3963477730980,0,15707102285497,[(2, -3819714933334),(1, 1408699763594)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1404971045204,0,8031582228169,[(1, 6525713135146)],[5,7,13,15,23,31,45,47,63,69,71,77,79,87,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,700621163407,0,5918532582778,[(5, 2113049645391),(3, 9788569702719)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,7610303657437,0,29435503450466,[(1, -5884952089320)],[9,11,13,15,27,31,45,47,63,73,75,77,79,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6905953775640,0,32123490394676,[(9, 2113049645391),(3, -8827428133980)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4386156976294,0,19763063407037,[(9, 9672440043429),(5, -8943557793270)],[13,15,31,45,47,63,77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3681807094497,0,19226903670104,[(13, 2817399527188),(11, 12896586724572),(7, -11924743724360)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3388911083709,0,16671692263986,[(3, 1723699941813)],[19,23,27,31,63,83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,126054516136,0,3620265993694,[(19, 13051426270292),(7, 2298266589084)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6331387128369,0,34885826864245,[(19, -11769904178640),(11, 2298266589084)],[27,31,63,91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3107240447226,0,18765093458530,[(27, 16120733405715),(23, -14905929655450),(15, 2872833236355)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,1400567304242,0,7820704718829,[(13, 11942358688208)],[45,47,63,109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,696217422445,0,4298955309844,[(45, 3521749408985),(15, 14927948360260)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,121650775174,0,851555426218,[(47, 3447399883626),(31, 17913538032312)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4546176837603,0,18490814584086,[(1, 243301550348)],[65,67,69,71,73,75,77,79,83,87,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3841826955806,0,18936271624471,[(65, 2113049645391),(3, 364952325522)],[67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1283320270030,0,8702244881367,[(65, 9788569702719),(5, 364952325522)],[69,71,77,79,87,95,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,578970388233,0,5884845354179,[(69, 2817399527188),(67, 13051426270292),(7, 486603100696)],[71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,7488652882263,0,36072600906511,[(65, -8827428133980),(9, 364952325522)],[73,75,77,79,91,95,109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6784303000466,0,38056237968924,[(73, 2817399527188),(67, -11769904178640),(11, 486603100696)],[75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨23,4264506201120,0,23176014181939,[(73, 12896586724572),(69, -11924743724360),(13, 486603100696)],[77,79,95,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,3560156319323,0,21935504563209,[(77, 3521749408985),(75, 16120733405715),(71, -14905929655450),(15, 608253875870)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,3267260308535,0,19326294955689,[(67, 2298266589084),(19, 486603100696)],[83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4403740962,0,3012012117824,[(83, 16314282837865),(71, 2872833236355),(23, 608253875870)],[87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6209736353195,0,40244007791222,[(83, -14712380223300),(75, 2872833236355),(27, 608253875870)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,2985589672052,0,20899127704364,[(91, 19344880086858),(87, -17887115586540),(79, 3447399883626),(31, 729904651044)],[95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨29,1278916529068,0,8248065821679,[(77, 14927948360260),(45, 608253875870)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,574566647271,0,4021966530897,[(109, 4226099290782),(79, 17913538032312),(47, 729904651044)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(111, 4021966530897),(95, 20899127704364),(63, 851555426218)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,65,67,69,71,73,75,77,79,83,87,91,95,109,111]⟩
def initial : Sparse.Cells := [(31, 160, 392267490445525),(30, 48, -120200403827511),(29, 8, -57732638114313),(28, 84, -1429666447807876),(27, 18, -534172572654466),(26, 18, -124620620247088),(25, 5, -98239543046074),(24, 30, -583723514869086),(23, 6, -128552161058984),(22, 8, -241129491598664),(21, 2, -59323161988460),(20, 8, -85996176292839),(19, 2, -28296498927295),(18, 3, -64539105436038),(17, 1, -22366216270167),(16, 28, -30290330502824),(15, 10, -57258232650168),(14, 2, -19964674968629),(13, 18, -329949781270532),(12, 5, -147265572163418),(11, 5, -47980250367690),(10, 2, -41568443578680),(9, 8, -163760643381589),(8, 2, -43849392345045),(7, 3, -89052119994710),(6, 1, -28494469909835),(5, 3, -39409459096846),(4, 1, -16083804685369),(3, 2, -45015843462306),(2, 1, -19995310472051),(1, 1, -22609517820515),(0, 1, -20738370240278)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,54,[]⟩,⟨2,38,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,54,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,5,[3,4]⟩,⟨47,4,[2,3]⟩,⟨63,1,[]⟩,⟨65,11,[]⟩,⟨67,6,[]⟩,⟨69,8,[]⟩,⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨83,2,[]⟩,⟨87,1,[]⟩]
def batchB026 : List Choice := [⟨91,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB026))⟩
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB026 : batchB026.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB026))
end NOTTKernel.R00694

namespace NOTTKernel.R00694
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00694
