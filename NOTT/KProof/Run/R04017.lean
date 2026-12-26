import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,15,175],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10079703579466,[],[[50000000000000000,7,6,7],[26951068741760000000,1,8],[2313749079098000000000,5,7,8],[88559532740000000,1,0],[88559532740000000,1,1],[88559532740000000,1,2],[88559532740000000,1,3],[88559532740000000,1,4],[88559532740000000,1,5],[88559532740000000,1,6],[88559532740000000,1,7]]⟩
def wire : List Int := (([9,2,-26670724316029,30,0,0,0,2765954500368,0,0,1,1,0,2757098547094,0,1,0,8855953274,2,1,1,2757098547094,0,1,0,8855953274,3,2,1,2748242593820,0,2,2,17711906548,1,17711906548,5,2,1,2748242593820,0,1,1,17711906548,7,3,1,2739386640546] ++ ([0,2,5,26567859822,3,26567859822,9,2,1,2748242593820,0,1,1,17711906548,11,3,1,2739386640546,0,2,9,26567859822,3,26567859822,13,3,1,2739386640546,0,2,9,26567859822,5,26567859822,15,4,1,6287029766370,0,3,13,-14190572503296,11,-14190572503296,7,-14190572503296,23,4] ++ [1,2730530687272,0,1,7,35423813096,31,5,1,6278173813096,0,2,23,-17738215629120,15,44279766370,34,2,1,2748242593820,0,1,2,17711906548,35,3,1,2739386640546,0,2,34,26567859822,3,26567859822,39,4,1,2730530687272,0,2,35,35423813096,7,35423813096,43,4,1,2730530687272])) ++ (([0,2,35,35423813096,11,35423813096,47,5,1,6278173813096,0,3,43,-17738215629120,39,-17738215629120,15,44279766370,55,5,1,2721674733998,0,2,39,44279766370,23,44279766370,63,6,1,6269317859822,0,3,55,-21285858754944,47,53135719644,31,53135719644,95,6,1,26567859822,0,1,31,37509635719644] ++ [127,7,1,17711906548,0,2,95,61991672918,63,43761241672918,143,5,1,6650675654900,0,1,15,-1818229442650,159,6,1,6641819701626,0,2,143,53135719644,31,-2181875331180,175,6,1,6641819701626,0,2,143,53135719644,47,-2181875331180,191,7,1,6632963748352,0,3,175,61991672918,159,61991672918]) ++ ([63,-2545521219710,223,7,1,390213748352,0,2,159,43761241672918,95,-2545521219710,255,8,1,381357795078,0,3,223,70847626192,191,50012847626192,127,-2909167108240,431,7,1,6260461906548,0,1,175,2669504565546,447,8,1,6251605953274,0,2,431,70847626192,191,3050862360624,511,9,1,0,0,2] ++ [447,56264453579466,255,3432220155702])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511],30,511,-26670724316029,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2765954500368,0,20445024343644,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2757098547094,0,20436168390370,[(0, 8855953274)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2757098547094,0,20436168390370,[(0, 8855953274)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,2748242593820,0,20418456483822,[(2, 17711906548),(1, 17711906548)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2748242593820,0,20418456483822,[(1, 17711906548)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2739386640546,0,20391888624000,[(5, 26567859822),(3, 26567859822)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2748242593820,0,23974955562920,[(1, 17711906548)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2739386640546,0,23948387703098,[(9, 26567859822),(3, 26567859822)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2739386640546,0,23948387703098,[(9, 26567859822),(5, 26567859822)],[13,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6287029766370,0,38138960206394,[(13, -14190572503296),(11, -14190572503296),(7, -14190572503296)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2730530687272,0,20356464810904,[(7, 35423813096)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6278173813096,0,38094680440024,[(23, -17738215629120),(15, 44279766370)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,2748242593820,0,23104707404724,[(2, 17711906548)],[34,35,39,43,47,55,63,127,175,191,255,431,447,511]⟩] [⟨13,2739386640546,0,23078139544902,[(34, 26567859822),(3, 26567859822)],[35,39,43,47,55,63,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2730530687272,0,23042715731806,[(35, 35423813096),(7, 35423813096)],[39,47,55,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2730530687272,0,26599214810904,[(35, 35423813096),(11, 35423813096)],[43,47,63,127,175,191,255,431,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6278173813096,0,44337430440024,[(43, -17738215629120),(39, -17738215629120),(15, 44279766370)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2721674733998,0,22998435965436,[(39, 44279766370),(23, 44279766370)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,6269317859822,0,44284294720380,[(55, -21285858754944),(47, 53135719644),(31, 53135719644)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,26567859822,0,585044720380,[(31, 37509635719644)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,17711906548,0,523053047462,[(95, 61991672918),(63, 43761241672918)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6650675654900,0,47317445174456,[(15, -1818229442650)],[143,159,175,191,223,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6641819701626,0,47264309454812,[(143, 53135719644),(31, -2181875331180)],[159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6641819701626,0,53507059454812,[(143, 53135719644),(47, -2181875331180)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6632963748352,0,53445067781894,[(175, 61991672918),(159, 61991672918),(63, -2545521219710)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,390213748352,0,3503067781894,[(159, 43761241672918),(95, -2545521219710)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,381357795078,0,3432220155702,[(223, 70847626192),(191, 50012847626192),(127, -2909167108240)],[255,511]⟩] (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨27,6260461906548,0,56335301205658,[(175, 2669504565546)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6251605953274,0,56264453579466,[(431, 70847626192),(191, 3050862360624)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 56264453579466),(255, 3432220155702)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(29, 283, 2423006297356591),(28, 115, -4810563828344391),(27, 28, -1167433032985204),(26, 168, 186544977904456),(25, 30, -66662199747190),(24, 87, -3910539554266851),(23, 28, -1242179160820492),(22, 19, -823658859128191),(21, 8, -341011124338648),(20, 51, -41128917825727),(19, 11, -46466198987631),(18, 40, -1745794294156914),(17, 9, -238840965152271),(16, 20, -857955615615396),(15, 6, -159492988699734),(14, 6, -159492988699734),(13, 3, -79852765789155),(12, 1, -26644156456207),(11, 11, -459072191903715),(10, 3, -79746494349867),(9, 8, -326465288797448),(8, 2, -53235177192770),(7, 3, -79852765789155),(6, 1, -26644156456207),(5, 3, -79852765789155),(4, 1, -26644156456207),(3, 2, -53288312912414),(2, 1, -26661868362755),(1, 1, -26661868362755),(0, 1, -26670724316029)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,7,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,9,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩]
def batchB022 : List Choice := [⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB022)⟩
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB022)
end NOTTKernel.R04017

namespace NOTTKernel.R04017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,15,175],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04017
