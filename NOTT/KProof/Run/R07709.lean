import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,23,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012680096517,[],[[16360960706100000,7,5,6],[250645305436900000,4,6,7],[26290270545210000,7,7,8],[161421191025000000000,26,8,20,177],[14088996130000000,1,0],[14088996130000000,1,1],[14088996130000000,1,2],[14088996130000000,1,3],[14088996130000000,1,4],[14088996130000000,1,5],[14088996130000000,1,6],[14088996130000000,1,7],[14088996130000000,1,8]]⟩
def wire : List Int := (([9,1,-26256510873305,30,0,0,0,3241103917014,0,0,1,1,1,3239695017401,0,1,0,1408899613,2,1,1,3239695017401,0,1,0,1408899613,3,2,1,3238286117788,0,2,2,2817799226,1,2817799226,5,2,1,3238286117788,0,1,1,2817799226,7,3,1,3236877218175] ++ ([0,2,5,4226698839,3,4226698839,15,4,1,3824589779271,0,1,7,-2350850244384,23,4,1,4071382775323,0,1,7,-3338022228592,31,5,1,4659095336419,0,2,23,-2938562805480,15,-4172527785740,47,5,1,1780433130698,0,1,15,10220783242865,63,6,1,2614938687846,0,2,47,-5007033342888] ++ [31,12264939891438,79,5,1,2770354113541,0,1,15,5271178328650,95,6,1,3604859670689,0,2,79,-5007033342888,31,6325413994380,111,6,1,726197464968,0,2,79,12264939891438,47,6325413994380,127,7,1,1560703022116,0,3,111,-5841538900036,95,14309096540011,63,7379649660110,151,5,1,3111485418799,0,1])) ++ (([23,4799486782620,159,6,1,3699197979895,0,2,151,-3526275366576,31,5759384139144,191,7,1,1655041331322,0,2,159,14309096540011,63,6719281495668,223,7,1,2644962314165,0,2,159,7379649660110,95,6719281495668,255,8,1,600805665592,0,3,223,16353253188584,191,8433885325840,127,7679178852192,279,5,1,3470577109731] ++ [0,1,23,3004028327960,287,6,1,4058289670827,0,2,279,-3526275366576,31,3604833993552,319,7,1,2014133022254,0,2,287,14309096540011,63,4205639659144,351,7,1,3004054005097,0,2,287,7379649660110,95,4205639659144,383,8,1,959897356524,0,3,351,16353253188584,319,8433885325840,127,4806445324736,407,6]) ++ ([1,2510679753207,0,2,279,5759384139144,151,3604833993552,415,7,1,3098392314303,0,3,407,-4113987927672,287,6719281495668,159,4205639659144,447,8,1,1054235665730,0,3,415,16353253188584,319,7679178852192,191,4806445324736,479,8,1,2044156648573,0,3,415,8433885325840,351,7679178852192,223,4806445324736,511,9,1,0] ++ [0,4,479,18397409837157,447,9488120991570,383,8639076208716,255,5407250990328])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511],30,511,-26256510873305,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3241103917014,0,21448691333023,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3239695017401,0,21447282433410,[(0, 1408899613)],[1,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] [⟨2,3239695017401,0,21447282433410,[(0, 1408899613)],[2,3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3238286117788,0,21444464634184,[(2, 2817799226),(1, 2817799226)],[3,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3238286117788,0,21444464634184,[(1, 2817799226)],[5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3236877218175,0,21440237935345,[(5, 4226698839),(3, 4226698839)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3824589779271,0,23791088179729,[(7, -2350850244384)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4071382775323,0,29423444272223,[(7, -3338022228592)],[23,31,63,95,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4659095336419,0,32731019394068,[(23, -2938562805480),(15, -4172527785740)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1780433130698,0,13570304936864,[(15, 10220783242865)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2614938687846,0,20466079502630,[(47, -5007033342888),(31, 12264939891438)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2770354113541,0,19509830833922,[(15, 5271178328650)],[79,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3604859670689,0,27395526382531,[(79, -5007033342888),(31, 6325413994380)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,726197464968,0,7244890942484,[(79, 12264939891438),(47, 6325413994380)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1560703022116,0,13086429842520,[(111, -5841538900036),(95, 14309096540011),(63, 7379649660110)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,3111485418799,0,24623957489603,[(23, 4799486782620)],[151,159,191,223,255,407,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3699197979895,0,28150232856179,[(151, -3526275366576),(31, 5759384139144)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1655041331322,0,13841136316168,[(159, 14309096540011),(63, 6719281495668)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,2644962314165,0,21760504178912,[(159, 7379649660110),(95, 6719281495668)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,600805665592,0,5407250990328,[(223, 16353253188584),(191, 8433885325840),(127, 7679178852192)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3470577109731,0,27486770391626,[(23, 3004028327960)],[279,287,319,351,383,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4058289670827,0,31382058074567,[(279, -3526275366576),(31, 3604833993552)],[287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2014133022254,0,17072961534556,[(287, 14309096540011),(63, 4205639659144)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3004054005097,0,24992329397300,[(287, 7379649660110),(95, 4205639659144)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,959897356524,0,8639076208716,[(351, 16353253188584),(319, 8433885325840),(127, 4806445324736)],[383,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨25,2510679753207,0,21727386252482,[(279, 5759384139144),(151, 3604833993552)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3098392314303,0,25841374180154,[(407, -4113987927672),(287, 6719281495668),(159, 4205639659144)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1054235665730,0,9488120991570,[(415, 16353253188584),(319, 7679178852192),(191, 4806445324736)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2044156648573,0,18397409837157,[(415, 8433885325840),(351, 7679178852192),(223, 4806445324736)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 18397409837157),(447, 9488120991570),(383, 8639076208716),(255, 5407250990328)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,279,287,319,351,383,407,415,447,479]⟩
def initial : Sparse.Cells := [(29, 240, 325736296512990),(28, 60, -901650013732800),(27, 60, -485883200938740),(26, 24, -563227660057764),(25, 6, -126013278495486),(24, 60, -476730240336585),(23, 18, -403256644723074),(22, 18, -290405652678972),(21, 9, -264584210313543),(20, 3, -79746154128777),(19, 60, -325911730145145),(18, 18, -362320191956826),(17, 18, -249469199912724),(16, 9, -246270534076011),(15, 3, -74359778764797),(14, 24, -344591123987835),(13, 6, -69346499948067),(12, 9, -242940038282817),(11, 3, -69983188174083),(10, 9, -192454068157824),(9, 3, -55134373431438),(8, 6, -195888234046350),(7, 3, -88758239112657),(6, 3, -85796723160033),(5, 3, -78744172426881),(4, 1, -26252284174466),(3, 2, -52504568348932),(2, 1, -26255101973692),(1, 1, -26255101973692),(0, 1, -26256510873305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07709

namespace NOTTKernel.R07709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,23,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07709
