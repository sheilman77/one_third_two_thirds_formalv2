import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007389840826,[],[[75064671283800000,2,6,7],[42038896089140000,7,7,8],[429481696541100000,6,8],[8210934250000000,1,0],[8210934250000000,1,1],[8210934250000000,1,2],[8210934250000000,1,3],[8210934250000000,1,4],[8210934250000000,1,5],[8210934250000000,1,6],[8210934250000000,1,7],[8210934250000000,1,8]]⟩
def wire : List Int := (([9,7,-41914157837603,22,0,0,0,4302206806235,0,0,1,1,0,4301385712810,0,1,0,821093425,2,1,0,4301385712810,0,1,0,821093425,3,2,1,4300564619385,0,2,2,1642186850,1,1642186850,5,2,1,5744859359464,0,1,1,-2886947293308,7,3,1,5744038266039] ++ [0,2,5,2463280275,3,-4330420939962,15,4,1,5743217172614,0,1,7,3284373700,31,5,1,5742396079189,0,1,15,4105467125,63,6,1,5741574985764,0,1,31,4926560550,95,6,1,4240281560088,0,1,31,9012687114606,127,7,1,4239460466663,0,2,95,5747653975,63,10514801633707]) ++ ([191,7,1,1993280946806,0,1,63,26238058272706,255,8,1,491166427705,0,2,191,12016916152808,127,29986352311664,261,3,1,5253692931759,0,1,5,1473499283115,263,4,1,5252871838334,0,2,261,3284373700,7,1964665710820,271,5,1,5252050744909,0,2,263,4105467125,15,2455832138525,287,6] ++ ([1,5251229651484,0,2,271,4926560550,31,2946998566230,319,7,1,5250408558059,0,2,287,5747653975,63,3438164993935,351,7,1,3749115132383,0,2,287,10514801633707,95,3438164993935,383,8,1,3748294038958,0,3,351,6568747400,319,12016916152808,127,3929331421640,447,8,1,1502114519101,0,2,319,29986352311664] ++ [191,3929331421640,511,9,1,0,0,3,447,13519030671909,383,33734646350622,255,4420497849345])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511],22,511,-41914157837603,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4302206806235,0,38359831016547,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩] [⟨1,4301385712810,0,38359009923122,[(0, 821093425)],[1,3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4301385712810,0,38359009923122,[(0, 821093425)],[2,3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4300564619385,0,38357367736272,[(2, 1642186850),(1, 1642186850)],[3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5744859359464,0,42690251956509,[(1, -2886947293308)],[5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5744038266039,0,42687788676234,[(5, 2463280275),(3, -4330420939962)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5743217172614,0,42684504302534,[(7, 3284373700)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5742396079189,0,42680398835409,[(15, 4105467125)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,5741574985764,0,42675472274859,[(31, 4926560550)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4240281560088,0,34412597814984,[(31, 9012687114606)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4239460466663,0,34406850161009,[(95, 5747653975),(63, 10514801633707)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,1993280946806,0,16437414002153,[(63, 26238058272706)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,491166427705,0,4420497849345,[(191, 12016916152808),(127, 29986352311664)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,5253692931759,0,43523447038923,[(5, 1473499283115)],[261,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5252871838334,0,43520162665223,[(261, 3284373700),(7, 1964665710820)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5252050744909,0,43516057198098,[(263, 4105467125),(15, 2455832138525)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5251229651484,0,43511130637548,[(271, 4926560550),(31, 2946998566230)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5250408558059,0,43505382983573,[(287, 5747653975),(63, 3438164993935)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,3749115132383,0,33741215098022,[(287, 10514801633707),(95, 3438164993935)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3748294038958,0,33734646350622,[(351, 6568747400),(319, 12016916152808),(127, 3929331421640)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,1502114519101,0,13519030671909,[(319, 29986352311664),(191, 3929331421640)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 13519030671909),(383, 33734646350622),(255, 4420497849345)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,191,255,261,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 57, 36727697413698),(20, 16, -216777720392501),(19, 32, -1023624895837096),(18, 13, -427743545520017),(17, 13, -559857366979505),(16, 10, -432984235953394),(15, 7, -304599835346618),(14, 4, -174711555000002),(13, 1, -43326784754371),(12, 9, -58467340971258),(11, 3, -58530927729548),(10, 6, -215905275570118),(9, 3, -110221820885498),(8, 3, -137245102547666),(7, 3, -137259882229316),(6, 3, -137272198630691),(5, 3, -137282051751791),(4, 1, -44800284037486),(3, 2, -83823389114656),(2, 1, -41913336744178),(1, 1, -41913336744178),(0, 1, -41914157837603)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[2,3]⟩,⟨255,4,[1,2,3]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10740

namespace NOTTKernel.R10740
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10740
