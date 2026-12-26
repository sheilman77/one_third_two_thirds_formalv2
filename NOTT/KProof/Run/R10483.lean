import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057860427932,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[6154035508784000000,32,8,500,4721,9442,3],[64289364370000000,1,0],[64289364370000000,1,1],[64289364370000000,1,2],[64289364370000000,1,3],[64289364370000000,1,4],[64289364370000000,1,5],[64289364370000000,1,6],[64289364370000000,1,7],[64289364370000000,1,8]]⟩
def wire : List Int := (([9,7,-25191974038838,23,0,0,0,3134878182323,0,0,1,1,0,3128449245886,0,1,0,6428936437,2,1,0,3128449245886,0,1,0,6428936437,3,2,1,3122020309449,0,2,2,12857872874,1,12857872874,5,2,1,3122020309449,0,1,1,12857872874,7,3,1,3880384135867] ++ [0,2,5,-2275091479254,3,-2275091479254,15,4,1,3873955199430,0,1,7,25715745748,23,4,1,3873955199430,0,1,7,25715745748,31,5,1,3867526262993,0,2,23,32144682185,15,32144682185,47,5,1,3867526262993,0,1,15,32144682185,63,6,1,4817011800848,0,2,47,-5696913227130]) ++ ([31,-5696913227130,127,7,1,8703898905,0,1,63,33658155313601,191,7,1,4814736838380,0,1,63,15924737276,255,8,1,6428936437,0,2,191,38466463215544,127,18199699744,263,4,1,3873955199430,0,1,7,25715745748,271,5,1,3867526262993,0,2,263,32144682185,15,32144682185,279,5] ++ ([1,3867526262993,0,2,263,32144682185,23,32144682185,287,6,1,3861097326556,0,3,279,38573618622,271,38573618622,31,38573618622,303,6,1,3861097326556,0,2,271,38573618622,47,38573618622,319,7,1,4810582864411,0,3,303,-6646398764985,287,-6646398764985,63,45002555059,383,8,1,2274962468,0,2] ++ [319,38466463215544,127,51431491496,447,8,1,4808307901943,0,2,319,18199699744,191,51431491496,511,9,1,0,0,3,447,43274771117487,383,20474662212,255,57860427933])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511],23,511,-25191974038838,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3134878182323,0,25835203998169,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] [⟨1,3128449245886,0,25828775061732,[(0, 6428936437)],[1,3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3128449245886,0,25828775061732,[(0, 6428936437)],[2,3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,3122020309449,0,25815917188858,[(2, 12857872874),(1, 12857872874)],[3,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3122020309449,0,25815917188858,[(1, 12857872874)],[5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3880384135867,0,28091008668112,[(5, -2275091479254),(3, -2275091479254)],[7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3873955199430,0,28065292922364,[(7, 25715745748)],[15,31,47,63,127,191,255,271,287,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3873955199430,0,28065292922364,[(7, 25715745748)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,3867526262993,0,28033148240179,[(23, 32144682185),(15, 32144682185)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3867526262993,0,28033148240179,[(15, 32144682185)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4817011800848,0,33730061467309,[(47, -5696913227130),(31, -5696913227130)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,8703898905,0,71906153708,[(63, 33658155313601)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4814736838380,0,38524323643477,[(63, 15924737276)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,6428936437,0,57860427933,[(191, 38466463215544),(127, 18199699744)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3873955199430,0,31911257413578,[(7, 25715745748)],[263,271,279,287,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3867526262993,0,31879112731393,[(263, 32144682185),(15, 32144682185)],[271,287,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3867526262993,0,31879112731393,[(263, 32144682185),(23, 32144682185)],[279,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3861097326556,0,31840539112771,[(279, 38573618622),(271, 38573618622),(31, 38573618622)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3861097326556,0,31840539112771,[(271, 38573618622),(47, 38573618622)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4810582864411,0,38486937877756,[(303, -6646398764985),(287, -6646398764985),(63, 45002555059)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨20,2274962468,0,20474662212,[(319, 38466463215544),(127, 51431491496)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,4808307901943,0,43274771117487,[(319, 18199699744),(191, 51431491496)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 43274771117487),(383, 20474662212),(255, 57860427933)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,263,271,279,287,303,319,383,447]⟩
def initial : Sparse.Cells := [(22, 108, 666439586230779),(21, 45, -1511835621433038),(20, 45, 175081940322687),(19, 36, -1215315533110968),(18, 9, -246162101960034),(17, 18, -492324203920068),(16, 6, -164339509685088),(15, 6, -164339509685088),(14, 3, -82266188889099),(13, 18, 53865719551881),(12, 9, -297638160936318),(11, 9, 5141914250607),(10, 9, -297781483571802),(9, 3, -82169754842544),(8, 6, -164339509685088),(7, 3, -82266188889099),(6, 3, -82266188889099),(5, 3, -82343336126343),(4, 1, -25172687229527),(3, 2, -50345374459054),(2, 1, -25185545102401),(1, 1, -25185545102401),(0, 1, -25191974038838)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10483

namespace NOTTKernel.R10483
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10483
