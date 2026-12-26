import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,127,127,1023],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023779848697,[],[[50000000000000000,7,8,9],[1559320600065000000000,5,9,10],[3440679399935000000,27,10840],[21618044270000000,1,0],[21618044270000000,1,1],[21618044270000000,1,2],[21618044270000000,1,3],[21618044270000000,1,4],[21618044270000000,1,5],[21618044270000000,1,6],[21618044270000000,1,7],[21618044270000000,1,8],[21618044270000000,1,9],[21618044270000000,1,10]]⟩
def wire : List Int := (([11,6,-35806234391730,29,0,0,0,3464459248632,-30966114599415,0,1,1,0,3462297444205,-30966114599415,1,0,2161804427,2,1,1,3462297444205,0,1,0,2161804427,3,2,1,3460135639778,0,2,2,4323608854,1,4323608854,5,2,1,3460135639778,-30966114599415,1,1,4323608854,7,3,1,3457973835351] ++ ([0,2,5,6485413281,3,6485413281,9,2,1,3460135639778,-30966114599415,1,1,4323608854,11,3,1,3457973835351,0,2,9,6485413281,3,6485413281,13,3,1,3457973835351,-30966114599415,2,9,6485413281,5,6485413281,15,4,1,3455812030924,0,3,13,8647217708,11,8647217708,7,8647217708,23,4] ++ [1,3455812030924,0,1,7,8647217708,31,5,1,3453650226497,0,2,23,10809022135,15,10809022135,39,4,1,3455812030924,0,1,7,8647217708,47,5,1,3453650226497,0,2,39,10809022135,15,10809022135,55,5,1,3453650226497,0,2,39,10809022135,23,10809022135,63,6,1,3451488422070])) ++ ([0,3,55,12970826562,47,12970826562,31,12970826562,95,6,1,3451488422070,0,1,31,12970826562,127,7,1,6251397217708,0,2,95,-19599361569466,63,-19599361569466,159,6,1,3451488422070,0,1,31,12970826562,191,7,1,3449326617643,0,2,159,15132630989,63,15132630989,223,7,1,3449326617643] ++ ([0,2,159,15132630989,95,15132630989,255,8,1,6249235413281,0,3,223,-22399270365104,191,-22399270365104,127,17294435416,383,8,1,6485413281,0,1,127,49959294435416,511,9,1,4323608854,0,2,383,19456239843,255,56204206239843,639,8,1,8130594213151,0,1,127,-15033575963544,767,9,1,8128432408724] ++ [0,2,639,19456239843,255,-16912772958987,895,9,1,1885682408724,0,2,639,56204206239843,383,-16912772958987,1023,10,1,1883520604297,0,3,895,21618044270,767,62449118044270,511,-18791969954430,2047,11,1,0,0,1,1023,20718726647267])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047],29,2047,-35806234391730,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3464459248632,-30966114599415,32351543691597,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (HAppend.hAppend [⟨1,3462297444205,-30966114599415,32349381887170,[(0, 2161804427)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] [⟨2,3462297444205,0,32349381887170,[(0, 2161804427)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩])) (HAppend.hAppend [⟨3,3460135639778,0,32345058278316,[(2, 4323608854),(1, 4323608854)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3460135639778,-30966114599415,32345058278316,[(1, 4323608854)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3457973835351,0,32338572865035,[(5, 6485413281),(3, 6485413281)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3460135639778,-30966114599415,32345058278316,[(1, 4323608854)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3457973835351,0,32338572865035,[(9, 6485413281),(3, 6485413281)],[11,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3457973835351,-30966114599415,32338572865035,[(9, 6485413281),(5, 6485413281)],[13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3455812030924,0,32329925647327,[(13, 8647217708),(11, 8647217708),(7, 8647217708)],[15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3455812030924,0,32329925647327,[(7, 8647217708)],[23,31,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3453650226497,0,32319116625192,[(23, 10809022135),(15, 10809022135)],[31,63,95,127,159,191,223,255,383,511,639,767,895,1023,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3455812030924,0,32329925647327,[(7, 8647217708)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3453650226497,0,32319116625192,[(39, 10809022135),(15, 10809022135)],[47,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3453650226497,0,32319116625192,[(39, 10809022135),(23, 10809022135)],[55,63,127,191,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3451488422070,0,32306145798630,[(55, 12970826562),(47, 12970826562),(31, 12970826562)],[63,127,191,255,383,511,639,767,895,1023,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3451488422070,0,32306145798630,[(31, 12970826562)],[95,127,223,255,383,511,639,767,895,1023,2047]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6251397217708,0,51905507368096,[(95, -19599361569466),(63, -19599361569466)],[127,255,383,511,639,767,895,1023,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3451488422070,0,35746825198565,[(31, 12970826562)],[159,191,223,255,511,767,1023,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3449326617643,0,35731692567576,[(159, 15132630989),(63, 15132630989)],[191,255,511,767,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3449326617643,0,35731692567576,[(159, 15132630989),(95, 15132630989)],[223,255,511,767,1023,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6249235413281,0,58130962932680,[(223, -22399270365104),(191, -22399270365104),(127, 17294435416)],[255,511,767,1023,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) (HAppend.hAppend [⟨22,6485413281,0,1946212932680,[(127, 49959294435416)],[383,511,895,1023,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4323608854,0,1926756692837,[(383, 19456239843),(255, 56204206239843)],[511,1023,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨24,8130594213151,0,76944550931380,[(127, -15033575963544)],[639,767,895,1023,2047]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,8128432408724,0,83167844691537,[(639, 19456239843),(255, -16912772958987)],[767,1023,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,1885682408724,0,20740344691537,[(639, 56204206239843),(383, -16912772958987)],[895,1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,1883520604297,0,20718726647267,[(895, 21618044270),(767, 62449118044270),(511, -18791969954430)],[1023,2047]⟩]) (HAppend.hAppend (List.replicate 1023 (default : Site)) [⟨28,0,0,0,[(1023, 20718726647267)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023]⟩
def initial : Sparse.Cells := [(28, 356, 1586505093506372),(27, 356, -5789361592920680),(26, 78, -1423626530965470),(25, 139, -10141092359669235),(24, 39, -2745357187239147),(23, 139, -294672494226795),(22, 39, -210635241679707),(21, 100, -5705216669885265),(20, 22, -786405485091028),(19, 39, -1394082450843186),(18, 11, -393369201486393),(17, 39, -2159047724660931),(16, 11, -393369201486393),(15, 28, -1001303421965364),(14, 6, -214642843951950),(13, 11, -393511880578575),(12, 3, -107353849042380),(11, 11, -393511880578575),(10, 3, -107353849042380),(9, 8, -286276930779680),(8, 2, -133518756329166),(7, 3, -107379790695504),(6, 1, -66765863577864),(5, 3, -107379790695504),(4, 1, -66765863577864),(3, 2, -71599497956898),(2, 1, -35804072587303),(1, 1, -66770187186718),(0, 1, -66772348991145)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,16,[]⟩,⟨3,15,[]⟩,⟨5,41,[]⟩,⟨7,13,[]⟩]
def batchB004 : List Choice := [⟨9,40,[]⟩,⟨11,10,[]⟩,⟨13,14,[]⟩,⟨15,9,[]⟩,⟨23,9,[]⟩,⟨31,7,[]⟩]
def batchB010 : List Choice := [⟨39,8,[]⟩,⟨47,6,[]⟩,⟨55,6,[]⟩,⟨63,5,[]⟩,⟨95,5,[]⟩,⟨127,4,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨639,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB010))⟩
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB010))
end NOTTKernel.R06231

namespace NOTTKernel.R06231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,127,127,1023],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06231
