import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,207],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036015935968,[],[[18438850947550000,7,4,5],[191496205669700000,4,5,6],[31205764242740000,7,6,7],[19189638273600000000,1,8],[1205614367578000000000,5,7,8],[40017706630000000,1,0],[40017706630000000,1,1],[40017706630000000,1,2],[40017706630000000,1,3],[40017706630000000,1,4],[40017706630000000,1,5],[40017706630000000,1,6],[40017706630000000,1,7]]⟩
def wire : List Int := ((([9,7,-17669429171254,36,0,0,0,1950977992661,0,0,1,1,0,1946976221998,0,1,0,4001770663,2,1,0,1946976221998,0,1,0,4001770663,3,2,1,1942974451335,0,2,2,8003541326,1,8003541326,5,2,1,2540681329364,0,1,1,-1187410214732,7,3,1,2536679558701] ++ [0,2,5,12005311989,3,-1781115322098,11,3,1,4059615556232,0,1,3,-6349923314691,15,4,1,4653320663598,0,2,11,-2374820429464,7,-8466564419588,21,3,1,234496823645,0,1,5,6918553517157,23,4,1,230495052982,0,2,21,16007082652,7,9224738022876,31,5,1,2347136157879,0,2]) ++ ([23,-10583205524485,15,11530922528595,37,3,1,2326193359032,0,1,5,643463910996,39,4,1,2322191588369,0,2,37,16007082652,7,857951881328,47,5,1,4438832693266,0,2,39,-10583205524485,15,1072439851660,53,4,1,20008853313,0,2,37,9224738022876,21,857951881328,55,5,1,16007082650,0,3] ++ [53,20008853315,39,11530922528595,23,1072439851660,63,6,1,2132648187547,0,3,55,-12699846629382,47,13837107034314,31,1286927821992,75,4,1,1934970910012,0,1,11,8498578584880,79,5,1,2528676017378,0,2,75,-2968525536830,15,10623223231100,95,6,1,222491511659,0,2,79,13837107034314,31,12747867877320,111,6])) ++ (([1,2314188047046,0,2,79,1286927821992,47,12747867877320,127,7,1,8003541327,0,3,111,16143291540033,95,1501415792324,63,14872512523540,139,4,1,4764961474687,0,1,11,-2821383673820,143,5,1,5358666582053,0,2,139,-2968525536830,15,-3526729592275,159,6,1,3052482076334,0,2,143,13837107034314,31,-4232075510730] ++ [175,6,1,5144178611721,0,2,143,1286927821992,47,-4232075510730,191,7,1,2837994106002,0,3,175,16143291540033,159,1501415792324,63,-4937421429185,203,5,1,2640316828467,0,2,139,10623223231100,75,-3526729592275,207,6,1,3234021935833,0,3,203,-3562230644196,143,12747867877320,79,-4232075510730,223,7,1,927837430114]) ++ ([0,3,207,16143291540033,159,14872512523540,95,-4937421429185,239,7,1,3019533965501,0,3,207,1501415792324,175,14872512523540,111,-4937421429185,255,8,1,713349459782,0,4,239,18449476045752,223,1715903762656,191,16997157169760,127,-5642767347640,463,7,1,2520672476051,0,1,207,4993446218474,479,8,1,214487970332,0,2] ++ [463,18449476045752,223,5706795678256,495,8,1,2306184505719,0,2,463,1715903762656,239,5706795678256,511,9,1,0,0,3,495,20755660551471,479,1930391732988,255,6420145138038])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511],36,511,-17669429171254,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1950977992661,0,9563149492287,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩] [⟨1,1946976221998,0,9559147721624,[(0, 4001770663)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1946976221998,0,11474109778320,[(0, 4001770663)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩] [⟨3,1942974451335,0,11466106236994,[(2, 8003541326),(1, 8003541326)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2540681329364,0,10746557936356,[(1, -1187410214732)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2536679558701,0,13247221559092,[(5, 12005311989),(3, -1781115322098)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4059615556232,0,21645953665086,[(3, -6349923314691)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4653320663598,0,26557583988637,[(11, -2374820429464),(7, -8466564419588)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,234496823645,0,3828004419199,[(5, 6918553517157)],[21,23,31,53,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,230495052982,0,4022483536216,[(21, 16007082652),(7, 9224738022876)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2347136157879,0,15026661460042,[(23, -10583205524485),(15, 11530922528595)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2326193359032,0,12194790560747,[(5, 643463910996)],[37,39,47,53,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2322191588369,0,14480966213151,[(37, 16007082652),(7, 857951881328)],[39,47,55,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4438832693266,0,29486997348252,[(39, -10583205524485),(15, 1072439851660)],[47,63,111,127,175,191,239,255,495,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,20008853313,0,2970052537871,[(37, 9224738022876),(21, 857951881328)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,16007082650,0,2950043684556,[(53, 20008853315),(39, 11530922528595),(23, 1072439851660)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2132648187547,0,15649890313938,[(55, -12699846629382),(47, 13837107034314),(31, 1286927821992)],[63,127,191,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨17,1934970910012,0,13147375080206,[(11, 8498578584880)],[75,79,95,111,127,203,207,223,239,255,463,479,495,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2528676017378,0,16115900617036,[(75, -2968525536830),(15, 10623223231100)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,222491511659,0,2278793582722,[(79, 13837107034314),(31, 12747867877320)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2314188047046,0,16920669330431,[(79, 1286927821992),(47, 12747867877320)],[111,127,239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8003541327,0,777377790398,[(111, 16143291540033),(95, 1501415792324),(63, 14872512523540)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,4764961474687,0,30841471538181,[(11, -2821383673820)],[139,143,159,175,191,203,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5358666582053,0,36346806969098,[(139, -2968525536830),(15, -3526729592275)],[143,159,175,191,207,223,239,255,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3052482076334,0,22509699934784,[(143, 13837107034314),(31, -4232075510730)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5144178611721,0,39560593847831,[(143, 1286927821992),(47, -4232075510730)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,2837994106002,0,23417302307798,[(175, 16143291540033),(159, 1501415792324),(63, -4937421429185)],[191,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,2640316828467,0,20218248307081,[(139, 10623223231100),(75, -3526729592275)],[203,207,223,239,255,463,479,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨28,3234021935833,0,23780478951277,[(203, -3562230644196),(143, 12747867877320),(79, -4232075510730)],[207,223,239,255,463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,927837430114,0,7637187411244,[(207, 16143291540033),(159, 14872512523540),(95, -4937421429185)],[223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,3019533965501,0,24869621183790,[(207, 1501415792324),(175, 14872512523540),(111, -4937421429185)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,713349459782,0,6420145138038,[(239, 18449476045752),(223, 1715903762656),(191, 16997157169760),(127, -5642767347640)],[255,511]⟩] (List.replicate 207 (default : Site))) (HAppend.hAppend [⟨32,2520672476051,0,20379867778740,[(207, 4993446218474)],[463,479,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,214487970332,0,1930391732988,[(463, 18449476045752),(223, 5706795678256)],[479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,2306184505719,0,20755660551471,[(463, 1715903762656),(239, 5706795678256)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(495, 20755660551471),(479, 1930391732988),(255, 6420145138038)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,463,479,495]⟩
def initial : Sparse.Cells := [(35, 356, 1401003662474012),(34, 68, -854358129562357),(33, 68, 53438166795601),(32, 18, -268068866764403),(31, 220, -753159860470804),(30, 50, -902515314438562),(29, 50, -295923319176332),(28, 18, -357950898696935),(27, 4, -70482011596054),(26, 60, -1145675057766630),(25, 16, -488380268319932),(24, 16, -316861152418198),(23, 7, -213110099862251),(22, 2, -53657461695552),(21, 60, -98578548836880),(20, 16, -242171089193207),(19, 16, -70651973291473),(18, 7, -119720411227976),(17, 2, -31017537178152),(16, 28, -484501154329032),(15, 10, -84906895927336),(14, 2, -20060967898289),(13, 9, -246189983615055),(12, 4, -73337421643751),(11, 1, -18209373704327),(10, 9, -162522122199575),(9, 4, -41961973612946),(8, 1, -11934284098166),(7, 5, -135881939131664),(6, 2, -48014694347912),(5, 3, -57717910666060),(4, 1, -18852837615323),(3, 2, -35314847718530),(2, 1, -17665427400591),(1, 1, -17665427400591),(0, 1, -17669429171254)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,64,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,60,[]⟩]
def batchB006 : List Choice := [⟨23,19,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨463,0,[]⟩]
def batchB030 : List Choice := [⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB030))⟩
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB030))
end NOTTKernel.R08108

namespace NOTTKernel.R08108
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,207],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08108
