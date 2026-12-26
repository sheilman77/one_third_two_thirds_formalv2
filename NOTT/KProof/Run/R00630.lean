import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004992147727,[],[[309303005001100000,0,3,4],[599401216860400000,0,4,5],[3614206186210000,7,2,3],[27576858138200000000,25,6,20,157],[7131639610000000,1,0],[7131639610000000,1,1],[7131639610000000,1,2],[7131639610000000,1,3],[7131639610000000,1,4],[7131639610000000,1,5],[7131639610000000,1,6]]⟩
def wire : List Int := (([7,4,-7268263358778,23,0,0,0,556529310490,0,0,1,1,1,645647241288,0,1,0,-89117930798,2,1,1,555816146529,0,1,0,713163961,3,2,1,644934077327,0,2,2,-178235861596,1,1426327922,5,2,1,193682363948,0,1,1,903929754680,7,3,1,192969199987] ++ [0,2,5,2139491883,3,1355894632020,9,2,1,1006354695948,0,1,1,-721414909320,11,3,1,1005641531987,0,2,9,2139491883,3,-1082122363980,13,3,1,554389818608,0,2,9,1355894632020,5,-1082122363980,15,4,1,553676654647,0,3,13,2852655844,11,1807859509360,7,-1442829818640,19,3]) ++ ([1,644220913366,0,1,3,3095169541894,23,4,1,192256036026,0,2,19,1807859509360,7,3095882705855,27,4,1,1004928368026,0,2,19,-1442829818640,11,2852655844,31,5,1,552963490686,0,3,27,2259824386700,23,-1803537273300,15,3565819805,37,3,1,192969199987,0,1,5,5996151660487,39,4] ++ ([1,192256036026,0,2,37,2852655844,7,5996864824448,45,4,1,553676654647,0,2,37,-1442829818640,13,5996864824448,47,5,1,552963490686,0,3,45,3565819805,39,-1803537273300,15,5997577988409,55,5,1,191542872065,0,2,39,3096595869816,23,3565819805,63,6,1,552250326725,0,3,55,-2164244727960] ++ [47,4278983766,31,4278983766,109,5,1,1426327922,0,1,45,2761251633625,111,6,1,713163961,0,2,109,4278983766,47,3313501960350,127,7,1,0,0,2,111,4992147727,63,3865752287075])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127],23,127,-7268263358778,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,556529310490,0,3247718587771,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩] [⟨1,645647241288,0,3336836518569,[(0, -89117930798)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,555816146529,0,3608426042430,[(0, 713163961)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,644934077327,0,3786661904026,[(2, -178235861596),(1, 1426327922)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,193682363948,0,2432906763889,[(1, 903929754680)],[5,7,13,15,23,31,37,39,45,47,55,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,192969199987,0,2430767272006,[(5, 2139491883),(3, 1355894632020)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1006354695948,0,5232344378510,[(1, -721414909320)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1005641531987,0,5681456600006,[(9, 2139491883),(3, -1082122363980)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,554389818608,0,3876449746490,[(9, 1355894632020),(5, -1082122363980)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,553676654647,0,3873597090646,[(13, 2852655844),(11, 1807859509360),(7, -1442829818640)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,644220913366,0,3512932888280,[(3, 3095169541894)],[19,23,27,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,192256036026,0,1705073378920,[(19, 1807859509360),(7, 3095882705855)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1004928368026,0,6129855657541,[(19, -1442829818640),(11, 2852655844)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,552963490686,0,3870031270841,[(27, 2259824386700),(23, -1803537273300),(15, 3565819805)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,192969199987,0,1327692946478,[(5, 5996151660487)],[37,39,45,47,55,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,192256036026,0,1514956834777,[(37, 2852655844),(7, 5996864824448)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,553676654647,0,2770522765118,[(37, -1442829818640),(13, 5996864824448)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,552963490686,0,3318494108077,[(45, 3565819805),(39, -1803537273300),(15, 5997577988409)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,191542872065,0,1701507559115,[(39, 3096595869816),(23, 3565819805)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,552250326725,0,3865752287075,[(55, -2164244727960),(47, 4278983766),(31, 4278983766)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨20,1426327922,0,9271131493,[(45, 2761251633625)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,713163961,0,4992147727,[(109, 4278983766),(47, 3313501960350)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 4992147727),(63, 3865752287075)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111]⟩
def initial : Sparse.Cells := [(22, 60, 46617617737415),(21, 18, 32699838636855),(20, 3, 4118879390970),(19, 42, -148533675615676),(18, 9, -2850202559006),(17, 15, -21134407110663),(16, 3, -4164875509905),(15, 4, -1005116542261),(14, 1, -457299874409),(13, 18, -105212069858645),(12, 5, -36531146057067),(11, 5, -14249298595034),(10, 2, -8611401934279),(9, 8, -56741587331984),(8, 2, -14258475465752),(7, 3, -25042642453040),(6, 1, -8078796198896),(5, 3, -18541263797040),(4, 1, -6453451534896),(3, 2, -14801741018067),(2, 1, -7267550194817),(1, 1, -7357381289576),(0, 1, -7268263358778)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,63,[]⟩]
def batchB001 : List Choice := [⟨2,34,[]⟩,⟨3,24,[]⟩,⟨5,23,[]⟩]
def batchB004 : List Choice := [⟨7,12,[]⟩,⟨9,21,[]⟩,⟨11,4,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R00630

namespace NOTTKernel.R00630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00630
