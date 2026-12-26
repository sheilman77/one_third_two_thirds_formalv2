import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035663946488,[],[[338355155005900000,4,4,5],[32328968998820000,7,6,7],[169177577502950000000,25,7,20,173],[44579933110000000,1,0],[44579933110000000,1,1],[44579933110000000,1,2],[44579933110000000,1,3],[44579933110000000,1,4],[44579933110000000,1,5],[44579933110000000,1,6],[44579933110000000,1,7]]⟩
def wire : List Int := (([8,1,-26410396420207,23,0,0,0,3419215496544,0,0,1,1,1,3414757503233,0,1,0,4457993311,2,1,1,3414757503233,0,1,0,4457993311,3,2,1,3410299509922,0,2,2,8915986622,1,8915986622,5,2,1,3656622062767,0,1,1,-483729119068,7,3,1,4455700593922] ++ [0,2,5,-2397235593465,3,-3136203252000,11,3,1,3405841516611,0,1,3,13373979933,15,4,1,4697565153456,0,2,11,-5166894547380,7,-967458238136,21,3,1,22289966553,0,1,5,10902996288642,23,4,1,821368497708,0,2,21,-3196314124620,7,14537328384856,31,5,1,1063233057242,0,2]) ++ ([23,-1209322797670,15,18171660481070,47,5,1,7830336157360,0,1,15,-15663855019520,63,6,1,4196004061146,0,2,47,21805992577284,31,-18796626023424,111,6,1,3789444739702,0,1,47,24245348505948,127,7,1,155112643488,0,2,111,25440324673498,63,28286239923606,135,4,1,4300587950434,0,1,7,620450573952] ++ ([143,5,1,4542452509968,0,2,135,-1209322797670,15,775563217440,151,5,1,666255854220,0,2,135,18171660481070,23,775563217440,159,6,1,908120413754,0,3,151,-1451187357204,143,21805992577284,31,930675860928,175,6,1,7675223513872,0,2,143,-18796626023424,47,930675860928,191,7,1,4040891417658,0,3] ++ [175,25440324673498,159,-21929397027328,63,1085788504416,239,7,1,3634332096214,0,2,175,28286239923606,111,1085788504416,255,8,1,0,0,3,239,29074656769712,191,32327131341264,127,1240901147904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255],23,255,-26410396420207,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3419215496544,0,16748603288681,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] [⟨1,3414757503233,0,16744145295370,[(0, 4457993311)],[1,3,5,7,11,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3414757503233,0,20931233369894,[(0, 4457993311)],[2,3,7,11,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3410299509922,0,20922317383272,[(2, 8915986622),(1, 8915986622)],[3,7,11,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3656622062767,0,17227874414438,[(1, -483729119068)],[5,7,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4455700593922,0,24058520635272,[(5, -2397235593465),(3, -3136203252000)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3405841516611,0,23735280981776,[(3, 13373979933)],[11,15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4697565153456,0,28902175529156,[(11, -5166894547380),(7, -967458238136)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,22289966553,0,6324878125796,[(5, 10902996288642)],[21,23,31,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,821368497708,0,9521192250416,[(21, -3196314124620),(7, 14537328384856)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1063233057242,0,10730515048086,[(23, -1209322797670),(15, 18171660481070)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,7830336157360,0,50926574327350,[(15, -15663855019520)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4196004061146,0,29527141071510,[(47, 21805992577284),(31, -18796626023424)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,3789444739702,0,26681225821402,[(47, 24245348505948)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,155112643488,0,1240901147904,[(111, 25440324673498),(63, 28286239923606)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4300587950434,0,27118207437802,[(7, 620450573952)],[135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4542452509968,0,32203726891220,[(135, -1209322797670),(15, 775563217440)],[143,159,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,666255854220,0,8946546956732,[(135, 18171660481070),(23, 775563217440)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,908120413754,0,10397734313936,[(151, -1451187357204),(143, 21805992577284),(31, 930675860928)],[159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7675223513872,0,57360896693318,[(143, -18796626023424),(47, 930675860928)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4040891417658,0,32327131341264,[(175, 25440324673498),(159, -21929397027328),(63, 1085788504416)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,3634332096214,0,29074656769712,[(175, 28286239923606),(111, 1085788504416)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 29074656769712),(191, 32327131341264),(127, 1240901147904)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(22, 88, 307550960763332),(21, 18, -357293975888666),(20, 51, -1517443419427414),(19, 13, -618994689595937),(18, 24, -292992540526572),(17, 7, -92799123240502),(16, 8, -240598970361758),(15, 3, -86492002802121),(14, 19, -13316285990044),(13, 5, -111449347821687),(12, 14, -425075920466331),(11, 5, -232676090351427),(10, 9, -132260158790508),(9, 4, -63924354751351),(8, 1, -15986671257322),(7, 5, -154356815253827),(6, 2, -52767296920682),(5, 3, -88353354523977),(4, 1, -26889667545964),(3, 2, -52794044880548),(2, 1, -26405938426896),(1, 1, -26405938426896),(0, 1, -26410396420207)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,18,[]⟩,⟨7,8,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩]
def batchB007 : List Choice := [⟨21,26,[]⟩,⟨23,9,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨135,2,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07286

namespace NOTTKernel.R07286
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07286
