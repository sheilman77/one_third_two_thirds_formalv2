import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013060927062,[],[[35051591831200000,7,3,4],[41716003779500000,2,6,7],[28043516946320000,7,7,8],[285616904665800000,6,8],[14512141180000000,1,0],[14512141180000000,1,1],[14512141180000000,1,2],[14512141180000000,1,3],[14512141180000000,1,4],[14512141180000000,1,5],[14512141180000000,1,6],[14512141180000000,1,7],[14512141180000000,1,8]]⟩
def wire : List Int := (([9,7,-26858879864019,26,0,0,0,2869229973718,0,0,1,1,0,2867778759600,0,1,0,1451214118,2,1,0,2867778759600,0,1,0,1451214118,3,2,1,3828972880522,0,2,2,-1922388241844,1,-1922388241844,5,2,1,2866327545482,0,1,1,2902428236,7,3,1,4698728981369] ++ ([0,2,5,-5497204307661,3,-2609268302541,15,4,1,320911269167,0,1,7,17511270848808,23,4,1,8202436950371,0,1,7,-14014831876008,31,5,1,3824619238169,0,2,23,21889088561010,15,-17518539845010,47,5,1,319460055049,0,1,15,7256070590,63,6,1,3823168024051,0,2,47,-21022247814012] ++ [31,8707284708,95,6,1,2988847948461,0,1,31,5014627738248,127,7,1,2987396734343,0,2,95,10158498826,63,5850399027956,191,7,1,1154663577191,0,1,63,18679531128020,255,8,1,318892287483,0,2,191,6686170317664,127,21348035574880,259,3,1,3510080593039,0,1,3,956676862449,263,4])) ++ ([1,4379836693886,0,2,259,-3479024403388,7,1275569149932,271,5,1,2018981684,0,2,263,21889088561010,15,1594461437415,279,5,1,7883544662888,0,2,263,-17518539845010,23,1594461437415,287,6,1,3505726950686,0,3,279,26266906273212,271,-21022247814012,31,1913353724898,303,6,1,567767566,0,2,271,8707284708] ++ ([47,1913353724898,319,7,1,3504275736568,0,3,303,-24525955783014,287,10158498826,63,2232246012381,351,7,1,2669955660978,0,2,287,5850399027956,95,2232246012381,383,8,1,2668504446860,0,3,351,11609712944,319,6686170317664,127,2551138299864,447,8,1,835771289708,0,2,319,21348035574880,191,2551138299864,511,9] ++ [1,0,0,3,447,7521941607372,383,24016540021740,255,2870030587347])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511],26,511,-26858879864019,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2869229973718,0,17965610304862,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,2867778759600,0,17964159090744,[(0, 1451214118)],[1,3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,2867778759600,0,18926804425784,[(0, 1451214118)],[2,3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,3828972880522,0,20849192667628,[(2, -1922388241844),(1, -1922388241844)],[3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2866327545482,0,17961256662508,[(1, 2902428236)],[5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4698728981369,0,23458460970169,[(5, -5497204307661),(3, -2609268302541)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,320911269167,0,5947190121361,[(7, 17511270848808)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8202436950371,0,50133527878749,[(7, -14014831876008)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3824619238169,0,28244439317739,[(23, 21889088561010),(15, -17518539845010)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,319460055049,0,6257375124136,[(15, 7256070590)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3823168024051,0,28235732033031,[(47, -21022247814012),(31, 8707284708)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,2988847948461,0,24228224661053,[(31, 5014627738248)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,2987396734343,0,24218066162227,[(95, 10158498826),(63, 5850399027956)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1154663577191,0,9556200905011,[(63, 18679531128020)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,318892287483,0,2870030587347,[(191, 6686170317664),(127, 21348035574880)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,3510080593039,0,22762792841568,[(3, 956676862449)],[259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4379836693886,0,26241817244956,[(259, -3479024403388),(7, 1275569149932)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2018981684,0,4352728683946,[(263, 21889088561010),(15, 1594461437415)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,7883544662888,0,55147041954290,[(263, -17518539845010),(23, 1594461437415)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3505726950686,0,28880135681078,[(279, 26266906273212),(271, -21022247814012),(31, 1913353724898)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,567767566,0,4344021399238,[(271, 8707284708),(47, 1913353724898)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3504275736568,0,28869977182252,[(303, -24525955783014),(287, 10158498826),(63, 2232246012381)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2669955660978,0,24028149734684,[(287, 5850399027956),(95, 2232246012381)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2668504446860,0,24016540021740,[(351, 11609712944),(319, 6686170317664),(127, 2551138299864)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,835771289708,0,7521941607372,[(319, 21348035574880),(191, 2551138299864)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 7521941607372),(383, 24016540021740),(255, 2870030587347)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 160, 208669701510280),(24, 51, -394700461278662),(23, 85, -1810695494344490),(22, 28, -563856283776844),(21, 42, -1210146321611690),(20, 11, -119039384294995),(19, 22, -569387466126254),(18, 8, -373891233792197),(17, 8, -82274783587649),(16, 5, -153907522333470),(15, 2, -55646280058592),(14, 24, -79840000786768),(13, 9, -104131878510708),(12, 15, -356104188758236),(11, 6, -136571072339908),(10, 9, -272247658662888),(9, 3, -42574320159704),(8, 6, -166658838769396),(7, 3, -137174396545922),(6, 3, -42596088371474),(5, 3, -95129900917898),(4, 1, -26854526221665),(3, 2, -57559633783490),(2, 1, -26857428649901),(1, 1, -26857428649901),(0, 1, -26858879864019)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩]
def batchB001 : List Choice := [⟨5,47,[]⟩,⟨7,33,[]⟩]
def batchB003 : List Choice := [⟨15,23,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[2]⟩,⟨255,1,[]⟩,⟨259,13,[]⟩,⟨263,8,[]⟩,⟨271,4,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,1,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10392

namespace NOTTKernel.R10392
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10392
