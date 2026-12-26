import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079708615011,[],[[2435125045526000000000,5,7,8],[5000000000000000,28,5,7,3],[12824374772370000000,32,8,200,1849,9245,3],[88565127790000000,1,0],[88565127790000000,1,1],[88565127790000000,1,2],[88565127790000000,1,3],[88565127790000000,1,4],[88565127790000000,1,5],[88565127790000000,1,6],[88565127790000000,1,7],[88565127790000000,1,8]]⟩
def wire : List Int := (([9,7,-17396215755662,25,0,0,0,2644583569485,0,0,1,1,0,2635727056706,0,1,0,8856512779,2,1,0,2635727056706,0,1,0,8856512779,3,2,1,2626870543927,0,2,2,17713025558,1,17713025558,5,2,1,2626870543927,0,1,1,17713025558,7,3,1,2618014031148] ++ ([0,2,5,26569538337,3,26569538337,15,4,1,5044282563895,0,1,7,-9705074130988,23,4,1,2609157518369,0,1,7,35426051116,31,5,1,5035426051116,0,2,23,-12131342663735,15,44282563895,47,5,1,35426051116,0,1,15,25044282563895,63,6,1,26569538337,0,2,47,53139076674] ++ [31,30053139076674,79,5,1,5035426051116,0,1,15,44282563895,95,6,1,5026569538337,0,2,79,53139076674,31,53139076674,111,6,1,26569538337,0,2,79,30053139076674,47,53139076674,127,7,1,17713025558,0,3,111,61995589453,95,35061995589453,63,61995589453,143,5,1,5165175960064,0,1])) ++ ([15,-604466980845,159,6,1,5156319447285,0,2,143,53139076674,31,-725360377014,175,6,1,156319447285,0,2,143,30053139076674,47,-725360377014,191,7,1,147462934506,0,3,175,61995589453,159,35061995589453,63,-846253773183,207,6,1,5156319447285,0,2,143,53139076674,79,-725360377014,223,7,1,5147462934506] ++ ([0,3,207,61995589453,159,61995589453,95,-846253773183,239,7,1,147462934506,0,3,207,35061995589453,175,61995589453,111,-846253773183,255,8,1,138606421727,0,4,239,70852102232,223,40070852102232,191,70852102232,127,-967147169352,479,8,1,5008856512779,0,1,223,1108851373816,511,9,1,0,0,2] ++ [479,45079708615011,255,1247457795543])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511],25,511,-17396215755662,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2644583569485,0,15787792801899,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] [⟨1,2635727056706,0,15778936289120,[(0, 8856512779)],[1,3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩]) (HAppend.hAppend [⟨2,2635727056706,0,15778936289120,[(0, 8856512779)],[2,3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend [⟨3,2626870543927,0,15761223263562,[(2, 17713025558),(1, 17713025558)],[3,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2626870543927,0,15761223263562,[(1, 17713025558)],[5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2618014031148,0,15734653725225,[(5, 26569538337),(3, 26569538337)],[7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5044282563895,0,25439727856213,[(7, -9705074130988)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2609157518369,0,18264102628583,[(7, 35426051116)],[23,31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5035426051116,0,30395445292318,[(23, -12131342663735),(15, 44282563895)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,35426051116,0,395445292318,[(15, 25044282563895)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,26569538337,0,342306215644,[(47, 53139076674),(31, 30053139076674)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5035426051116,0,30395445292318,[(15, 44282563895)],[79,95,111,127,207,223,239,255,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5026569538337,0,35342306215644,[(79, 53139076674),(31, 53139076674)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,26569538337,0,342306215644,[(79, 30053139076674),(47, 53139076674)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,17713025558,0,280310626191,[(111, 61995589453),(95, 35061995589453),(63, 61995589453)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5165175960064,0,31433444563902,[(15, -604466980845)],[143,159,175,191,207,223,239,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5156319447285,0,36380305487228,[(143, 53139076674),(31, -725360377014)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,156319447285,0,1380305487228,[(143, 30053139076674),(47, -725360377014)],[175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,147462934506,0,1318309897775,[(175, 61995589453),(159, 35061995589453),(63, -846253773183)],[191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5156319447285,0,36380305487228,[(143, 53139076674),(79, -725360377014)],[207,223,239,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,5147462934506,0,41318309897775,[(207, 61995589453),(159, 61995589453),(95, -846253773183)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,147462934506,0,1318309897775,[(207, 35061995589453),(175, 61995589453),(111, -846253773183)],[239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,138606421727,0,1247457795543,[(239, 70852102232),(223, 40070852102232),(191, 70852102232),(127, -967147169352)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨23,5008856512779,0,45079708615011,[(223, 1108851373816)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 45079708615011),(255, 1247457795543)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,479]⟩
def initial : Sparse.Cells := [(24, 114, 977270018793750),(23, 24, -652401159835824),(22, 90, 435486970270440),(21, 18, 41989805394444),(20, 24, -679013592807408),(19, 6, -165986122011726),(18, 24, 55986407192592),(17, 6, -986122011726),(16, 9, -256479183017589),(15, 3, -82957853372463),(14, 24, 75059643807948),(13, 6, 3295624983558),(12, 9, -249861937661241),(11, 3, -81011604738243),(10, 9, 5138062338759),(9, 3, -6011604738243),(8, 6, -169328584613064),(7, 3, -51922951883616),(6, 3, -81144452429928),(5, 3, -52029230036964),(4, 1, -17369646217325),(3, 2, -34739292434650),(2, 1, -17387359242883),(1, 1, -17387359242883),(0, 1, -17396215755662)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,18,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10264

namespace NOTTKernel.R10264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10264
