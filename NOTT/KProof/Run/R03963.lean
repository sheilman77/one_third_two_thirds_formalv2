import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021038049705,[],[[148173848326300000,3,3,4,3],[42591307583690000,7,4,5],[23388513657240000000,1,7],[1922909148858000000000,5,5,7],[26297562130000000,1,0],[26297562130000000,1,1],[26297562130000000,1,2],[26297562130000000,1,3],[26297562130000000,1,4],[26297562130000000,1,5],[26297562130000000,1,6]]⟩
def wire : List Int := (([8,2,-19917052119950,24,0,0,0,2357259659213,0,0,1,1,0,2492431581944,0,1,0,-135171922731,2,1,1,5336146001851,0,1,0,-2978886342638,3,2,1,5471317924582,0,2,2,-270343845462,1,-5957772685276,5,2,1,2489801825731,0,1,1,5259512426,7,3,1,5468688168369] ++ [0,2,5,-8936659027914,3,7889268639,9,2,1,870261663525,0,1,1,3244339836838,11,3,1,3849148006163,0,2,9,-8936659027914,3,4866509755257,13,3,1,867631907312,0,2,9,7889268639,5,4866509755257,15,4,1,3846518249950,0,3,13,-11915545370552,11,10519024852,7,6488679673676,23,4]) ++ ([1,1630059187058,0,1,7,15354515925244,31,5,1,7889268639,0,2,23,8110849592095,15,19193144906555,34,2,1,5746828706291,0,1,2,-821365408880,35,3,1,5882000629022,0,2,34,-405515768193,3,-1232048113320,39,4,1,5879370872809,0,2,35,10519024852,7,-1642730817760,43,4,1,4259830710603] ++ ([0,2,35,6488679673676,11,-1642730817760,47,5,1,4257200954390,0,3,43,13148781065,39,8110849592095,15,-2053413522200,55,5,1,2040741891498,0,2,39,19193144906555,23,-2053413522200,63,6,1,418571973079,0,3,55,9733019510514,47,23031773887866,31,-2464096226640,87,5,1,1627429430845,0,1,23,13148781065] ++ [95,6,1,5259512426,0,2,87,9733019510514,31,15778537278,119,6,1,2038112135285,0,2,87,-2464096226640,55,15778537278,127,7,1,415942216866,0,3,119,11355189428933,95,-2874778931080,63,18408293491,255,8,1,0,0,1,127,3327537734928])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,255],24,255,-19917052119950,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2357259659213,0,10863194059875,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,255]⟩] [⟨1,2492431581944,0,10998365982606,[(0, -135171922731)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,5336146001851,0,23671448281642,[(0, -2978886342638)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,5471317924582,0,23941792127104,[(2, -270343845462),(1, -5957772685276)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2489801825731,0,12612646632386,[(1, 5259512426)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5468688168369,0,23933902858465,[(5, -8936659027914),(3, 7889268639)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,870261663525,0,7754026145768,[(1, 3244339836838)],[9,11,13,15,31,43,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3849148006163,0,19672201272533,[(9, -8936659027914),(3, 4866509755257)],[11,15,31,43,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,867631907312,0,7746136877129,[(9, 7889268639),(5, 4866509755257)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3846518249950,0,19661682247681,[(13, -11915545370552),(11, 10519024852),(7, 6488679673676)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1630059187058,0,8579386933221,[(7, 15354515925244)],[23,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,7889268639,0,468537341126,[(23, 8110849592095),(15, 19193144906555)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5746828706291,0,31877113702147,[(2, -821365408880)],[34,35,39,43,47,55,63,119,127,255]⟩] [⟨13,5882000629022,0,32282629470340,[(34, -405515768193),(3, -1232048113320)],[35,39,43,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5879370872809,0,32272110445488,[(35, 10519024852),(7, -1642730817760)],[39,47,55,63,119,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4259830710603,0,26390868697350,[(35, 6488679673676),(11, -1642730817760)],[43,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,4257200954390,0,26377719916285,[(43, 13148781065),(39, 8110849592095),(15, -2053413522200)],[47,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2040741891498,0,13078965538933,[(39, 19193144906555),(23, -2053413522200)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,418571973079,0,3345946028419,[(55, 9733019510514),(47, 23031773887866),(31, -2464096226640)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,1627429430845,0,10185778314362,[(23, 13148781065)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5259512426,0,452758803848,[(87, 9733019510514),(31, 15778537278)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨21,2038112135285,0,14682727163861,[(87, -2464096226640),(55, 15778537278)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,415942216866,0,3327537734928,[(119, 11355189428933),(95, -2874778931080),(63, 18408293491)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 3327537734928)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(23, 66, 131521289047506),(22, 66, -88096201457742),(21, 12, -121177313528755),(20, 14, -36517246922682),(19, 3, -32041129937971),(18, 40, -27153340858021),(17, 9, -81885901746366),(16, 20, -432546294544250),(15, 6, -126413151093810),(14, 6, -158803954337930),(13, 3, -75763194902308),(12, 1, -23717303871468),(11, 11, -33848739426311),(10, 3, -32080576281166),(9, 8, -179645871173870),(8, 2, -31980449712202),(7, 3, -65187802759250),(6, 1, -16807884205843),(5, 3, -78144124056898),(4, 1, -20046964530255),(3, 2, -49176279036007),(2, 1, -22895938462588),(1, 1, -20052224042681),(0, 1, -19917052119950)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,18,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,5,[]⟩,⟨23,10,[]⟩,⟨31,5,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩]
def batchB020 : List Choice := [⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB020)⟩
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB020)
end NOTTKernel.R03963

namespace NOTTKernel.R03963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03963
