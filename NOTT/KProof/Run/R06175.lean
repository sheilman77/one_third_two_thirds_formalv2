import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004284580750,[],[[658707383667100000,0,5,6],[26160999251100000,4,7,8],[13981747818540000,7,8,9],[1753141388964000000,27,10450],[4284580750000000,1,0],[4284580750000000,1,1],[4284580750000000,1,2],[4284580750000000,1,3],[4284580750000000,1,4],[4284580750000000,1,5],[4284580750000000,1,6],[4284580750000000,1,7],[4284580750000000,1,8],[4284580750000000,1,9]]⟩
def wire : List Int := ((([10,6,-19689044426198,40,0,0,0,1757425969712,-10518848333784,0,1,1,0,1756997511637,-10518848333784,1,0,428458075,2,1,1,1756997511637,0,1,0,428458075,3,2,1,1756569053562,0,2,2,856916150,1,856916150,5,2,1,1756569053562,-10518848333784,1,1,856916150,7,3,1,1756140595487] ++ [0,2,5,1285374225,3,1285374225,9,2,1,1756569053562,-10518848333784,1,1,856916150,11,3,1,1756140595487,0,2,9,1285374225,3,1285374225,13,3,1,1756140595487,-10518848333784,2,9,1285374225,5,1285374225,15,4,1,1755712137412,0,3,13,1713832300,11,1713832300,7,1713832300,23,4]) ++ ([1,2103228479442,0,1,7,-1388351535820,31,5,1,2121845228822,0,2,23,-93083746900,15,-1830665457050,39,4,1,1755712137412,0,1,7,1713832300,47,5,1,1755283679337,0,2,39,2142290375,15,2142290375,55,5,1,2102800021367,0,2,39,-1735439419775,23,2142290375,63,6,1,2121416770747] ++ [0,3,55,-111700496280,47,-2196798548460,31,2570748450,95,6,1,2140461978202,0,1,31,6475373340391,127,7,1,2140033520127,0,2,95,2999206525,63,-130317245660,159,6,1,1840761570782,0,1,31,1686501948240,191,7,1,1840333112707,0,2,159,2999206525,63,1967585606280,223,7,1,1859378320162])) ++ (([0,2,159,6456756591011,95,1967585606280,255,8,1,1858949862087,0,3,223,3427664600,191,-148933995040,127,2248669264320,351,7,1,636907181300,0,1,95,10524883578314,383,8,1,636478723225,0,2,351,3427664600,127,12028438375216,479,8,1,355823523260,0,2,351,2248669264320,223,12028438375216,511,9] ++ [1,355395065185,0,3,479,3856122675,383,2529752922360,255,13531993172118,535,5,1,1747833414257,0,1,23,1776975325925,543,6,1,1766450163637,0,2,535,-111700496280,31,2132370391110,567,6,1,1747404956182,0,2,535,2570748450,55,2132370391110,575,7,1,1766021705562,0,3,567,-130317245660,543,2999206525]) ++ ([63,2487765456295,607,7,1,1785066913017,0,2,543,6456756591011,95,2487765456295,639,8,1,1784638454942,0,3,607,3427664600,575,-148933995040,127,2843160521480,671,7,1,1485366505597,0,2,543,1967585606280,159,2487765456295,703,8,1,1484938047522,0,3,671,3427664600,575,2248669264320,191,2843160521480,735,8] ++ ([1,1503983254977,0,3,671,6438139841631,607,2248669264320,223,2843160521480,767,9,1,1503554796902,0,4,735,3856122675,703,-167550744420,639,2529752922360,255,3198555586665,863,8,1,281512116115,0,2,607,12028438375216,351,2843160521480,895,9,1,281083658040,0,3,863,3856122675,639,13531993172118,383,3198555586665,991,9] ++ [1,428458075,0,3,863,2529752922360,735,13531993172118,479,3198555586665,1023,10,1,0,0,4,991,4284580750,895,2810836580400,767,15035547969020,511,3553950651850]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023],40,1023,-19689044426198,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1757425969712,-10518848333784,15717141619286,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨1,1756997511637,-10518848333784,15716713161211,[(0, 428458075)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,1756997511637,0,15716713161211,[(0, 428458075)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨3,1756569053562,0,15715856245061,[(2, 856916150),(1, 856916150)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1756569053562,-10518848333784,15715856245061,[(1, 856916150)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1756140595487,0,15714570870836,[(5, 1285374225),(3, 1285374225)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1756569053562,-10518848333784,15715856245061,[(1, 856916150)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1756140595487,0,15714570870836,[(9, 1285374225),(3, 1285374225)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1756140595487,-10518848333784,15714570870836,[(9, 1285374225),(5, 1285374225)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1755712137412,0,15712857038536,[(13, 1713832300),(11, 1713832300),(7, 1713832300)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2103228479442,0,17797955090716,[(7, -1388351535820)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2121845228822,0,17910084045071,[(23, -93083746900),(15, -1830665457050)],[31,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1755712137412,0,15712857038536,[(7, 1713832300)],[39,47,55,63,127,191,255,383,511,567,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1755283679337,0,15710714748161,[(39, 2142290375),(15, 2142290375)],[47,63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2102800021367,0,17795812800341,[(39, -1735439419775),(23, 2142290375)],[55,63,127,191,255,383,511,567,575,639,703,767,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2121416770747,0,17907513296621,[(55, -111700496280),(47, -2196798548460),(31, 2570748450)],[63,127,191,255,383,511,575,639,703,767,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2140461978202,0,15902081602904,[(31, 6475373340391)],[95,127,223,255,351,383,479,511,607,639,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2140033520127,0,18037830542281,[(95, 2999206525),(63, -130317245660)],[127,255,383,511,639,767,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1840761570782,0,16940009035453,[(31, 1686501948240)],[159,191,223,255,479,511,671,703,735,767,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1840333112707,0,16937009828928,[(159, 2999206525),(63, 1967585606280)],[191,255,511,703,767,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1859378320162,0,15231278542631,[(159, 6456756591011),(95, 1967585606280)],[223,255,479,511,735,767,991,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1858949862087,0,17085943823968,[(223, 3427664600),(191, -148933995040),(127, 2248669264320)],[255,511,767,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,636907181300,0,5377198024590,[(95, 10524883578314)],[351,383,479,511,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,636478723225,0,6009392167065,[(351, 3427664600),(127, 12028438375216)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨24,355823523260,0,3202840167415,[(351, 2248669264320),(223, 12028438375216)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,355395065185,0,3553950651850,[(479, 3856122675),(383, 2529752922360),(255, 13531993172118)],[511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨26,1747833414257,0,16066149260268,[(23, 1776975325925)],[535,543,567,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1766450163637,0,16196894964003,[(535, -111700496280),(31, 2132370391110)],[543,575,607,639,671,703,735,767,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,1747404956182,0,16063578511818,[(535, 2570748450),(55, 2132370391110)],[567,575,639,703,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨29,1766021705562,0,16193895757478,[(567, -130317245660),(543, 2999206525),(63, 2487765456295)],[575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,1785066913017,0,14562475878326,[(543, 6456756591011),(95, 2487765456295)],[607,639,735,767,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,1784638454942,0,16342829752518,[(607, 3427664600),(575, -148933995040),(127, 2843160521480)],[639,767,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1485366505597,0,14871424889200,[(543, 1967585606280),(159, 2487765456295)],[671,703,735,767,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,1484938047522,0,14867997224600,[(671, 3427664600),(575, 2248669264320),(191, 2843160521480)],[703,767,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,1503983254977,0,13536277752868,[(671, 6438139841631),(607, 2248669264320),(223, 2843160521480)],[735,767,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,1503554796902,0,15035547969020,[(735, 3856122675),(703, -167550744420),(639, 2529752922360),(255, 3198555586665)],[767,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨36,281512116115,0,2534037503110,[(607, 12028438375216),(351, 2843160521480)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,281083658040,0,2810836580400,[(863, 3856122675),(639, 13531993172118),(383, 3198555586665)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨38,428458075,0,4284580750,[(863, 2529752922360),(735, 13531993172118),(479, 3198555586665)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 4284580750),(895, 2810836580400),(767, 15035547969020),(511, 3553950651850)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,535,543,567,575,607,639,671,703,735,767,863,895,991]⟩
def initial : Sparse.Cells := [(39, 927, 460955348403565),(38, 141, 330493971107354),(37, 201, -634307443319747),(36, 36, -33676294493588),(35, 402, -5829661597264335),(34, 72, -758687519065464),(33, 115, -1952148787535525),(32, 25, -432563695514530),(31, 115, -1964964269203649),(30, 25, -317037716414635),(29, 51, -978864679080673),(28, 9, -172570261636167),(27, 14, -270399706150947),(26, 3, -57893549662929),(25, 183, -665815113500447),(24, 33, -48069163290995),(23, 50, -351912694165630),(22, 11, -48624303195633),(21, 100, -1745647471421897),(20, 22, -288805866257634),(19, 39, -766371497373362),(18, 11, -217075607870748),(17, 39, -772435191914021),(16, 11, -164398022557087),(15, 28, -604421277750229),(14, 6, -127478646565248),(13, 11, -216508793105803),(12, 3, -59054279536344),(11, 11, -235627129301388),(10, 3, -63224475640704),(9, 8, -157478078763584),(8, 2, -60410644023064),(7, 3, -59059421033244),(6, 1, -30206607385757),(5, 3, -59059421033244),(4, 1, -30206607385757),(3, 2, -39375518103946),(2, 1, -19688615968123),(1, 1, -30207464301907),(0, 1, -30207892759982)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,18,[]⟩,⟨5,52,[]⟩]
def batchB003 : List Choice := [⟨7,16,[]⟩,⟨9,43,[]⟩,⟨11,11,[]⟩,⟨13,16,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨23,12,[]⟩,⟨31,8,[]⟩,⟨39,12,[]⟩,⟨47,9,[]⟩,⟨55,10,[]⟩,⟨63,6,[]⟩,⟨95,0,[]⟩,⟨127,2,[]⟩,⟨159,4,[]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,2,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def batchB024 : List Choice := [⟨535,6,[]⟩,⟨543,4,[]⟩,⟨567,3,[]⟩,⟨575,2,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨671,2,[]⟩,⟨703,1,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨863,0,[]⟩,⟨895,1,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB024))⟩
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB024))
end NOTTKernel.R06175

namespace NOTTKernel.R06175
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06175
