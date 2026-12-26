import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008968324285,[],[[296558812168500000,0,6,7],[256366724529000000,4,4,5],[18842954252900000,3,6,7,6],[17186478452070000,7,7,8],[128183362264500000000,26,8,20,177],[9964804760000000,1,0],[9964804760000000,1,1],[9964804760000000,1,2],[9964804760000000,1,3],[9964804760000000,1,4],[9964804760000000,1,5],[9964804760000000,1,6],[9964804760000000,1,7],[9964804760000000,1,8]]⟩
def wire : List Int := (([9,1,-22082322222174,23,0,0,0,2572635569570,0,0,1,1,1,2571639089094,0,1,0,996480476,2,1,1,2571639089094,0,1,0,996480476,3,2,1,2570642608618,0,2,2,1992960952,1,1992960952,5,2,1,2570642608618,0,1,1,1992960952,7,3,1,2756281103600] ++ [0,2,5,-556915484946,3,-556915484946,15,4,1,2959443546038,0,1,7,-812649769752,23,4,1,4982402377,0,1,7,11005194804892,31,5,1,208144844815,0,2,23,-1015812212190,15,13756493506115,47,5,1,5762649257322,0,1,15,-14016028556420,63,6,1,3011350556099,0,2,47,16507792207338]) ++ ([31,-16819234267704,79,5,1,2752493575578,0,1,15,1034749852300,95,6,1,1194874355,0,2,79,16507792207338,31,1241699822760,111,6,1,5555699286862,0,2,79,-16819234267704,47,1241699822760,127,7,1,2804400585639,0,3,111,19259090908561,95,-19622439978988,63,1448649793220,191,7,1,1052965851019,0,1] ++ ([63,16674281057245,255,8,1,846015880559,0,2,191,1655599763680,127,15667077640640,303,6,1,4916633376763,0,1,47,5076095283354,319,7,1,2165334675540,0,2,303,19259090908561,63,5922111163913,367,7,1,4709683406303,0,2,303,1448649793220,111,5922111163913,383,8,1,1958384705080,0,3,367,22010389609784] ++ [319,1655599763680,127,6768127044472,447,8,1,206949970460,0,2,319,18632665762325,191,6768127044472,511,9,1,0,0,3,447,1862549734140,383,17625462345720,255,7614142925031])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511],23,511,-22082322222174,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2572635569570,0,14335936958627,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] [⟨1,2571639089094,0,14334940478151,[(0, 996480476)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,2571639089094,0,14334940478151,[(0, 996480476)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,2570642608618,0,14332947517199,[(2, 1992960952),(1, 1992960952)],[3,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2570642608618,0,14332947517199,[(1, 1992960952)],[5,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2756281103600,0,14889863002145,[(5, -556915484946),(3, -556915484946)],[7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2959443546038,0,18656973915558,[(7, -812649769752)],[15,31,47,63,79,95,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4982402377,0,3884668197253,[(7, 11005194804892)],[23,31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,208144844815,0,4900480409443,[(23, -1015812212190),(15, 13756493506115)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5762649257322,0,41237662566229,[(15, -14016028556420)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3011350556099,0,24729870358891,[(47, 16507792207338),(31, -16819234267704)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2752493575578,0,20166572794021,[(15, 1034749852300)],[79,95,111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1194874355,0,3658780586683,[(79, 16507792207338),(31, 1241699822760)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,5555699286862,0,42540311474232,[(79, -16819234267704),(47, 1241699822760)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2804400585639,0,23281220565671,[(111, 19259090908561),(95, -19622439978988),(63, 1448649793220)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1052965851019,0,8630676778612,[(63, 16674281057245)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,846015880559,0,7614142925031,[(191, 1655599763680),(127, 15667077640640)],[255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4916633376763,0,38540153017961,[(47, 5076095283354)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2165334675540,0,19281062109400,[(303, 19259090908561),(63, 5922111163913)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,4709683406303,0,39635851955504,[(303, 1448649793220),(111, 5922111163913)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1958384705080,0,17625462345720,[(367, 22010389609784),(319, 1655599763680),(127, 6768127044472)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,206949970460,0,1862549734140,[(319, 18632665762325),(191, 6768127044472)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 1862549734140),(383, 17625462345720),(255, 7614142925031)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(22, 99, 95476262218449),(21, 21, -13125797394795),(20, 45, -702627485439069),(19, 9, -283657705222248),(18, 12, -216894840091389),(17, 3, -97166493925530),(16, 33, -272296521448050),(15, 9, -80736089851554),(14, 24, -582470692844976),(13, 6, -226369827659856),(12, 9, -77286679597815),(11, 3, -67242444549432),(10, 9, -230804619366759),(9, 3, -112394779775592),(8, 6, -67017810606957),(7, 3, -34893160382400),(6, 3, -70346694106332),(5, 3, -67908744797076),(4, 1, -22079332780746),(3, 2, -44158665561492),(2, 1, -22081325741698),(1, 1, -22081325741698),(0, 1, -22082322222174)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,92,[]⟩]
def batchB001 : List Choice := [⟨2,73,[]⟩]
def batchB002 : List Choice := [⟨3,54,[]⟩]
def batchB003 : List Choice := [⟨5,54,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨15,10,[]⟩,⟨23,19,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R07766

namespace NOTTKernel.R07766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07766
