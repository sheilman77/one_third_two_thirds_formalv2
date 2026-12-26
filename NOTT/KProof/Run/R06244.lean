import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000692851000,[],[[476178810864200000,0,1,2],[78840582876500000,0,3,4],[409542880488300000,0,4,5],[354377257710000000,27,8688],[866063750000000,1,0],[866063750000000,1,1],[866063750000000,1,2],[866063750000000,1,3],[866063750000000,1,4],[866063750000000,1,5],[866063750000000,1,6],[866063750000000,1,7]]⟩
def wire : List Int := (([8,6,-6301634040948,21,0,0,0,355070108710,-2126263546260,0,1,1,0,354983502335,-2126263546260,1,0,86606375,2,1,1,354983502335,0,1,0,86606375,3,2,1,354896895960,0,2,2,173212750,1,173212750,5,2,1,354896895960,-2126263546260,1,1,4761961321392,7,3,1,354810289585] ++ [0,2,5,259819125,3,259819125,9,2,1,354896895960,-2126263546260,1,1,173212750,11,3,1,354810289585,0,2,9,259819125,3,259819125,13,3,1,354810289585,-2126263546260,2,9,4762047927767,5,259819125,15,4,1,354723683210,0,3,13,346425500,11,346425500,7,346425500,23,4]) ++ ([1,354723683210,0,1,7,788752254265,31,5,1,354637076835,0,2,23,433031875,15,433031875,39,4,1,354723683210,0,1,7,4095775230383,47,5,1,354637076835,0,2,39,433031875,15,4095861836758,55,5,1,354637076835,0,2,39,788838860640,23,433031875,63,6,1,354550470460] ++ ([0,3,55,519638250,47,519638250,31,519638250,95,6,1,354550470460,0,1,31,519638250,127,7,1,354463864085,0,2,95,606244625,63,606244625,183,6,1,173212750,0,1,55,2126783184510,191,7,1,86606375,0,2,183,606244625,63,2481247048595,255,8,1,0] ++ [0,2,191,692851000,127,2835710912680])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,183,191,255],21,255,-6301634040948,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,355070108710,-2126263546260,2483758633470,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,354983502335,-2126263546260,2483672027095,[(0, 86606375)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,354983502335,0,2483672027095,[(0, 86606375)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨3,354896895960,0,2483498814345,[(2, 173212750),(1, 173212750)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,354896895960,-2126263546260,2483498814345,[(1, 4761961321392)],[5,7,13,15,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,354810289585,0,2483238995220,[(5, 259819125),(3, 259819125)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,354896895960,-2126263546260,2483498814345,[(1, 173212750)],[9,11,13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,354810289585,0,2483238995220,[(9, 259819125),(3, 259819125)],[11,15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,354810289585,-2126263546260,2483238995220,[(9, 4762047927767),(5, 259819125)],[13,15,31,47,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,354723683210,0,2482892569720,[(13, 346425500),(11, 346425500),(7, 346425500)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,354723683210,0,2128515312010,[(7, 788752254265)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,354637076835,0,2482459537845,[(23, 433031875),(15, 433031875)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,354723683210,0,2482892569720,[(7, 4095775230383)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,354637076835,0,2482459537845,[(39, 433031875),(15, 4095861836758)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,354637076835,0,2128082280135,[(39, 788838860640),(23, 433031875)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,354550470460,0,2481939899595,[(55, 519638250),(47, 519638250),(31, 519638250)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,354550470460,0,2836317157305,[(31, 519638250)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,354463864085,0,2835710912680,[(95, 606244625),(63, 606244625)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,173212750,0,1299095625,[(55, 2126783184510)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,86606375,0,692851000,[(183, 606244625),(63, 2481247048595)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 692851000),(127, 2835710912680)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(20, 73, 5041285911256),(19, 34, 6632250083678),(18, 6, 1498987039645),(17, 39, -112207246700942),(16, 11, -47885598456940),(15, 28, -64345291784377),(14, 6, -11261712067415),(13, 11, -5206815110272),(12, 3, -1854229408303),(11, 11, -47891314477690),(10, 3, -11775298336657),(9, 8, -36120779491658),(8, 2, -7331179680632),(7, 3, -18903343208094),(6, 1, -8427637768083),(5, 3, -14141555099452),(4, 1, -3665849659441),(3, 2, -12602748443646),(2, 1, -6301547434573),(1, 1, -8427810980833),(0, 1, -8427897587208)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [114,115,126]
def batchB000 : List Choice := [⟨2,137,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,71,[57,66]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,19,[]⟩]
def batchB004 : List Choice := [⟨9,53,[50]⟩,⟨11,21,[]⟩,⟨13,13,[]⟩]
def batchB007 : List Choice := [⟨15,8,[]⟩,⟨23,11,[1]⟩,⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 16, 96604747492237123496531332778617791888296965810249288255934222825913625713406831549680630247785083660273990882611670777457301859262846320764929485002876908247094753024467689254018880576048088540438526782465329219422990774585367605843850466696201863858996021155529670430196723491810076685177296426478501752919399311485210061779176010024828953471819789701716514447052020949417304967562155554979379936777947962923274483814305591760948169293790948359188159391895813349112769343500980550567542555497290626487511431102708460810924722529166967091220)] 13 691706404716096556894503582570278815799298)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 9, 2655542543217862398696128478088297867726213161363930045487270228501324716942933489505543719630491881132008483391003605103321830782058501242899581946234548113100478545295921602350395713191543343919399534459545126806853191057765096962451520845671760910038781136507210237920970647902053690198165279704510484)] 4 816173840395),(Sparse.frame 127 [(2251799813685248, 16, 96604747492237123496531332778617791888296965810249288255934222825913625713406831549680630247785083660273990882611670777457301859262846320764929485002876908247094753024467689254018880576048088540438526782465329219422990774585367605843850466696201863858996021155529670430196723491810076685177296426478501752919399311485210061779176010024828953471819789701716514447052020949417304967562155554979379936777947962923274483814305591760948169293790948359188159391895813349112769343500980550567542555497290626487511431102708460810924722529166967091220)] 9 39318956891980665028228462607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 137 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 41 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06244

namespace NOTTKernel.R06244
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06244
