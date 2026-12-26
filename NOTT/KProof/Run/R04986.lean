import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,15,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039450528972,[],[[50000000000000000,7,6,7],[30384450673410000000,1,8],[1965938324767000000000,5,7,8],[43833921080000000,1,0],[43833921080000000,1,1],[43833921080000000,1,2],[43833921080000000,1,3],[43833921080000000,1,4],[43833921080000000,1,5],[43833921080000000,1,6],[43833921080000000,1,7]]⟩
def wire : List Int := (([9,2,-30018034329716,27,0,0,0,3073512204205,0,0,1,1,0,3069128812097,0,1,0,4383392108,2,1,1,3069128812097,0,1,0,4383392108,3,2,1,3064745419989,0,2,2,8766784216,1,8766784216,5,2,1,3064745419989,0,1,1,8766784216,7,3,1,3060362027881] ++ ([0,2,5,13150176324,3,13150176324,9,2,1,3064745419989,0,1,1,8766784216,11,3,1,3060362027881,0,2,9,13150176324,3,13150176324,13,3,1,3060362027881,0,2,9,13150176324,5,13150176324,15,4,1,6264666960540,0,3,13,-12817219730636,11,-12817219730636,7,-12817219730636,23,4] ++ [1,3055978635773,0,1,7,17533568432,31,5,1,6260283568432,0,2,23,-16021524663295,15,21916960540,35,3,1,3060362027881,0,1,3,13150176324,39,4,1,3055978635773,0,2,35,17533568432,7,17533568432,43,4,1,3055978635773,0,2,35,17533568432,11,17533568432,47,5,1,6260283568432])) ++ ([0,3,43,-16021524663295,39,-16021524663295,15,21916960540,55,5,1,3051595243665,0,2,39,21916960540,23,21916960540,63,6,1,6255900176324,0,3,55,-19225829595954,47,26300352648,31,26300352648,95,6,1,13150176324,0,1,31,37482800352648,127,7,1,8766784216,0,2,95,30683744756,63,43729933744756] ++ ([143,5,1,7328406918898,0,1,15,-5318699791790,159,6,1,7324023526790,0,2,143,26300352648,31,-6382439750148,175,6,1,7324023526790,0,2,143,26300352648,47,-6382439750148,191,7,1,7319640134682,0,3,175,30683744756,159,30683744756,63,-7446179708506,223,7,1,1076890134682,0,2,159,43729933744756] ++ [95,-7446179708506,255,8,1,1072506742574,0,3,223,35067136864,191,49977067136864,127,-8509919666864,511,9,1,0,0,1,255,9652560683166])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511],27,511,-30018034329716,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3073512204205,0,22678434371491,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3069128812097,0,22674050979383,[(0, 4383392108)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] [⟨2,3069128812097,0,22674050979383,[(0, 4383392108)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,3064745419989,0,22665284195167,[(2, 8766784216),(1, 8766784216)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3064745419989,0,22665284195167,[(1, 8766784216)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3060362027881,0,22652134018843,[(5, 13150176324),(3, 13150176324)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3064745419989,0,25873972519934,[(1, 8766784216)],[9,11,13,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3060362027881,0,25860822343610,[(9, 13150176324),(3, 13150176324)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3060362027881,0,25860822343610,[(9, 13150176324),(5, 13150176324)],[13,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6264666960540,0,38678042074246,[(13, -12817219730636),(11, -12817219730636),(7, -12817219730636)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3055978635773,0,22634600450411,[(7, 17533568432)],[23,31,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6260283568432,0,38656125113706,[(23, -16021524663295),(15, 21916960540)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3060362027881,0,25686195694076,[(3, 13150176324)],[35,39,43,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3055978635773,0,25668662125644,[(35, 17533568432),(7, 17533568432)],[39,47,55,63,127,175,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3055978635773,0,28877350450411,[(35, 17533568432),(11, 17533568432)],[43,47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6260283568432,0,44898875113706,[(43, -16021524663295),(39, -16021524663295),(15, 21916960540)],[47,63,127,175,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3051595243665,0,25646745165104,[(39, 21916960540),(23, 21916960540)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6255900176324,0,44872574761058,[(55, -19225829595954),(47, 26300352648),(31, 26300352648)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,13150176324,0,1173324761058,[(31, 37482800352648)],[95,127,223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,8766784216,0,1142641016302,[(95, 30683744756),(63, 43729933744756)],[127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7328406918898,0,53443861917434,[(15, -5318699791790)],[143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,7324023526790,0,53417561564786,[(143, 26300352648),(31, -6382439750148)],[159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,7324023526790,0,59660311564786,[(143, 26300352648),(47, -6382439750148)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7319640134682,0,59629627820030,[(175, 30683744756),(159, 30683744756),(63, -7446179708506)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1076890134682,0,9687627820030,[(159, 43729933744756),(95, -7446179708506)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1072506742574,0,9652560683166,[(223, 35067136864),(191, 49977067136864),(127, -8509919666864)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨26,0,0,0,[(255, 9652560683166)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(26, 160, 669388742758560),(25, 160, -875020966548000),(24, 30, -254313032576680),(23, 82, -4186576505709592),(22, 26, -1301948285374054),(21, 19, -935301131619501),(20, 8, -385021227995952),(19, 48, -124826803581024),(18, 11, -67972665313977),(17, 37, -1675199208015335),(16, 8, -239618267584768),(15, 18, -802253544696622),(14, 5, -149871002043180),(13, 5, -149871002043180),(12, 2, -59983467954136),(11, 11, -480283469193105),(10, 3, -89922601225908),(9, 8, -342471629661632),(8, 2, -59983467954136),(7, 3, -89975201931204),(6, 1, -30004884153392),(5, 3, -89975201931204),(4, 1, -30004884153392),(3, 2, -60009768306784),(2, 1, -30013650937608),(1, 1, -30013650937608),(0, 1, -30018034329716)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,11,[]⟩,⟨7,9,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,3,[]⟩]
def batchB011 : List Choice := [⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB011)⟩
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB011)
end NOTTKernel.R04986

namespace NOTTKernel.R04986
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,15,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04986
