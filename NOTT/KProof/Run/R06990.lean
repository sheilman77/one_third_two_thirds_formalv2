import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,87],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067550229337,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[84437786670000000,1,0],[84437786670000000,1,1],[84437786670000000,1,2],[84437786670000000,1,3],[84437786670000000,1,4],[84437786670000000,1,5],[84437786670000000,1,6],[84437786670000000,1,7]]⟩
def wire : List Int := (([8,1,-17079781754248,25,0,0,0,2522441600391,0,0,1,1,1,2513997821724,0,1,0,8443778667,2,1,1,2513997821724,0,1,0,8443778667,3,2,1,2505554043057,0,2,2,16887557334,1,16887557334,5,2,1,5139161505927,0,1,1,-5250327368406,7,3,1,5130717727260] ++ [0,2,5,25331336001,3,-7875491052609,11,3,1,2675826356203,0,1,3,-510816939438,15,4,1,5300990040406,0,2,11,-10500654736812,7,-681089252584,21,3,1,2495391840430,0,1,5,7931308996491,23,4,1,2486948061763,0,2,21,33775114668,7,10575078661988,31,5,1,2657220374909,0,2]) ++ ([23,-851361565730,15,13218848327485,43,4,1,33775114667,0,1,11,10568204966144,47,5,1,2658938798870,0,2,43,-13125818421015,15,13210256207680,63,6,1,15169133373,0,2,47,15862617992982,31,15852307449216,69,3,1,5132436151221,0,1,5,20176064118,71,4,1,5123992372554,0,2,69,33775114668] ++ ([7,26901418824,79,5,1,5294264685700,0,2,71,-851361565730,15,33626773530,85,4,1,2488666485724,0,2,69,10575078661988,21,26901418824,87,5,1,2480222707057,0,3,85,42218893335,71,13218848327485,23,33626773530,95,6,1,2650495020203,0,3,87,-1021633878876,79,15862617992982,31,40352128236,111,6] ++ [1,2652213444164,0,2,79,15852307449216,47,40352128236,127,7,1,8443778667,0,3,111,18506387658479,95,18494358690752,63,47077482942,215,6,1,2471778928390,0,1,87,50662672002,223,7,1,2642051241536,0,2,215,-1191906192022,95,59106450669,255,8,1,0,0,2,223,21136409932288,127,67550229336])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255],25,255,-17079781754248,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2522441600391,0,12934146646952,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] [⟨1,2513997821724,0,12925702868285,[(0, 8443778667)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2513997821724,0,12925702868285,[(0, 8443778667)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (HAppend.hAppend [⟨3,2505554043057,0,12908815310951,[(2, 16887557334),(1, 16887557334)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5139161505927,0,23080657706923,[(1, -5250327368406)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5130717727260,0,25690652257752,[(5, 25331336001),(3, -7875491052609)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2675826356203,0,13419632250389,[(3, -510816939438)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5300990040406,0,29185783488979,[(11, -10500654736812),(7, -681089252584)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2495391840430,0,15149348710432,[(5, 7931308996491)],[21,23,31,63,85,87,95,127,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2486948061763,0,15115573595764,[(21, 33775114668),(7, 10575078661988)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,2657220374909,0,15966935161494,[(23, -851361565730),(15, 13218848327485)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,33775114667,0,2851427284245,[(11, 10568204966144)],[43,47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,2658938798870,0,15977245705260,[(43, -13125818421015),(15, 13210256207680)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,15169133373,0,114627712278,[(47, 15862617992982),(31, 15852307449216)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,5132436151221,0,28157572596535,[(5, 20176064118)],[69,71,79,85,87,95,111,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5123992372554,0,30759123368697,[(69, 33775114668),(7, 26901418824)],[71,79,87,95,111,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5294264685700,0,34424526913070,[(71, -851361565730),(15, 33626773530)],[79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨17,2488666485724,0,17582493934547,[(69, 10575078661988),(21, 26901418824)],[85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2480222707057,0,17540275041212,[(85, 42218893335),(71, 13218848327485),(23, 33626773530)],[87,95,127,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2650495020203,0,18561908920088,[(87, -1021633878876),(79, 15862617992982),(31, 40352128236)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,2652213444164,0,18573937887815,[(79, 15852307449216),(47, 40352128236)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8443778667,0,67550229336,[(111, 18506387658479),(95, 18494358690752),(63, 47077482942)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) (HAppend.hAppend [⟨22,2471778928390,0,19944503740266,[(87, 50662672002)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,2642051241536,0,21136409932288,[(215, -1191906192022),(95, 59106450669)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 21136409932288),(127, 67550229336)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(24, 98, 648203271943572),(23, 38, -471441658969532),(22, 10, -121619689690792),(21, 60, 312408339726000),(20, 16, -189484445692701),(19, 28, -339557887977252),(18, 10, -122126316410812),(17, 2, -26089865546553),(16, 9, -227911868150141),(15, 4, -94343226858427),(14, 1, -22301489279869),(13, 16, 26753187792161),(12, 7, -104525809483156),(11, 2, -13994124783082),(10, 9, -122430095718501),(9, 4, -54787562196562),(8, 1, -14390356347496),(7, 5, -130331328896444),(6, 2, -35130534715370),(5, 3, -72156216949698),(4, 1, -22321665343987),(3, 2, -34108900836494),(2, 1, -17071337975581),(1, 1, -17071337975581),(0, 1, -17079781754248)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06990

namespace NOTTKernel.R06990
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,87],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06990
