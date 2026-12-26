import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057513567977,[],[[211326540959000000,4,4,5],[39433672952050000,7,5,6],[19788728436000000000,1,7],[1971683647603000000000,5,6,7],[71891959970000000,1,0],[71891959970000000,1,1],[71891959970000000,1,2],[71891959970000000,1,3],[71891959970000000,1,4],[71891959970000000,1,5],[71891959970000000,1,6]]⟩
def wire : List Int := (([8,7,-16656406727774,23,0,0,0,2029197215576,0,0,1,1,0,2022008019579,0,1,0,7189195997,2,1,0,2022008019579,0,1,0,7189195997,3,2,1,2014818823582,0,2,2,14378391994,1,14378391994,5,2,1,5120472134228,0,1,1,-6196928229298,7,3,1,5113282938231] ++ [0,2,5,21567587991,3,-9295392343947,11,3,1,2007629627585,0,1,3,21567587991,15,4,1,5259939464053,0,2,11,-13009239345872,7,-586626103288,21,3,1,2846171806823,0,1,5,6822900982215,23,4,1,2838982610826,0,2,21,28756783988,7,9097201309620,31,5,1,2985639136648,0,2]) ++ ([23,-733282629110,15,11371501637025,47,5,1,2288678719400,0,1,15,14856303723265,63,6,1,14378391995,0,2,47,13645801964430,31,17827564467918,69,3,1,5113282938230,0,1,5,21567587994,71,4,1,5106093742233,0,2,69,28756783988,7,28756783992,79,5,1,5252750268055,0,2,71,-733282629110] ++ ([15,35945979990,85,4,1,2838982610825,0,2,69,9097201309620,21,28756783992,87,5,1,2831793414828,0,3,85,35945979985,71,11371501637025,23,35945979990,95,6,1,2978449940650,0,3,87,-879939154932,79,13645801964430,31,43135175988,111,6,1,2281489523402,0,2,79,17827564467918,47,43135175988,127,7] ++ [1,7189195997,0,3,111,15920102291835,95,20798825212571,63,50324371986,239,7,1,2274300327405,0,1,111,50324371979,255,8,1,0,0,2,239,18194402619240,127,57513567976])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255],23,255,-16656406727774,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2029197215576,0,15643839457767,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] [⟨1,2022008019579,0,15636650261770,[(0, 7189195997)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2022008019579,0,15636650261770,[(0, 7189195997)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,2014818823582,0,15622271869776,[(2, 14378391994),(1, 14378391994)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5120472134228,0,24053777544973,[(1, -6196928229298)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5113282938231,0,26299321088390,[(5, 21567587991),(3, -9295392343947)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2007629627585,0,15600704281785,[(3, 21567587991)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5259939464053,0,28609943627657,[(11, -13009239345872),(7, -586626103288)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2846171806823,0,17230876562758,[(5, 6822900982215)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2838982610826,0,17202119778770,[(21, 28756783988),(7, 9097201309620)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2985639136648,0,17935402407880,[(23, -733282629110),(15, 11371501637025)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2288678719400,0,13753639904392,[(15, 14856303723265)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,14378391995,0,107837939962,[(47, 13645801964430),(31, 17827564467918)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5113282938230,0,29109546915220,[(5, 21567587994)],[69,71,79,85,87,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,5106093742233,0,31347901262640,[(69, 28756783988),(7, 28756783992)],[71,79,87,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5252750268055,0,33805180327729,[(71, -733282629110),(15, 35945979990)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2838982610825,0,20012345605600,[(69, 9097201309620),(21, 28756783992)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2831793414828,0,19976399625615,[(85, 35945979985),(71, 11371501637025),(23, 35945979990)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,2978449940650,0,20856338780547,[(87, -879939154932),(79, 13645801964430),(31, 43135175988)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2281489523402,0,15977615859811,[(79, 17827564467918),(47, 43135175988)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7189195997,0,57513567976,[(111, 15920102291835),(95, 20798825212571),(63, 50324371986)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,2274300327405,0,18194402619240,[(111, 50324371979)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 18194402619240),(127, 57513567976)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(22, 70, 402156914469838),(21, 14, -135878059370390),(20, 56, 280092577364212),(19, 14, -136582600578096),(18, 28, -411393079923568),(17, 10, -144802699814516),(16, 2, -29721864858329),(15, 9, -235837934039887),(14, 4, -97394592177661),(13, 1, -22824578173081),(12, 14, 22115178620394),(11, 5, -61408422629411),(10, 9, -145153488783607),(9, 4, -63387925206556),(8, 1, -16023244778860),(7, 5, -135689941245736),(6, 2, -33226543103584),(5, 3, -74685041140544),(4, 1, -22846145761075),(3, 2, -33269678279566),(2, 1, -16649217531777),(1, 1, -16649217531777),(0, 1, -16656406727774)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09133

namespace NOTTKernel.R09133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09133
