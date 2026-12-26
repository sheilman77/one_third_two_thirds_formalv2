import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006104664450,[],[[236427331183300000,4,4,5],[37019947800270000,7,5,6],[1086150306011000000000,5,6,8],[11586856405650000,32,7,20000,171607,9245,3],[13079222370080000000,32,8,200,1849,9245,3],[6782960500000000,1,0],[6782960500000000,1,1],[6782960500000000,1,2],[6782960500000000,1,3],[6782960500000000,1,4],[6782960500000000,1,5],[6782960500000000,1,6],[6782960500000000,1,7],[6782960500000000,1,8]]⟩
def wire : List Int := (([9,7,-24057908053453,21,0,0,0,2853686266577,0,0,1,1,0,2853007970527,0,1,0,678296050,2,1,0,2853007970527,0,1,0,678296050,3,2,1,2852329674477,0,2,2,1356592100,1,1356592100,5,2,1,2852329674477,0,1,1,1356592100,7,3,1,3023770475529] ++ [0,2,5,-514322403156,3,-514322403156,15,4,1,5201492385168,0,1,7,-8710887638556,23,4,1,486699770545,0,1,7,10148282819936,31,5,1,2664421680184,0,2,23,-10888609548195,15,12685353524920,47,5,1,2770842721247,0,1,15,12153248319605,63,6,1,233772016263,0,2,47,15222424229904]) ++ ([31,14583897983526,79,5,1,6730508257123,0,1,15,-7645079359775,95,6,1,4193437552139,0,2,79,15222424229904,31,-9174095231730,111,6,1,4299858593202,0,2,79,14583897983526,47,-9174095231730,127,7,1,1762787888218,0,3,111,17759494934888,95,17014547647447,63,-10703111103685,175,6,1,2538427297084,0,1] ++ ([47,1394492544978,191,7,1,1356592100,0,2,175,17759494934888,63,1626907969141,239,7,1,4067443169039,0,2,175,-10703111103685,111,1626907969141,255,8,1,1530372464055,0,3,239,20296565639872,191,-12232126975640,127,1859323393304,383,8,1,232415424163,0,1,127,12242979712440,511,9,1,0,0,2] ++ [383,2091738817467,255,13773352176495])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511],21,511,-24057908053453,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2853686266577,0,16499416910257,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] [⟨1,2853007970527,0,16498738614207,[(0, 678296050)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend [⟨2,2853007970527,0,16498738614207,[(0, 678296050)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] [⟨3,2852329674477,0,16497382022107,[(2, 1356592100),(1, 1356592100)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2852329674477,0,16497382022107,[(1, 1356592100)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3023770475529,0,17011704425263,[(5, -514322403156),(3, -514322403156)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5201492385168,0,30437384678442,[(7, -8710887638556)],[15,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,486699770545,0,6863421605327,[(7, 10148282819936)],[23,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2664421680184,0,17752031153522,[(23, -10888609548195),(15, 12685353524920)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2770842721247,0,18390557399900,[(15, 12153248319605)],[47,63,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,233772016263,0,3168133169996,[(47, 15222424229904),(31, 14583897983526)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6730508257123,0,46571690407258,[(15, -7645079359775)],[79,95,111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4193437552139,0,31349266177354,[(79, 15222424229904),(31, -9174095231730)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4299858593202,0,32094213464795,[(79, 14583897983526),(47, -9174095231730)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1762787888218,0,14334718529907,[(111, 17759494934888),(95, 17014547647447),(63, -10703111103685)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,2538427297084,0,19300720135743,[(47, 1394492544978)],[175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1356592100,0,1541225200855,[(175, 17759494934888),(63, 1626907969141)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,4067443169039,0,34069917816367,[(175, -10703111103685),(111, 1626907969141)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1530372464055,0,13773352176495,[(239, 20296565639872),(191, -12232126975640),(127, 1859323393304)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,232415424163,0,2091738817467,[(127, 12242979712440)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 2091738817467),(255, 13773352176495)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383]⟩
def initial : Sparse.Cells := [(20, 69, 44892298113018),(19, 24, -50547314850744),(18, 45, -574562966597721),(17, 9, -251480496630717),(16, 12, -59210970508164),(15, 3, -59200027027296),(14, 24, -344378827949304),(13, 6, -169932584107212),(12, 9, -269874542337477),(11, 3, -122778487700370),(10, 9, -67931600007801),(9, 3, -63383504662230),(8, 6, -137718755936439),(7, 3, -43265738245569),(6, 3, -99843249621045),(5, 3, -73710586705377),(4, 1, -24055873165303),(3, 2, -48111746330606),(2, 1, -24057229757403),(1, 1, -24057229757403),(0, 1, -24057908053453)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,25,[]⟩,⟨7,21,[]⟩,⟨15,11,[]⟩]
def batchB004 : List Choice := [⟨23,24,[]⟩,⟨31,8,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10311

namespace NOTTKernel.R10311
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10311
