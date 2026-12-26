import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003072696795,[],[[673034170593300000,0,6,7],[14038935720780000,7,7,8],[93288236099450000000,26,8,20,177],[3414107550000000,1,0],[3414107550000000,1,1],[3414107550000000,1,2],[3414107550000000,1,3],[3414107550000000,1,4],[3414107550000000,1,5],[3414107550000000,1,6],[3414107550000000,1,7],[3414107550000000,1,8]]⟩
def wire : List Int := (([9,1,-18309768034954,26,0,0,0,1868837418783,0,0,1,1,1,1868496008028,0,1,0,341410755,2,1,1,1868496008028,0,1,0,341410755,3,2,1,1868154597273,0,2,2,682821510,1,682821510,5,2,1,1868154597273,0,1,1,682821510,7,3,1,1867813186518] ++ ([0,2,5,1024232265,3,1024232265,11,3,1,1867813186518,0,1,3,1024232265,15,4,1,1867471775763,0,2,11,1365643020,7,1365643020,21,3,1,1867813186518,0,1,5,1024232265,23,4,1,1867471775763,0,2,21,1365643020,7,1365643020,31,5,1,1867130365008,0,2] ++ [23,1707053775,15,1707053775,47,5,1,2216068112348,0,1,15,-1742981682925,63,6,1,2215726701593,0,2,47,2048464530,31,-2091578019510,85,4,1,1867471775763,0,1,21,1365643020,87,5,1,1867130365008,0,2,85,1707053775,23,1707053775,95,6,1,1866788954253,0,2,87,2048464530])) ++ ([31,2048464530,127,7,1,2215385290838,0,2,95,-2440174356095,63,2389875285,175,6,1,462895382176,0,1,47,17249378086965,191,7,1,462553971421,0,2,175,2389875285,63,19002550817137,255,8,1,462212560666,0,2,191,2731286040,127,14025381841376,303,6,1,1753855551682,0,1,47,2773275363996] ++ ([319,7,1,1753514140927,0,2,303,2389875285,63,3235487924662,383,8,1,1753172730172,0,2,319,2731286040,127,3697700485328,431,7,1,682821510,0,2,303,19002550817137,175,3235487924662,447,8,1,341410755,0,3,431,2731286040,319,20755723547309,191,3697700485328,511,9,1,0,0,3] ++ [447,3072696795,383,15778554571548,255,4159913045994])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,303,319,383,431,447,511],26,511,-18309768034954,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1868837418783,0,15752290157130,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend [⟨1,1868496008028,0,15751948746375,[(0, 341410755)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,303,319,383,431,447,511]⟩] [⟨2,1868496008028,0,15751948746375,[(0, 341410755)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,1868154597273,0,15751265924865,[(2, 682821510),(1, 682821510)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1868154597273,0,15751265924865,[(1, 682821510)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1867813186518,0,15750241692600,[(5, 1024232265),(3, 1024232265)],[7,15,23,31,47,63,87,95,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,1867813186518,0,15750241692600,[(3, 1024232265)],[11,15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1867471775763,0,15748876049580,[(11, 1365643020),(7, 1365643020)],[15,31,47,63,95,127,175,191,255,303,319,383,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1867813186518,0,15750241692600,[(5, 1024232265)],[21,23,31,63,85,87,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1867471775763,0,15748876049580,[(21, 1365643020),(7, 1365643020)],[23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1867130365008,0,15747168995805,[(23, 1707053775),(15, 1707053775)],[31,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2216068112348,0,18189733227185,[(15, -1742981682925)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,2215726701593,0,18187684762655,[(47, 2048464530),(31, -2091578019510)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,1867471775763,0,15748876049580,[(21, 1365643020)],[85,87,95,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,1867130365008,0,15747168995805,[(85, 1707053775),(23, 1707053775)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,1866788954253,0,15745120531275,[(87, 2048464530),(31, 2048464530)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2215385290838,0,18185294887370,[(95, -2440174356095),(63, 2389875285)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,462895382176,0,3241291907497,[(47, 17249378086965)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,462553971421,0,3700773182123,[(175, 2389875285),(63, 19002550817137)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,462212560666,0,4159913045994,[(191, 2731286040),(127, 14025381841376)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,1753855551682,0,15783675732873,[(47, 2773275363996)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1753514140927,0,15781285857588,[(303, 2389875285),(63, 3235487924662)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,1753172730172,0,15778554571548,[(319, 2731286040),(127, 3697700485328)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,682821510,0,5803982835,[(303, 19002550817137),(175, 3235487924662)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,341410755,0,3072696795,[(431, 2731286040),(319, 20755723547309),(191, 3697700485328)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 3072696795),(383, 15778554571548),(255, 4159913045994)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,303,319,383,431,447]⟩
def initial : Sparse.Cells := [(25, 142, 47465260887053),(24, 48, 118823907096072),(23, 10, 10810104860510),(22, 47, -795454292879246),(21, 19, -324873980677218),(20, 5, -86380301231665),(19, 47, -213159820800407),(18, 19, -31754586567723),(17, 5, -13999787616820),(16, 28, -574167820225972),(15, 14, -256236377727386),(14, 5, -91523234368145),(13, 1, -18306353927404),(12, 14, -283802459767246),(11, 5, -100246678051645),(10, 9, -164741821862661),(9, 4, -73225415709616),(8, 1, -18307719570424),(7, 5, -91531769637020),(6, 2, -36615439140848),(5, 3, -54923158711272),(4, 1, -18308743802689),(3, 2, -36617487605378),(2, 1, -18309426624199),(1, 1, -18309426624199),(0, 1, -18309768034954)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,15,[]⟩,⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,12,[]⟩,⟨7,9,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨85,5,[]⟩,⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R07191

namespace NOTTKernel.R07191
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07191
