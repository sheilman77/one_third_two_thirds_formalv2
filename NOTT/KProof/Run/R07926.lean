import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042526306566,[],[[23660844268170000,7,6,7],[31500239852320000,7,7,8],[1333867602719000,13,5,7,8],[31500239852320000000,25,8,100,943],[47251451740000000,1,0],[47251451740000000,1,1],[47251451740000000,1,2],[47251451740000000,1,3],[47251451740000000,1,4],[47251451740000000,1,5],[47251451740000000,1,6],[47251451740000000,1,7],[47251451740000000,1,8]]⟩
def wire : List Int := (([9,1,-25005006260148,28,0,0,0,3192550291796,0,0,1,1,1,3187825146622,0,1,0,4725145174,2,1,1,3187825146622,0,1,0,4725145174,3,2,1,3966038462978,0,2,2,-1556426632712,1,-1556426632712,5,2,1,3183100001448,0,1,1,9450290348,7,3,1,3961313317804] ++ ([0,2,5,-2334639949068,3,14175435522,15,4,1,3956588172630,0,1,7,18900580696,31,5,1,4539953311742,0,1,15,-2916825695560,47,5,1,2617995424737,0,1,15,6692963739465,63,6,1,3201360563849,0,2,47,-3500190834672,31,8031556487358,95,6,1,1581053455466,0,1,31,17753399137656] ++ [127,7,1,242460707573,0,2,95,9370149235251,63,20712298993932,159,6,1,4302217749343,0,1,31,1426413374394,191,7,1,2963625001450,0,2,159,9370149235251,63,1664148936793,223,7,1,1343317893067,0,2,159,20712298993932,95,1664148936793,255,8,1,4725145174,0,3,223,10708741983144,191,23671198850208])) ++ ([127,1901884499192,259,3,1,3961313317804,0,1,3,14175435522,263,4,1,3956588172630,0,2,259,18900580696,7,18900580696,271,5,1,3951863027456,0,2,263,23625725870,15,23625725870,287,6,1,4535228166568,0,2,271,-3500190834672,31,28350871044,303,6,1,2613270279563,0,2,271,8031556487358] ++ ([47,28350871044,319,7,1,3196635418675,0,3,303,-4083555973784,287,9370149235251,63,33076016218,351,7,1,1576328310292,0,2,287,20712298993932,95,33076016218,383,8,1,237735562399,0,3,351,10708741983144,319,23671198850208,127,37801161392,415,7,1,4297492604169,0,2,287,1664148936793,159,33076016218,447,8] ++ [1,2958899856276,0,3,415,10708741983144,319,1901884499192,191,37801161392,479,8,1,1338592747893,0,3,415,23671198850208,351,1901884499192,223,37801161392,511,9,1,0,0,4,479,12047334731037,447,26630098706484,383,2139620061591,255,42526306566])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511],28,511,-25005006260148,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3192550291796,0,23547918771633,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3187825146622,0,23543193626459,[(0, 4725145174)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3187825146622,0,24326132087989,[(0, 4725145174)],[2,3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3966038462978,0,25882558720701,[(2, -1556426632712),(1, -1556426632712)],[3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3183100001448,0,23533743336111,[(1, 9450290348)],[5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3961313317804,0,25868383285179,[(5, -2334639949068),(3, 14175435522)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3956588172630,0,25849482704483,[(7, 18900580696)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4539953311742,0,29067959178665,[(15, -2916825695560)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2617995424737,0,19156518965018,[(15, 6692963739465)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3201360563849,0,22656709799690,[(47, -3500190834672),(31, 8031556487358)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,1581053455466,0,11314560041009,[(31, 17753399137656)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,242460707573,0,1944410805758,[(95, 9370149235251),(63, 20712298993932)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4302217749343,0,31463567283642,[(31, 1426413374394)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2963625001450,0,23713725156774,[(159, 9370149235251),(63, 1664148936793)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1343317893067,0,10751268289710,[(159, 20712298993932),(95, 1664148936793)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,4725145174,0,42526306566,[(223, 10708741983144),(191, 23671198850208),(127, 1901884499192)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3961313317804,0,29801345731939,[(3, 14175435522)],[259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,3956588172630,0,29782445151243,[(259, 18900580696),(7, 18900580696)],[263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3951863027456,0,29758819425373,[(263, 23625725870),(15, 23625725870)],[271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4535228166568,0,33560661038667,[(271, -3500190834672),(31, 28350871044)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2613270279563,0,21727262938015,[(271, 8031556487358),(47, 28350871044)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3196635418675,0,25810818911799,[(303, -4083555973784),(287, 9370149235251),(63, 33076016218)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,1576328310292,0,12848362044735,[(287, 20712298993932),(95, 33076016218)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,237735562399,0,2139620061591,[(351, 10708741983144),(319, 23671198850208),(127, 37801161392)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4297492604169,0,35718533581245,[(287, 1664148936793),(159, 33076016218)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2958899856276,0,26630098706484,[(415, 10708741983144),(319, 1901884499192),(191, 37801161392)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1338592747893,0,12047334731037,[(415, 23671198850208),(351, 1901884499192),(223, 37801161392)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 12047334731037),(447, 26630098706484),(383, 2139620061591),(255, 42526306566)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 160, 730462934235865),(26, 34, -230793086460150),(25, 51, -993530682278592),(24, 14, -397006914040757),(23, 51, 37790585100791),(22, 14, -138496306122442),(21, 28, -617524246916739),(20, 11, -209503362893387),(19, 11, -330586709774702),(18, 8, -213565924967844),(17, 5, -133401097118870),(16, 2, -53085064624328),(15, 24, 39110448489149),(14, 6, -53539840156903),(13, 9, -182514885515016),(12, 3, -84825070619432),(11, 9, -19245027882396),(10, 3, -35844113329646),(9, 6, -135785156222095),(8, 3, -60274942437539),(7, 3, -89104310742614),(6, 3, -80353833655934),(5, 3, -80410535398022),(4, 1, -24990830824626),(3, 2, -53113415495372),(2, 1, -25000281114974),(1, 1, -25000281114974),(0, 1, -25005006260148)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07926

namespace NOTTKernel.R07926
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07926
