import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022903482249,[],[[41766270789880000,7,6,7],[1703750849214000000000,5,7,8],[823372921012000,28,5,7,3],[16481245753930000000,32,8,200,1849,9245,3],[25448313610000000,1,0],[25448313610000000,1,1],[25448313610000000,1,2],[25448313610000000,1,3],[25448313610000000,1,4],[25448313610000000,1,5],[25448313610000000,1,6],[25448313610000000,1,7],[25448313610000000,1,8]]⟩
def wire : List Int := (([9,7,-28104471556766,19,0,0,0,3319152633034,0,0,1,1,0,3316607801673,0,1,0,2544831361,2,1,0,3316607801673,0,1,0,2544831361,3,2,1,3314062970312,0,2,2,5089662722,1,5089662722,5,2,1,3314062970312,0,1,1,5089662722,7,3,1,3311518138951] ++ [0,2,5,7634494083,3,7634494083,15,4,1,3308973307590,0,1,7,10179325444,31,5,1,6048279985926,0,1,15,-13696533391680,39,4,1,2485600386578,0,1,7,3303671009492,47,5,1,2483055555217,0,2,39,12724156805,15,4129588761865,63,6,1,5222362233553,0,2,47,-16435840070016]) ++ ([31,4955506514238,95,6,1,831007415095,0,1,31,31303635424986,127,7,1,5089662722,0,2,95,5781424266611,63,36520907995817,159,6,1,7638233456137,0,1,31,-9539720821266,191,7,1,6812315703764,0,2,159,5781424266611,63,-11129674291477,223,7,1,2420960885306,0,2,159,36520907995817,95,-11129674291477] ++ [255,8,1,1595043132933,0,3,223,6607342018984,191,41738180566648,127,-12719627761688,479,8,1,825917752373,0,1,223,12760345063464,511,9,1,0,0,2,479,7433259771357,255,14355388196397]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,479,511],19,511,-28104471556766,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3319152633034,0,25049735048236,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩] [⟨1,3316607801673,0,25047190216875,[(0, 2544831361)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,3316607801673,0,25047190216875,[(0, 2544831361)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩] [⟨3,3314062970312,0,25042100554153,[(2, 5089662722),(1, 5089662722)],[3,7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3314062970312,0,25042100554153,[(1, 5089662722)],[5,7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3311518138951,0,25034466060070,[(5, 7634494083),(3, 7634494083)],[7,15,31,39,47,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3308973307590,0,25024286734626,[(7, 10179325444)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6048279985926,0,38720820126306,[(15, -13696533391680)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2485600386578,0,21733552517315,[(7, 3303671009492)],[39,47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2483055555217,0,21720828360510,[(39, 12724156805),(15, 4129588761865)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5222362233553,0,38156668430526,[(47, -16435840070016),(31, 4955506514238)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,831007415095,0,7417184701320,[(31, 31303635424986)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5089662722,0,1635760434709,[(95, 5781424266611),(63, 36520907995817)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,7638233456137,0,56714512830638,[(31, -9539720821266)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6812315703764,0,56093568763045,[(159, 5781424266611),(63, -11129674291477)],[191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,2420960885306,0,20193604834821,[(159, 36520907995817),(95, -11129674291477)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1595043132933,0,14355388196397,[(223, 6607342018984),(191, 41738180566648),(127, -12719627761688)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨17,825917752373,0,7433259771357,[(223, 12760345063464)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(479, 7433259771357),(255, 14355388196397)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(18, 36, 88678390980114),(17, 6, -32625824504052),(16, 30, -353956989035886),(15, 6, -109187894884836),(14, 12, -592010544624438),(13, 3, -153945832368306),(12, 12, -40625235300036),(11, 3, -31415763629550),(10, 9, -355241916432672),(9, 6, -146166725650782),(8, 3, -74356594677324),(7, 3, -125326669904508),(6, 3, -84237069729468),(5, 3, -84267607705800),(4, 1, -28096837062683),(3, 2, -56193674125366),(2, 1, -28101926725405),(1, 1, -28101926725405),(0, 1, -28104471556766)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10542

namespace NOTTKernel.R10542
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10542
