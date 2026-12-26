import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002098328975,[],[[95390801441800000,0,0,1],[257539932395400000,0,1,2],[147171138676300000,0,2,3],[212798411291300000,0,3,4],[222375626397800000,0,4,5],[10312626417500000,4,2,3],[987122531930000,7,3,4],[3245797668150000000,1,5],[1211723352860000,7,4,5],[3497214960000000,1,0],[3497214960000000,1,1],[3497214960000000,1,2],[3497214960000000,1,3],[3497214960000000,1,4]]⟩
def wire : List Int := ((([6,3,-5404186379930,36,0,0,0,333835966324,0,0,1,1,1,395646151328,0,1,0,-61810185004,2,1,1,333486244828,0,1,0,954257735914,3,2,1,395296429832,0,2,2,-123620370008,1,699442992,4,1,1,222852388622,0,1,0,2686382901656,5,2,1,284662573626] ++ [0,2,4,-123620370008,1,2797366479358,6,2,1,222502667126,0,2,4,954607457410,2,221967155404,7,3,1,284312852130,0,3,6,-185430555012,5,1049164488,3,332950733106,9,2,1,367667918251,0,1,1,1527667852917,11,3,1,367318196755,0,2,9,1049164488,3,1555646085994,13,3]) ++ ([1,256684340549,0,2,9,2908350057060,5,83934699231,15,4,1,256334619053,0,3,13,1398885984,11,443934310808,7,111912932308,17,2,1,342718963804,0,1,1,2233838487961,19,3,1,342369242308,0,2,17,1049164488,3,2286765675485,21,3,1,231735386102,0,2,17,2908350057060,5,2286765675485] ++ [23,4,1,231385664606,0,3,21,1398885984,19,443934310808,7,2339692863009,25,3,1,314740730727,0,2,17,1555646085994,9,158781562572,27,4,1,314391009231,0,3,25,1398885984,19,1583624319071,11,211708750096,29,4,1,203757153025,0,3,25,3019333634762,21,111912932308,13,211708750096,31,5])) ++ (([1,203407431529,0,4,29,1748607480,27,554917888510,23,139891165385,15,264635937620,33,2,1,192238719799,0,1,1,2630571127036,35,3,1,191888998303,0,2,33,1049164488,3,2833978558565,37,3,1,81255142097,0,2,33,2908350057060,5,2833978558565,39,4,1,80905420601,0,3,37,1398885984] ++ [35,443934310808,7,3037385990094,41,3,1,164260486722,0,2,33,1555646085994,9,2833978558565,43,4,1,163910765226,0,3,41,1398885984,35,1583624319071,11,3037385990094,45,4,1,53276909020,0,3,41,3019333634762,37,111912932308,13,3037385990094,47,5,1,52927187524,0,4,45,1748607480,43,554917888510]) ++ ([39,139891165385,15,3240793421623,49,3,1,139311532275,0,2,33,2286765675485,17,610222294587,51,4,1,138961810779,0,3,49,1398885984,35,2339692863009,19,813629726116,53,4,1,28327954573,0,3,49,3019333634762,37,2339692863009,21,813629726116,55,5,1,27978233077,0,4,53,1748607480,51,554917888510] ++ ([39,2392620050533,23,1017037157645,57,4,1,111333299198,0,3,49,1583624319071,41,211708750096,25,813629726116,59,5,1,110983577702,0,4,57,1748607480,51,1611602552148,43,264635937620,27,1017037157645,61,5,1,349721496,0,4,57,3130317212464,53,139891165385,45,264635937620,29,1017037157645,63,6,1,0] ++ [0,5,61,2098328976,59,665901466212,55,167869398462,47,317563125144,31,1220444589174]))))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63],36,63,-5404186379930,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,333835966324,0,1868833450196,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩] [⟨1,395646151328,0,1930643635200,[(0, -61810185004)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend [⟨2,333486244828,0,1633530059494,[(0, 954257735914)],[2,3,6,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] [⟨3,395296429832,0,1929944192208,[(2, -123620370008),(1, 699442992)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨4,222852388622,0,1191158565940,[(0, 2686382901656)],[4,5,6,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩] [⟨5,284662573626,0,1314778935948,[(4, -123620370008),(1, 2797366479358)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]) (HAppend.hAppend [⟨6,222502667126,0,1411562904090,[(4, 954607457410),(2, 221967155404)],[6,7,15,23,31,39,47,55,63]⟩] [⟨7,284312852130,0,1596993459102,[(6, -185430555012),(5, 1049164488),(3, 332950733106)],[7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,367667918251,0,1640061362380,[(1, 1527667852917)],[9,11,13,15,25,27,29,31,41,43,45,47,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,367318196755,0,1894647373953,[(9, 1049164488),(3, 1555646085994)],[11,15,27,31,43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,256684340549,0,1230844236717,[(9, 2908350057060),(5, 83934699231)],[13,15,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,256334619053,0,1485080526794,[(13, 1398885984),(11, 443934310808),(7, 111912932308)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,342718963804,0,1334408467543,[(1, 2233838487961)],[17,19,21,23,25,27,29,31,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,342369242308,0,1536417013088,[(17, 1049164488),(3, 2286765675485)],[19,23,27,31,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,231735386102,0,955619220477,[(17, 2908350057060),(5, 2286765675485)],[21,23,29,31,53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,231385664606,0,1184906556107,[(21, 1398885984),(19, 443934310808),(7, 2339692863009)],[23,31,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,314740730727,0,1481279799808,[(17, 1555646085994),(9, 158781562572)],[25,27,29,31,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,314391009231,0,1682938623857,[(25, 1398885984),(19, 1583624319071),(11, 211708750096)],[27,31,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,203757153025,0,1019135486621,[(25, 3019333634762),(21, 111912932308),(13, 211708750096)],[29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,203407431529,0,1220444589174,[(29, 1748607480),(27, 554917888510),(23, 139891165385),(15, 264635937620)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,192238719799,0,902437765825,[(1, 2630571127036)],[33,35,37,39,41,43,45,47,49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,191888998303,0,901388601337,[(33, 1049164488),(3, 2833978558565)],[35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,81255142097,0,378647198904,[(33, 2908350057060),(5, 2833978558565)],[37,39,45,47,53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,80905420601,0,457454290529,[(37, 1398885984),(35, 443934310808),(7, 3037385990094)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,164260486722,0,873879899638,[(33, 1555646085994),(9, 2833978558565)],[41,43,45,47,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,163910765226,0,872481013654,[(41, 1398885984),(35, 1583624319071),(11, 3037385990094)],[43,47,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,53276909020,0,266734266596,[(41, 3019333634762),(37, 111912932308),(13, 3037385990094)],[45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,52927187524,0,317563125144,[(45, 1748607480),(43, 554917888510),(39, 139891165385),(15, 3240793421623)],[47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,139311532275,0,724186172956,[(33, 2286765675485),(17, 610222294587)],[49,51,53,55,57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,138961810779,0,722787286972,[(49, 1398885984),(35, 2339692863009),(19, 813629726116)],[51,55,59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,28327954573,0,141989494361,[(49, 3019333634762),(37, 2339692863009),(21, 813629726116)],[53,55,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨31,27978233077,0,167869398462,[(53, 1748607480),(51, 554917888510),(39, 2392620050533),(23, 1017037157645)],[55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨32,111333299198,0,667650073692,[(49, 1583624319071),(41, 211708750096),(25, 813629726116)],[57,59,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨33,110983577702,0,665901466212,[(57, 1748607480),(51, 1611602552148),(43, 264635937620),(27, 1017037157645)],[59,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨34,349721496,0,2098328976,[(57, 3130317212464),(53, 139891165385),(45, 264635937620),(29, 1017037157645)],[61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨35,0,0,0,[(61, 2098328976),(59, 665901466212),(55, 167869398462),(47, 317563125144),(31, 1220444589174)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,33,35,37,39,41,43,45,47,49,51,53,55,57,59,61]⟩
def initial : Sparse.Cells := [(35, 180, 60497261138646),(34, 30, 36542173978317),(33, 30, -18462599750601),(32, 6, -5792858600013),(31, 40, 22575678883610),(30, 8, 11298536691733),(29, 8, -9609518995183),(28, 2, -3170595544799),(27, 40, 264767281045),(26, 8, 6961099143455),(25, 8, -6588399609646),(24, 2, -2384129505356),(23, 12, -8657040853008),(22, 3, 230827802434),(21, 3, -7205265292246),(20, 1, -2835425437898),(19, 40, -68697837620565),(18, 8, -6079020616842),(17, 8, -19628519369943),(16, 2, -5456059140424),(15, 12, -15825516425988),(14, 3, -1260330602801),(13, 3, -8696423697481),(12, 1, -3232158076973),(11, 12, -36472438411772),(10, 3, -6372163190353),(9, 3, -10864833511507),(8, 1, -3938328712017),(7, 6, -21242918894136),(6, 2, -5991157509476),(5, 2, -5510053933858),(4, 1, -2717803478274),(3, 2, -10038846135966),(2, 1, -4449928644016),(1, 1, -5465996564934),(0, 1, -5404186379930)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[42,46,52,74]⟩]
def batchB001 : List Choice := [⟨2,80,[30,42,45,53,56,60,61,63,65,66,73,74]⟩]
def batchB002 : List Choice := [⟨3,43,[17,21,22,24,26,27,34,35]⟩,⟨4,27,[]⟩,⟨5,16,[]⟩]
def batchB005 : List Choice := [⟨6,15,[8,10,13,14]⟩,⟨7,12,[4,6,9,10]⟩,⟨9,49,[10,13,16,22,32,34,35,39,43,48]⟩]
def batchB008 : List Choice := [⟨11,22,[1,4,6,8,9,14,15,18,20,21]⟩,⟨13,5,[4]⟩,⟨15,6,[4,5]⟩,⟨17,27,[1,10,11,13,15,16,23,24,25]⟩,⟨19,10,[1,3,8,9]⟩,⟨21,0,[]⟩,⟨23,2,[]⟩,⟨25,10,[]⟩,⟨27,5,[1,4]⟩]
def batchB017 : List Choice := [⟨29,2,[]⟩,⟨31,2,[1]⟩,⟨33,15,[6]⟩,⟨35,9,[1,5,7]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨41,2,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨49,3,[2]⟩,⟨51,2,[1]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨57,1,[]⟩,⟨59,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB008 batchB017)))⟩
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB008 passB017)))
end NOTTKernel.R00010

namespace NOTTKernel.R00010
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00010
