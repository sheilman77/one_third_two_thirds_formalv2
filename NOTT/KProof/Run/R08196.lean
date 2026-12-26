import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,11,139],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056318428124,[],[[18045081329850000,7,4,5],[175793681843000000,4,5,6],[32187775242920000,7,6,7],[17641944215550000000,1,8],[1460840705862000000000,5,7,8],[62576031250000000,1,0],[62576031250000000,1,1],[62576031250000000,1,2],[62576031250000000,1,3],[62576031250000000,1,4],[62576031250000000,1,5],[62576031250000000,1,6],[62576031250000000,1,7]]⟩
def wire : List Int := ((([9,7,-16213241406457,39,0,0,0,1814255246552,0,0,1,1,0,1807997643427,0,1,0,6257603125,2,1,0,1807997643427,0,1,0,6257603125,3,2,1,1801740040302,0,2,2,12515206250,1,12515206250,5,2,1,2378228337138,0,1,1,-1140461387422,7,3,1,2371970734013] ++ [0,2,5,18772809375,3,-1710692081133,11,3,1,4056350296702,0,1,3,-6763830769200,15,4,1,4754558790795,0,2,11,-2792833976372,7,-9530352227128,21,3,1,118952104575,0,1,5,6777828697689,23,4,1,112694501450,0,2,21,25030412500,7,9037104930252,31,5,1,2495282558232,0,2]) ++ ([23,-11912940283910,15,11296381162815,37,3,1,2290564248187,0,1,5,262992266853,39,4,1,2284306645062,0,2,37,25030412500,7,350656355804,47,5,1,4666894701844,0,2,39,-11912940283910,15,438320444755,53,4,1,31288015624,0,2,37,9037104930252,21,350656355804,55,5,1,25030412499,0,3] ++ [53,31288015625,39,11296381162815,23,438320444755,63,6,1,2407618469281,0,3,55,-14295528340692,47,13555657395378,31,525984533706,79,5,1,2359455527764,0,1,15,11975516315155,95,6,1,100179295201,0,2,79,13555657395378,31,14370619578186,111,6,1,2271791438813,0,2,79,525984533706,47,14370619578186,127,7])) ++ (([1,12515206250,0,3,111,15814933627941,95,613648622657,63,16765722841217,139,4,1,4347188806145,0,1,11,-1163354037772,143,5,1,5045397300238,0,2,139,-3491042470465,15,-1454192547215,159,6,1,2786121067675,0,2,143,13555657395378,31,-1745031056658,175,6,1,4957733211287,0,2,143,525984533706,47,-1745031056658] ++ [191,7,1,2698456978724,0,3,175,15814933627941,159,613648622657,63,-2035869566101,207,6,1,2650294037207,0,2,143,14370619578186,79,-1745031056658,223,7,1,391017804644,0,3,207,15814933627941,159,16765722841217,95,-2035869566101,239,7,1,2562629948256,0,3,207,613648622657,175,16765722841217,111,-2035869566101,255,8]) ++ ([1,303353715693,0,4,239,18074209860504,223,701312711608,191,19160826104248,127,-2326708075544,395,5,1,4043835090452,0,1,139,1516768578465,399,6,1,4742043584545,0,2,395,-4189250964558,143,1820122294158,415,7,1,2482767351982,0,2,399,15814933627941,159,2123476009851,431,7,1,4654379495594,0,2,399,613648622657] ++ ([175,2123476009851,447,8,1,2395103263031,0,3,431,18074209860504,415,701312711608,191,2426829725544,463,7,1,2346940321514,0,2,399,16765722841217,207,2123476009851,479,8,1,87664088951,0,3,463,18074209860504,415,19160826104248,223,2426829725544,495,8,1,2259276232563,0,3,463,701312711608,431,19160826104248,239,2426829725544] ++ [511,9,1,0,0,4,495,20333486093067,479,788976800559,447,21555929367279,255,2730183441237]))))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511],39,511,-16213241406457,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1814255246552,0,8899239151039,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩] [⟨1,1807997643427,0,8892981547914,[(0, 6257603125)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend [⟨2,1807997643427,0,10650918366342,[(0, 6257603125)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩] [⟨3,1801740040302,0,10638403160092,[(2, 12515206250),(1, 12515206250)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2378228337138,0,10033442935336,[(1, -1140461387422)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2371970734013,0,12349095241225,[(5, 18772809375),(3, -1710692081133)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4056350296702,0,23755463722511,[(3, -6763830769200)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4754558790795,0,26548297698883,[(11, -2792833976372),(7, -9530352227128)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,118952104575,0,3255614237647,[(5, 6777828697689)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,112694501450,0,3311990310973,[(21, 25030412500),(7, 9037104930252)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2495282558232,0,15387743566536,[(23, -11912940283910),(15, 11296381162815)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2290564248187,0,11942062812095,[(5, 262992266853)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2284306645062,0,14170051029033,[(37, 25030412500),(7, 350656355804)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4666894701844,0,30589028571820,[(39, -11912940283910),(15, 438320444755)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,31288015624,0,2904957881843,[(37, 9037104930252),(21, 350656355804)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,25030412499,0,2873669866218,[(53, 31288015625),(39, 11296381162815),(23, 438320444755)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2407618469281,0,17169198206910,[(55, -14295528340692),(47, 13555657395378),(31, 525984533706)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2359455527764,0,14572781383728,[(15, 11975516315155)],[79,95,111,127,207,223,239,255,463,479,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,100179295201,0,1017123988350,[(79, 13555657395378),(31, 14370619578186)],[95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,2271791438813,0,16218408993634,[(79, 525984533706),(47, 14370619578186)],[111,127,239,255,495,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,12515206250,0,403475365693,[(111, 15814933627941),(95, 613648622657),(63, 16765722841217)],[127,255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨21,4347188806145,0,29910317261765,[(11, -1163354037772)],[139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,5045397300238,0,33401359732230,[(139, -3491042470465),(15, -1454192547215)],[143,159,175,191,207,223,239,255,399,415,431,447,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,2786121067675,0,19981529367320,[(143, 13555657395378),(31, -1745031056658)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4957733211287,0,37570116142958,[(143, 525984533706),(47, -1745031056658)],[175,191,239,255,431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2698456978724,0,21891009545485,[(175, 15814933627941),(159, 613648622657),(63, -2035869566101)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2650294037207,0,19030740154044,[(143, 14370619578186),(79, -1745031056658)],[207,223,239,255,463,479,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,391017804644,0,3215806526103,[(207, 15814933627941),(159, 16765722841217),(95, -2035869566101)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨28,2562629948256,0,20804393301741,[(207, 613648622657),(175, 16765722841217),(111, -2035869566101)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,303353715693,0,2730183441237,[(239, 18074209860504),(223, 701312711608),(191, 19160826104248),(127, -2326708075544)],[255,511]⟩] (List.replicate 139 (default : Site))) (HAppend.hAppend [⟨30,4043835090452,0,31439658537722,[(139, 1516768578465)],[395,399,415,431,447,463,479,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,4742043584545,0,35628909502280,[(395, -4189250964558),(143, 1820122294158)],[399,415,431,447,463,479,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨32,2482767351982,0,19949802904807,[(399, 15814933627941),(159, 2123476009851)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,4654379495594,0,39494312197315,[(399, 613648622657),(175, 2123476009851)],[431,447,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,2395103263031,0,21555929367279,[(431, 18074209860504),(415, 701312711608),(191, 2426829725544)],[447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨35,2346940321514,0,18863186661063,[(399, 16765722841217),(207, 2123476009851)],[463,479,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,87664088951,0,788976800559,[(463, 18074209860504),(415, 19160826104248),(223, 2426829725544)],[479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨37,2259276232563,0,20333486093067,[(463, 701312711608),(431, 19160826104248),(239, 2426829725544)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨38,0,0,0,[(495, 20333486093067),(479, 788976800559),(447, 21555929367279),(255, 2730183441237)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,139,143,159,175,191,207,223,239,255,395,399,415,431,447,463,479,495]⟩
def initial : Sparse.Cells := [(38, 486, 2937080173826464),(37, 88, -869330835429010),(36, 88, 322884231413978),(35, 21, -237417094775965),(34, 110, -1404729928927282),(33, 25, -652668615911031),(32, 25, -337784855087291),(31, 9, -236576087110802),(30, 2, -45209769651178),(29, 200, 112291053481600),(28, 42, -574920192764830),(27, 42, -62419726872398),(26, 12, -177214225354328),(25, 60, -1029274305764400),(24, 16, -455590982561758),(23, 16, -277518786785574),(22, 7, -195728671589614),(21, 2, -48243306808108),(20, 56, -29020583169892),(19, 14, -189228159854686),(18, 14, -37215309801846),(17, 5, -73354735528726),(16, 28, -502017504575808),(15, 10, -76983637878796),(14, 2, -18266308130910),(13, 9, -247838923198164),(12, 4, -69146447181798),(11, 1, -17084452923901),(10, 9, -160974437453684),(9, 4, -36572265027618),(8, 1, -10569616493065),(7, 5, -133232317104501),(6, 2, -45916598732564),(5, 3, -53138993737809),(4, 1, -17347445190754),(3, 2, -32388937194164),(2, 1, -16206983803332),(1, 1, -16206983803332),(0, 1, -16213241406457)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,60,[]⟩]
def batchB002 : List Choice := [⟨7,14,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,41,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩,⟨37,12,[]⟩]
def batchB009 : List Choice := [⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,6,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨463,0,[]⟩,⟨479,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R08196

namespace NOTTKernel.R08196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,11,139],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08196
