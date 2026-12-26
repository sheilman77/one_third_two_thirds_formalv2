import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044343923589,[],[[28379731892060000,7,4,5],[17236717076300000,3,6,7,6],[35584114555810000,7,7,8],[343124818445000000,6,8],[49271026210000000,1,0],[49271026210000000,1,1],[49271026210000000,1,2],[49271026210000000,1,3],[49271026210000000,1,4],[49271026210000000,1,5],[49271026210000000,1,6],[49271026210000000,1,7],[49271026210000000,1,8]]⟩
def wire : List Int := (([9,7,-33315043335557,28,0,0,0,3475592108035,0,0,1,1,0,3470665005414,0,1,0,4927102621,2,1,0,3470665005414,0,1,0,4927102621,3,2,1,4669287151232,0,2,2,-2397244291636,1,-2397244291636,5,2,1,3465737902793,0,1,1,9854205242,7,3,1,4664360048611] ++ ([0,2,5,-3595866437454,3,14781307863,15,4,1,5380841329049,0,1,7,-2865925121752,31,5,1,1832562801045,0,1,15,17741392640020,47,5,1,8213887415634,0,1,15,-14165230432925,63,6,1,4665608887630,0,2,47,21289671168024,31,-16998276519510,79,5,1,5187516908785,0,1,15,966622101320] ++ [95,6,1,1639238380781,0,2,79,21289671168024,31,1159946521584,111,6,1,8020562995370,0,2,79,-16998276519510,47,1159946521584,127,7,1,4472284467366,0,3,111,24837949696028,95,-19831322606095,63,1353270941848,191,7,1,390194332907,0,1,63,29927901883061,255,8,1,196869912643,0,2,191,1546595362112])) ++ ([127,34203316437784,259,3,1,4472417238589,0,1,3,590609737929,263,4,1,4467490135968,0,2,259,19708410484,7,787479650572,271,5,1,5183971416406,0,2,263,-3582406402190,15,984349563215,287,6,1,1635692888402,0,2,271,21289671168024,31,1181219475858,303,6,1,8017017502991,0,2,271,-16998276519510] ++ ([47,1181219475858,319,7,1,4468738974987,0,3,303,24837949696028,287,-19831322606095,63,1378089388501,335,6,1,4990646996142,0,2,271,1159946521584,79,1181219475858,351,7,1,1442368468138,0,3,335,24837949696028,287,1353270941848,95,1378089388501,367,7,1,7823693082727,0,3,335,-19831322606095,303,1353270941848,111,1378089388501] ++ [383,8,1,4275414554723,0,4,367,28386228224032,351,-22664368692680,319,1546595362112,127,1574959301144,447,8,1,193324420264,0,2,319,34203316437784,191,1574959301144,511,9,1,0,0,3,447,1739919782376,383,38478730992507,255,1771829213787])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447,511],28,511,-33315043335557,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3475592108035,0,27538886835748,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,3470665005414,0,27533959733127,[(0, 4927102621)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,3470665005414,0,28737508981566,[(0, 4927102621)],[2,3,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,4669287151232,0,31134753273202,[(2, -2397244291636),(1, -2397244291636)],[3,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3465737902793,0,27524105527885,[(1, 9854205242)],[5,7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4664360048611,0,31119971965339,[(5, -3595866437454),(3, 14781307863)],[7,15,31,47,63,79,95,111,127,191,255,263,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5380841329049,0,33985897087091,[(7, -2865925121752)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,1832562801045,0,16244504447071,[(15, 17741392640020)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,8213887415634,0,54532452134605,[(15, -14165230432925)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,4665608887630,0,33242780966581,[(47, 21289671168024),(31, -16998276519510)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,5187516908785,0,37433494213500,[(15, 966622101320)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1639238380781,0,16143823045476,[(79, 21289671168024),(31, 1159946521584)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,8020562995370,0,60813095347599,[(79, -16998276519510),(47, 1159946521584)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4472284467366,0,35975145651571,[(111, 24837949696028),(95, -19831322606095),(63, 1353270941848)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,390194332907,0,3314879083520,[(63, 29927901883061)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,196869912643,0,1771829213787,[(191, 1546595362112),(127, 34203316437784)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,4472417238589,0,33838886790383,[(3, 590609737929)],[259,263,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4467490135968,0,33819178379899,[(259, 19708410484),(7, 787479650572)],[263,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,5183971416406,0,37401584782089,[(263, -3582406402190),(15, 984349563215)],[271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1635692888402,0,16111913614065,[(271, 21289671168024),(31, 1181219475858)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8017017502991,0,60781185916188,[(271, -16998276519510),(47, 1181219475858)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4468738974987,0,35943236220160,[(303, 24837949696028),(287, -19831322606095),(63, 1378089388501)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4990646996142,0,40652311995855,[(271, 1159946521584),(79, 1181219475858)],[335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1442368468138,0,15814362299827,[(335, 24837949696028),(287, 1353270941848),(95, 1378089388501)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,7823693082727,0,66864959216539,[(335, -19831322606095),(303, 1353270941848),(111, 1378089388501)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4275414554723,0,38478730992507,[(367, 28386228224032),(351, -22664368692680),(319, 1546595362112),(127, 1574959301144)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,193324420264,0,1739919782376,[(319, 34203316437784),(191, 1574959301144)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 1739919782376),(383, 38478730992507),(255, 1771829213787)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,259,263,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(27, 160, 748829549912241),(26, 34, -7772566669872),(25, 102, -3261110611254438),(24, 28, -1524734200711257),(23, 28, -420765042387360),(22, 11, -409106943643911),(21, 28, -944327140072237),(20, 11, -599768285575398),(19, 11, -197744834856291),(18, 8, -307950978284295),(17, 5, -176112932699168),(16, 2, -70233501573286),(15, 24, -8799007130835),(14, 6, -30588042662451),(13, 18, -603150232521168),(12, 6, -320868939516237),(11, 6, -110285227234800),(10, 3, -113979195959862),(9, 6, -210155453960817),(8, 3, -159374753562597),(7, 3, -63654884343762),(6, 3, -116879062263822),(5, 3, -108281286898566),(4, 1, -33300262027694),(3, 2, -71414721049144),(2, 1, -33310116232936),(1, 1, -33310116232936),(0, 1, -33315043335557)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,5,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10586

namespace NOTTKernel.R10586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10586
