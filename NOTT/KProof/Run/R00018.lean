import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003129512304,[],[[286286040435500000,0,0,1],[356372251971600000,0,1,2],[338500168627800000,0,2,3],[3560677401100000,0,3,4],[1533302010240000000,1,5],[5215853840000000,1,0],[5215853840000000,1,1],[5215853840000000,1,2],[5215853840000000,1,3],[5215853840000000,1,4]]⟩
def wire : List Int := (([6,3,-4425888615872,24,0,0,0,155938127944,0,0,1,1,1,155416542560,0,1,0,521585384,2,1,1,155416542560,0,1,0,2863381989739,3,2,1,154894957176,0,2,2,1043170768,1,1043170768,4,1,1,155416542560,0,1,0,3564244105100,5,2,1,154894957176] ++ ([0,2,4,1043170768,1,3564765690484,6,2,1,154894957176,0,2,4,2863903575123,2,1043170768,7,3,1,154373371792,0,3,6,1564756152,5,1564756152,3,1564756152,9,2,1,154894957176,0,1,1,3386044857046,11,3,1,154373371792,0,2,9,1564756152,3,3386566442430,13,3] ++ [1,154373371792,0,2,9,3565287275868,5,1564756152,15,4,1,153851786408,0,3,13,2086341536,11,2086341536,7,2086341536,17,2,1,154894957176,0,1,1,36649944779,19,3,1,154373371792,0,2,17,1564756152,3,37171530163,21,3,1,154373371792,0,2,17,3565287275868,5,37171530163])) ++ ([23,4,1,153851786408,0,3,21,2086341536,19,2086341536,7,37693115547,25,3,1,154373371792,0,2,17,3386566442430,9,1564756152,27,4,1,153851786408,0,3,25,2086341536,19,3387088027814,11,2086341536,29,4,1,153851786408,0,3,25,3565808861252,21,2086341536,13,2086341536,31,5] ++ ([1,153330201024,0,4,29,2607926920,27,2607926920,23,2607926920,15,2607926920,43,4,1,1043170768,0,1,11,613320804096,47,5,1,521585384,0,2,43,2607926920,15,766651005120,59,5,1,521585384,0,2,43,2607926920,27,766651005120,63,6,1,0,0,3,59,3129512304] ++ [47,3129512304,31,919981206144])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,43,47,59,63],24,63,-4425888615872,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,155938127944,0,774996371264,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,43,47,59,63]⟩] [⟨1,155416542560,0,774474785880,[(0, 521585384)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,43,47,59,63]⟩]) (HAppend.hAppend [⟨2,155416542560,0,774474785880,[(0, 2863381989739)],[2,3,6,7,11,15,19,23,27,31,43,47,59,63]⟩] (HAppend.hAppend [⟨3,154894957176,0,773431615112,[(2, 1043170768),(1, 1043170768)],[3,7,11,15,19,23,27,31,43,47,59,63]⟩] [⟨4,155416542560,0,774474785880,[(0, 3564244105100)],[4,5,6,7,13,15,21,23,29,31,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨5,154894957176,0,773431615112,[(4, 1043170768),(1, 3564765690484)],[5,7,13,15,21,23,29,31,47,63]⟩] [⟨6,154894957176,0,773431615112,[(4, 2863903575123),(2, 1043170768)],[6,7,15,23,31,47,63]⟩]) (HAppend.hAppend [⟨7,154373371792,0,771866858960,[(6, 1564756152),(5, 1564756152),(3, 1564756152)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,154894957176,0,620622999472,[(1, 3386044857046)],[9,11,13,15,25,27,29,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,154373371792,0,619058243320,[(9, 1564756152),(3, 3386566442430)],[11,15,27,31,43,47,59,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,154373371792,0,771866858960,[(9, 3565287275868),(5, 1564756152)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,153851786408,0,769780517424,[(13, 2086341536),(11, 2086341536),(7, 2086341536)],[15,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,154894957176,0,926240230752,[(1, 36649944779)],[17,19,21,23,25,27,29,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,154373371792,0,924675474600,[(17, 1564756152),(3, 37171530163)],[19,23,27,31,59,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,154373371792,0,924675474600,[(17, 3565287275868),(5, 37171530163)],[21,23,29,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,153851786408,0,922589133064,[(21, 2086341536),(19, 2086341536),(7, 37693115547)],[23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,154373371792,0,771866858960,[(17, 3386566442430),(9, 1564756152)],[25,27,29,31,59,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,153851786408,0,769780517424,[(25, 2086341536),(19, 3387088027814),(11, 2086341536)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,153851786408,0,922589133064,[(25, 3565808861252),(21, 2086341536),(13, 2086341536)],[29,31,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,153330201024,0,919981206144,[(29, 2607926920),(27, 2607926920),(23, 2607926920),(15, 2607926920)],[31,63]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,1043170768,0,5737439224,[(11, 613320804096)],[43,47,59,63]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,521585384,0,3129512304,[(43, 2607926920),(15, 766651005120)],[47,63]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,521585384,0,3129512304,[(43, 2607926920),(27, 766651005120)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,0,0,0,[(59, 3129512304),(47, 3129512304),(31, 919981206144)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,43,47,59]⟩
def initial : Sparse.Cells := [(23, 66, 20984495802076),(22, 11, 5313361685215),(21, 15, 4122896743417),(20, 3, 1589550564773),(19, 40, -25332378192220),(18, 8, 3441830216350),(17, 8, -2417220701278),(16, 2, -2039908060569),(15, 12, -19787015120536),(14, 3, -2470289429523),(13, 3, -10298596584316),(12, 1, -4388717085709),(11, 12, -6674289663556),(10, 3, 807891934722),(9, 3, -250411847515),(8, 1, -1039322173442),(7, 6, -7256805849195),(6, 2, 440795608986),(5, 2, -1721202680008),(4, 1, -861644510772),(3, 2, -5985787315085),(2, 1, -1562506626133),(1, 1, -4425367030488),(0, 1, -4425888615872)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,62,[28]⟩,⟨2,18,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨4,0,[]⟩,⟨5,4,[]⟩,⟨6,3,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,13,[]⟩,⟨19,6,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,1,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00018

namespace NOTTKernel.R00018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00018
