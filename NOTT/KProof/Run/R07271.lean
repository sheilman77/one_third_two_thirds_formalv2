import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017230830930,[],[[135826278910400000,4,6,7],[40155100000200000,7,7,8],[231311360543800000000,26,8,20,177],[19145367700000000,1,0],[19145367700000000,1,1],[19145367700000000,1,2],[19145367700000000,1,3],[19145367700000000,1,4],[19145367700000000,1,5],[19145367700000000,1,6],[19145367700000000,1,7],[19145367700000000,1,8]]⟩
def wire : List Int := (([9,1,-39185703355796,25,0,0,0,4643458041804,0,0,1,1,1,4641543505034,0,1,0,1914536770,2,1,1,4641543505034,0,1,0,1914536770,3,2,1,4639628968264,0,2,2,3829073540,1,3829073540,5,2,1,4639628968264,0,1,1,3829073540,7,3,1,4637714431494] ++ [0,2,5,5743610310,3,5743610310,11,3,1,4637714431494,0,1,3,5743610310,15,4,1,4635799894724,0,2,11,7658147080,7,7658147080,21,3,1,5635769441999,0,1,5,-2988421421205,23,4,1,5633854905229,0,2,21,7658147080,7,-3984561894940,31,5,1,5730821899506,0,2]) ++ ([23,-484834971385,15,-5475110023910,47,5,1,4633885357954,0,1,15,9572683850,63,6,1,5827788893783,0,2,47,-7163421214974,31,-581801965662,95,6,1,4271763042586,0,1,31,8754353141520,127,7,1,4368730036863,0,2,95,-678768959939,63,10213411998440,191,7,1,2071690604546,0,1,63,26292688024659] ++ ([255,8,1,612631747626,0,2,191,11672470855360,127,30048786313896,277,4,1,5023137694373,0,1,21,2450526990504,279,5,1,5021223157603,0,2,277,9572683850,23,3063158738130,287,6,1,5118190151880,0,2,279,-581801965662,31,3675790485756,319,7,1,5215157146157,0,2,287,-678768959939,63,4288422233382] ++ [351,7,1,3659131294960,0,2,287,10213411998440,95,4288422233382,383,8,1,3756098289237,0,3,351,-775735954216,319,11672470855360,127,4901053981008,447,8,1,1459058856920,0,2,319,30048786313896,191,4901053981008,511,9,1,0,0,3,447,13131529712280,383,33804884603133,255,5513685728634])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447,511],25,511,-39185703355796,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4643458041804,0,36344141445229,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] [⟨1,4641543505034,0,36342226908459,[(0, 1914536770)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4641543505034,0,36342226908459,[(0, 1914536770)],[2,3,7,11,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4639628968264,0,36338397834919,[(2, 3829073540),(1, 3829073540)],[3,7,11,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4639628968264,0,36338397834919,[(1, 3829073540)],[5,7,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4637714431494,0,36332654224609,[(5, 5743610310),(3, 5743610310)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4637714431494,0,36332654224609,[(3, 5743610310)],[11,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4635799894724,0,36324996077529,[(11, 7658147080),(7, 7658147080)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5635769441999,0,42419865818686,[(5, -2988421421205)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5633854905229,0,42412207671606,[(21, 7658147080),(7, -3984561894940)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5730821899506,0,42897042642991,[(23, -484834971385),(15, -5475110023910)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4633885357954,0,36315423393679,[(15, 9572683850)],[47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5827788893783,0,43478844608653,[(47, -7163421214974),(31, -581801965662)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4271763042586,0,34883703082591,[(31, 8754353141520)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,4368730036863,0,35562472042530,[(95, -678768959939),(63, 10213411998440)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2071690604546,0,17186156583994,[(63, 26292688024659)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,612631747626,0,5513685728634,[(191, 11672470855360),(127, 30048786313896)],[255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,5023137694373,0,41929317784425,[(21, 2450526990504)],[277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,5021223157603,0,41919745100575,[(277, 9572683850),(23, 3063158738130)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5118190151880,0,42501547066237,[(279, -581801965662),(31, 3675790485756)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,5215157146157,0,43180316026176,[(287, -678768959939),(63, 4288422233382)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3659131294960,0,33029148648917,[(287, 10213411998440),(95, 4288422233382)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,3756098289237,0,33804884603133,[(351, -775735954216),(319, 11672470855360),(127, 4901053981008)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,1459058856920,0,13131529712280,[(319, 30048786313896),(191, 4901053981008)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 13131529712280),(383, 33804884603133),(255, 5513685728634)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,277,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 153, 283090239007574),(23, 42, -504336760150357),(22, 74, -2243936704760689),(21, 23, -702116326865062),(20, 28, -1148792177676196),(19, 14, -565704336161811),(18, 5, -199092703649776),(17, 1, -39717854176187),(16, 37, -225728376588440),(15, 14, -265525354997361),(14, 23, -814739698785727),(13, 9, -317995558781849),(12, 14, -633622987342587),(11, 5, -195784926521230),(10, 9, -396784737055529),(9, 4, -171637057109959),(8, 1, -42168381166691),(7, 5, -195832789940480),(6, 2, -78348432270352),(5, 3, -117522648405528),(4, 1, -39179959745486),(3, 2, -78359919490972),(2, 1, -39183788819026),(1, 1, -39183788819026),(0, 1, -39185703355796)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07271

namespace NOTTKernel.R07271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07271
