import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004918551520,[],[[104625597735800000,0,6,7],[76520964927000000,4,4,5],[27824489626970000,7,5,6],[26560715216680000,7,6,7],[275001388900700000,6,7],[6148189400000000,1,0],[6148189400000000,1,1],[6148189400000000,1,2],[6148189400000000,1,3],[6148189400000000,1,4],[6148189400000000,1,5],[6148189400000000,1,6],[6148189400000000,1,7]]⟩
def wire : List Int := (([8,3,-24437743570390,28,0,0,0,2754932440523,0,0,1,1,1,3670235489972,0,1,0,-915303049449,2,1,1,2754317621583,0,1,0,614818940,3,2,1,3669620671032,0,2,2,-1830606098898,1,1229637880,5,2,1,3669620671032,0,1,1,1229637880,7,3,1,3724713114559] ++ ([0,2,5,-165277330581,3,-165277330581,15,4,1,4471383247765,0,1,7,-2986680532824,23,4,1,2903181383883,0,1,7,3286126922704,31,5,1,3649851517089,0,2,23,-3733350666030,15,4107658653380,47,5,1,1706244163253,0,1,15,13825695422560,63,6,1,884712432577,0,2,47,4929190384056] ++ [31,16590834507072,79,5,1,3936979293144,0,1,15,2672019773105,95,6,1,3115447562468,0,2,79,4929190384056,31,3206423727726,111,6,1,1171840208632,0,2,79,16590834507072,47,3206423727726,127,7,1,350308477956,0,3,111,5750722114732,95,19355973591584,63,3740827682347,129,2,1,3319927012016,0,1])) ++ ([1,1746872933270,131,3,1,3319312193076,0,2,129,1844456820,3,2097181411226,133,3,1,3319312193076,0,2,129,1844456820,5,2097181411226,135,4,1,3374404636603,0,3,133,-220369774108,131,-220369774108,7,2447489889182,143,5,1,4121074769809,0,2,135,-3733350666030,15,2797798367138,151,5,1,2552872905927] ++ ([0,2,135,4107658653380,23,2797798367138,159,6,1,3299543039133,0,3,151,-4480020799236,143,4929190384056,31,3148106845094,175,6,1,1355935685297,0,2,143,16590834507072,47,3148106845094,191,7,1,534403954621,0,3,175,5750722114732,159,19355973591584,63,3498415323050,207,6,1,3586670815188,0,2,143,3206423727726] ++ [79,2101850867736,223,7,1,2765139084512,0,3,207,5750722114732,159,3740827682347,95,2452159345692,239,7,1,821531730676,0,3,207,19355973591584,175,3740827682347,111,2452159345692,255,8,1,0,0,4,239,6572253845408,223,22121112676096,191,4275231636968,127,2802467823648])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,129,131,133,135,143,151,159,175,191,207,223,239,255],28,255,-24437743570390,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2754932440523,0,20316232169248,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,129,131,133,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3670235489972,0,22147453087086,[(0, -915303049449)],[1,3,5,7,15,23,31,47,63,79,95,111,127,129,131,133,135,143,151,159,175,191,207,223,239,255]⟩] [⟨2,2754317621583,0,20315617350308,[(0, 614818940)],[2,3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3669620671032,0,22146223449206,[(2, -1830606098898),(1, 1229637880)],[3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3669620671032,0,22146223449206,[(1, 1229637880)],[5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3724713114559,0,22311500779787,[(5, -165277330581),(3, -165277330581)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4471383247765,0,25298181312611,[(7, -2986680532824)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2903181383883,0,19400779347037,[(7, 3286126922704)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3649851517089,0,23134130013067,[(23, -3733350666030),(15, 4107658653380)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1706244163253,0,11472485890051,[(15, 13825695422560)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,884712432577,0,6543295505995,[(47, 4929190384056),(31, 16590834507072)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3936979293144,0,25144024445452,[(15, 2672019773105)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,3115447562468,0,22158441415232,[(79, 4929190384056),(31, 3206423727726)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1171840208632,0,8553189938380,[(79, 16590834507072),(47, 3206423727726)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,350308477956,0,2802467823648,[(111, 5750722114732),(95, 19355973591584),(63, 3740827682347)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,3319927012016,0,22664912275454,[(1, 1746872933270)],[129,131,133,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,3319312193076,0,22663067818634,[(129, 1844456820),(3, 2097181411226)],[131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3319312193076,0,22663067818634,[(129, 1844456820),(5, 2097181411226)],[133,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,3374404636603,0,22883437592742,[(133, -220369774108),(131, -220369774108),(7, 2447489889182)],[135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4121074769809,0,26616788258772,[(135, -3733350666030),(15, 2797798367138)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2552872905927,0,19151184429316,[(135, 4107658653380),(23, 2797798367138)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3299543039133,0,23631205228552,[(151, -4480020799236),(143, 4929190384056),(31, 3148106845094)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1355935685297,0,10025953751700,[(143, 16590834507072),(47, 3148106845094)],[175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,534403954621,0,4275231636968,[(175, 5750722114732),(159, 19355973591584),(63, 3498415323050)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3586670815188,0,25928227436992,[(143, 3206423727726),(79, 2101850867736)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2765139084512,0,22121112676096,[(207, 5750722114732),(159, 3740827682347),(95, 2452159345692)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,821531730676,0,6572253845408,[(207, 19355973591584),(175, 3740827682347),(111, 2452159345692)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 6572253845408),(223, 22121112676096),(191, 4275231636968),(127, 2802467823648)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,129,131,133,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(27, 160, 138178738913417),(26, 34, -209774447469878),(25, 51, -965394740796818),(24, 14, -333850685157368),(23, 51, -221158546464274),(22, 14, -150022371704123),(21, 28, -641568566415672),(20, 11, -215469218758532),(19, 11, -297015715680396),(18, 8, -189115063049089),(17, 2, -46858964800482),(16, 3, -71029518239604),(15, 1, -23606173686569),(14, 24, -102422944833301),(13, 6, -63969564517573),(12, 9, -197298208046970),(11, 3, -78411183085166),(10, 9, -83530716422529),(9, 3, -44950156136801),(8, 6, -152913138480328),(7, 3, -67608820037897),(6, 3, -86427242404481),(5, 3, -77467200806009),(4, 1, -25351816981959),(3, 2, -51619551832307),(2, 1, -24437128751450),(1, 1, -25353046619839),(0, 1, -24437743570390)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,7,[4,5,6]⟩,⟨63,5,[2,3,4]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,5,[2,3,4]⟩,⟨127,4,[1,2,3]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07697

namespace NOTTKernel.R07697
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07697
