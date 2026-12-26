import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10084348961866,[],[[50000000000000000,7,6,7],[2079302008437000000000,5,7,8],[29206979915630000000,32,8,100,997,9970,5],[93721068740000000,1,0],[93721068740000000,1,1],[93721068740000000,1,2],[93721068740000000,1,3],[93721068740000000,1,4],[93721068740000000,1,5],[93721068740000000,1,6],[93721068740000000,1,7],[93721068740000000,1,8]]⟩
def wire : List Int := (([9,7,-27990068383436,27,0,0,0,3005046953429,0,0,1,1,0,2995674846555,0,1,0,9372106874,2,1,0,2995674846555,0,1,0,9372106874,3,2,1,2986302739681,0,2,2,18744213748,1,18744213748,5,2,1,2986302739681,0,1,1,18744213748,7,3,1,2976930632807] ++ ([0,2,5,28116320622,3,28116320622,11,3,1,2976930632807,0,1,3,28116320622,15,4,1,6289610534370,0,2,11,-13250719606252,7,-13250719606252,21,3,1,2976930632807,0,1,5,28116320622,23,4,1,2967558525933,0,2,21,37488427496,7,37488427496,31,5,1,6280238427496,0,2] ++ [23,-16563399507815,15,46860534370,47,5,1,6280238427496,0,1,15,46860534370,63,6,1,6270866320622,0,2,47,56232641244,31,56232641244,95,6,1,28116320622,0,1,31,37512732641244,127,7,1,18744213748,0,2,95,65604748118,63,43764854748118,143,5,1,7121634410622,0,1,15,-4160119381260])) ++ ([159,6,1,7112262303748,0,2,143,56232641244,31,-4992143257512,175,6,1,7112262303748,0,2,143,56232641244,47,-4992143257512,191,7,1,7102890196874,0,3,175,65604748118,159,65604748118,63,-5824167133764,223,7,1,860140196874,0,2,159,43764854748118,95,-5824167133764,255,8,1,850768090000,0,3] ++ ([223,74976854992,191,50016976854992,127,-6656191010016,399,6,1,6270866320622,0,1,143,5104608540000,415,7,1,6261494213748,0,2,399,65604748118,159,5955376630000,431,7,1,6261494213748,0,2,399,65604748118,175,5955376630000,447,8,1,6252122106874,0,3,431,74976854992,415,74976854992,191,6806144720000,479,8] ++ [1,9372106874,0,2,415,50016976854992,223,6806144720000,511,9,1,0,0,3,479,84348961866,447,56269098961866,255,7656912810000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],27,511,-27990068383436,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3005046953429,0,22109380750271,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,2995674846555,0,22100008643397,[(0, 9372106874)],[1,3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,2995674846555,0,22100008643397,[(0, 9372106874)],[2,3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend [⟨3,2986302739681,0,22081264429649,[(2, 18744213748),(1, 18744213748)],[3,7,11,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2986302739681,0,22081264429649,[(1, 18744213748)],[5,7,15,21,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2976930632807,0,22053148109027,[(5, 28116320622),(3, 28116320622)],[7,15,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2976930632807,0,25375200117464,[(3, 28116320622)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6289610534370,0,38625919723716,[(11, -13250719606252),(7, -13250719606252)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2976930632807,0,22053148109027,[(5, 28116320622)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2967558525933,0,22015659681531,[(21, 37488427496),(7, 37488427496)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6280238427496,0,38579059189346,[(23, -16563399507815),(15, 46860534370)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6280238427496,0,44821809189346,[(15, 46860534370)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6270866320622,0,44765576548102,[(47, 56232641244),(31, 56232641244)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,28116320622,0,1066326548102,[(31, 37512732641244)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,18744213748,0,1000721799984,[(95, 65604748118),(63, 43764854748118)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,7121634410622,0,50711581071228,[(15, -4160119381260)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,7112262303748,0,50655348429984,[(143, 56232641244),(31, -4992143257512)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,7112262303748,0,57739494413110,[(143, 56232641244),(47, -4992143257512)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,7102890196874,0,57673889664992,[(175, 65604748118),(159, 65604748118),(63, -5824167133764)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,860140196874,0,6890493681866,[(159, 43764854748118),(95, -5824167133764)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,850768090000,0,7656912810000,[(223, 74976854992),(191, 50016976854992),(127, -6656191010016)],[255,511]⟩] (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨21,6270866320622,0,50166930564976,[(143, 5104608540000)],[399,415,431,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6261494213748,0,50101325816858,[(399, 65604748118),(159, 5955376630000)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6261494213748,0,56344075816858,[(399, 65604748118),(175, 5955376630000)],[431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6252122106874,0,56269098961866,[(431, 74976854992),(415, 74976854992),(191, 6806144720000)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,9372106874,0,84348961866,[(415, 50016976854992),(223, 6806144720000)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 84348961866),(447, 56269098961866),(255, 7656912810000)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(26, 198, 1809368718827812),(25, 42, 193946526856832),(24, 72, -2890006091078468),(23, 15, -598409941708160),(22, 19, -772395995508252),(21, 5, -201200330948520),(20, 84, -192670174643276),(19, 23, -140521366439764),(18, 38, -1780382866291784),(17, 10, -457091400800230),(16, 14, -654898961120322),(15, 5, -226723373648520),(14, 23, -21043136835872),(13, 9, -45912867589218),(12, 14, -588428678453368),(11, 5, -205688474070370),(10, 9, -383527461360414),(9, 4, -111585389258784),(8, 1, -27933835742192),(7, 5, -205922776742220),(6, 2, -55867671484384),(5, 3, -83801507226576),(4, 1, -27961952062814),(3, 2, -55923904125628),(2, 1, -27980696276562),(1, 1, -27980696276562),(0, 1, -27990068383436)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,7,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,10,[1,2]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09461

namespace NOTTKernel.R09461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09461
