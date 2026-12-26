import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009855769069,[],[[25278008470320000,7,5,6],[25537203956570000,7,6,7],[254775978945700000,4,7,8],[11853594839275000000,32,8,200,1849,9245,3],[10950854520000000,1,0],[10950854520000000,1,1],[10950854520000000,1,2],[10950854520000000,1,3],[10950854520000000,1,4],[10950854520000000,1,5],[10950854520000000,1,6],[10950854520000000,1,7],[10950854520000000,1,8]]⟩
def wire : List Int := (([9,7,-18764307016565,20,0,0,0,2380574736919,0,0,1,1,0,2379479651467,0,1,0,1095085452,2,1,0,2379479651467,0,1,0,1095085452,3,2,1,2378384566015,0,2,2,2190170904,1,2190170904,5,2,1,2378384566015,0,1,1,2190170904,7,3,1,2377289480563] ++ [0,2,5,3285256356,3,3285256356,15,4,1,3196398512125,0,1,7,-3276436126248,31,5,1,3823588327203,0,1,15,-3135949075390,63,6,1,851884406863,0,1,31,17830223522040,95,6,1,3161846488786,0,1,31,3970451030502,127,7,1,190142568446,0,2,95,20801927442380,63,4632192868919]) ++ ([143,5,1,3015787120201,0,1,15,903056959620,159,6,1,3642976935279,0,2,143,-3763138890468,31,1083668351544,191,7,1,671273014939,0,2,159,20801927442380,63,1264279743468,223,7,1,2981235096862,0,2,159,4632192868919,95,1264279743468,255,8,1,9531176522,0,3,223,23773631362720,191,5293934707336] ++ [127,1444891135392,319,7,1,842353230341,0,1,63,66718235654,383,8,1,180611391924,0,2,319,5293934707336,127,76249412176,447,8,1,661741838417,0,2,319,1444891135392,191,76249412176,511,9,1,0,0,3,447,5955676545753,383,1625502527316,255,85780588698]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511],20,511,-18764307016565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2380574736919,0,17587273426123,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩] [⟨1,2379479651467,0,17586178340671,[(0, 1095085452)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2379479651467,0,17586178340671,[(0, 1095085452)],[2,3,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩] [⟨3,2378384566015,0,17583988169767,[(2, 2190170904),(1, 2190170904)],[3,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2378384566015,0,17583988169767,[(1, 2190170904)],[5,7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2377289480563,0,17580702913411,[(5, 3285256356),(3, 3285256356)],[7,15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3196398512125,0,20857139039659,[(7, -3276436126248)],[15,31,63,95,127,143,159,191,223,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3823588327203,0,23993088115049,[(15, -3135949075390)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,851884406863,0,6162864593009,[(31, 17830223522040)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨9,3161846488786,0,22332599166470,[(31, 3970451030502)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,190142568446,0,1530671724090,[(95, 20801927442380),(63, 4632192868919)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3015787120201,0,22418503847946,[(15, 903056959620)],[143,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3642976935279,0,26181642738414,[(143, -3763138890468),(31, 1083668351544)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,671273014939,0,5379715296034,[(159, 20801927442380),(63, 1264279743468)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2981235096862,0,23859411951418,[(159, 4632192868919),(95, 1264279743468)],[223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,9531176522,0,85780588698,[(223, 23773631362720),(191, 5293934707336),(127, 1444891135392)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,842353230341,0,6919437234652,[(63, 66718235654)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,180611391924,0,1625502527316,[(319, 5293934707336),(127, 76249412176)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,661741838417,0,5955676545753,[(319, 1444891135392),(191, 76249412176)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 5955676545753),(383, 1625502527316),(255, 85780588698)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(19, 45, 57852296461233),(18, 12, -57156036137988),(17, 9, -14796584889750),(16, 3, -21819539843391),(15, 24, 41648542065339),(14, 9, -178955139325737),(13, 9, -40357414410357),(12, 6, -146942123744688),(11, 3, -63393347011443),(10, 6, -9316345641423),(9, 3, -63599012024967),(8, 3, -22019694550353),(7, 3, -75510365116473),(6, 3, -66102517890303),(5, 3, -56273209511559),(4, 1, -18761021760209),(3, 2, -37522043520418),(2, 1, -18763211931113),(1, 1, -18763211931113),(0, 1, -18764307016565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10719

namespace NOTTKernel.R10719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10719
