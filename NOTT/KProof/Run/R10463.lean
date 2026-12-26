import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,31,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004671614349,[],[[310479182706200000,0,7,8],[22586393046580000,7,6,7],[210536847936100000,4,7,8],[12656001944595000000,32,8,200,1849,9245,3],[5190682610000000,1,0],[5190682610000000,1,1],[5190682610000000,1,2],[5190682610000000,1,3],[5190682610000000,1,4],[5190682610000000,1,5],[5190682610000000,1,6],[5190682610000000,1,7],[5190682610000000,1,8]]⟩
def wire : List Int := (([9,7,-22895484619541,20,0,0,0,2535872003265,0,0,1,1,0,2535352935004,0,1,0,519068261,2,1,0,2535352935004,0,1,0,519068261,3,2,1,2534833866743,0,2,2,1038136522,1,1038136522,5,2,1,2534833866743,0,1,1,1038136522,7,3,1,2534314798482] ++ [0,2,5,1557204783,3,1557204783,15,4,1,2533795730221,0,1,7,2076273044,23,4,1,2533795730221,0,1,7,2076273044,31,5,1,3247932286431,0,2,23,-3570682781050,15,-3570682781050,47,5,1,2686547487258,0,1,15,-763758785185,63,6,1,3400684043468,0,2,47,-4284819337260]) ++ ([31,-916510542222,127,7,1,580140871377,0,1,63,19743802204637,159,6,1,3247413218170,0,1,31,3114409566,191,7,1,3400164975207,0,2,159,-1069262299259,63,3633477827,255,8,1,579621803116,0,2,191,22564345376728,127,4152546088,303,6,1,2106925684142,0,1,47,6582522645758,319,7] ++ [1,2821062240352,0,2,303,-4998955893470,63,7162144448874,383,8,1,519068261,0,2,319,22564345376728,127,7741766251990,447,8,1,2820543172091,0,2,319,4152546088,191,4636974424928,511,9,1,0,0,3,447,25384888548819,383,4671614349,255,5216596228044]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511],20,511,-22895484619541,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2535872003265,0,19921163538934,[],[0,1,2,3,5,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩] [⟨1,2535352935004,0,19920644470673,[(0, 519068261)],[1,3,5,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2535352935004,0,19920644470673,[(0, 519068261)],[2,3,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩] [⟨3,2534833866743,0,19919606334151,[(2, 1038136522),(1, 1038136522)],[3,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2534833866743,0,19919606334151,[(1, 1038136522)],[5,7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2534314798482,0,19918049129368,[(5, 1557204783),(3, 1557204783)],[7,15,23,31,47,63,127,159,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2533795730221,0,19915972856324,[(7, 2076273044)],[15,31,47,63,127,159,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2533795730221,0,20477357655497,[(7, 2076273044)],[23,31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,3247932286431,0,24048040436547,[(23, -3570682781050),(15, -3570682781050)],[31,63,127,159,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2686547487258,0,20679731641509,[(15, -763758785185)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3400684043468,0,24964550978769,[(47, -4284819337260),(31, -916510542222)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,580140871377,0,5220748774132,[(63, 19743802204637)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,3247413218170,0,26711679305513,[(31, 3114409566)],[159,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3400164975207,0,27780941604772,[(159, -1069262299259),(63, 3633477827)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,579621803116,0,5216596228044,[(191, 22564345376728),(127, 4152546088)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2106925684142,0,17570061097607,[(47, 6582522645758)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,2821062240352,0,22569016991077,[(303, -4998955893470),(63, 7162144448874)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,519068261,0,4671614349,[(319, 22564345376728),(127, 7741766251990)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,2820543172091,0,25384888548819,[(319, 4152546088),(191, 4636974424928)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 25384888548819),(383, 4671614349),(255, 5216596228044)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,159,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(19, 72, 92378238290784),(18, 27, -593440836766935),(17, 21, 20227023282069),(16, 12, -249833697608964),(15, 3, -51214590229074),(14, 24, -145096352416848),(13, 15, -413211586084947),(12, 6, -158747173850490),(11, 9, -70387319897613),(10, 9, -248081539739346),(9, 3, -70962158166348),(8, 6, -158765860307886),(7, 3, -68670881810793),(6, 3, -68670881810793),(5, 3, -68677110629925),(4, 1, -22893927414758),(3, 2, -45787854829516),(2, 1, -22894965551280),(1, 1, -22894965551280),(0, 1, -22895484619541)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩,⟨5,8,[]⟩,⟨7,7,[]⟩,⟨15,5,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨127,3,[2]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10463

namespace NOTTKernel.R10463
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,31,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10463
