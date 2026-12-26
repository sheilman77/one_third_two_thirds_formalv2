import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054148609945,[],[[245489137105700000,4,5,6],[2454891371057000000000,5,6,7],[2635325886830000,12,4,6],[122744568552850000000,25,7,20,173],[67685762430000000,1,0],[67685762430000000,1,1],[67685762430000000,1,2],[67685762430000000,1,3],[67685762430000000,1,4],[67685762430000000,1,5],[67685762430000000,1,6],[67685762430000000,1,7]]⟩
def wire : List Int := (([8,1,-17001248264597,23,0,0,0,2509039980999,0,0,1,1,1,2502271404756,0,1,0,6768576243,2,1,1,2502271404756,0,1,0,6768576243,3,2,1,2495502828513,0,2,2,13537152486,1,13537152486,5,2,1,5129110291383,0,1,1,-5253677773254,7,3,1,5122341715140] ++ [0,2,5,20305728729,3,-7880516659881,11,3,1,2667450344083,0,1,3,-515842546710,15,4,1,5294289230710,0,2,11,-10507355546508,7,-687790062280,21,3,1,2487015828310,0,1,5,7926283389219,23,4,1,2480247252067,0,2,21,27074304972,7,10568377852292,31,5,1,2652194767637,0,2]) ++ ([23,-859737577850,15,13210472315365,43,4,1,27074304971,0,1,11,10561504156448,47,5,1,2653913191598,0,2,43,-13134194433135,15,13201880195560,63,6,1,11818728525,0,2,47,15852566778438,31,15842256234672,69,3,1,5124060139101,0,1,5,15150456846,71,4,1,5117291562858,0,2,69,27074304972] ++ ([7,20200609128,79,5,1,5289239078428,0,2,71,-859737577850,15,25250761410,85,4,1,2481965676028,0,2,69,10568377852292,21,20200609128,87,5,1,2475197099785,0,3,85,33842881215,71,13210472315365,23,25250761410,95,6,1,2647144615355,0,3,87,-1031685093420,79,15852566778438,31,30300913692,111,6] ++ [1,2648863039316,0,2,79,15842256234672,47,30300913692,127,7,1,6768576243,0,3,111,18494661241511,95,18482632273784,63,35351065974,255,8,1,0,0,1,127,54148609944])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255],23,255,-17001248264597,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2509039980999,0,12873839359688,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255]⟩] [⟨1,2502271404756,0,12867070783445,[(0, 6768576243)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2502271404756,0,12867070783445,[(0, 6768576243)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend [⟨3,2495502828513,0,12853533630959,[(2, 13537152486),(1, 13537152486)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5129110291383,0,23025376026931,[(1, -5253677773254)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5122341715140,0,25640396185032,[(5, 20305728729),(3, -7880516659881)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2667450344083,0,13369376177669,[(3, -515842546710)],[11,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5294289230710,0,29142228225955,[(11, -10507355546508),(7, -687790062280)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2487015828310,0,15099092637712,[(5, 7926283389219)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2480247252067,0,15072018332740,[(21, 27074304972),(7, 10568377852292)],[23,31,63,87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2652194767637,0,15931755910590,[(23, -859737577850),(15, 13210472315365)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,27074304971,0,2807872021221,[(11, 10561504156448)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2653913191598,0,15942066454356,[(43, -13134194433135),(15, 13201880195560)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,11818728525,0,89499675918,[(47, 15852566778438),(31, 15842256234672)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,5124060139101,0,28107316523815,[(5, 15150456846)],[69,71,79,85,87,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5117291562858,0,30715568105673,[(69, 27074304972),(7, 20200609128)],[71,79,87,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5289239078428,0,34389347662166,[(71, -859737577850),(15, 25250761410)],[79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2481965676028,0,17538938671523,[(69, 10568377852292),(21, 20200609128)],[85,87,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,2475197099785,0,17505095790308,[(85, 33842881215),(71, 13210472315365),(23, 25250761410)],[87,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2647144615355,0,18536780883728,[(87, -1031685093420),(79, 15852566778438),(31, 30300913692)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2648863039316,0,18548809851455,[(79, 15842256234672),(47, 30300913692)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6768576243,0,54148609944,[(111, 18494661241511),(95, 18482632273784),(63, 35351065974)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 54148609944)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127]⟩
def initial : Sparse.Cells := [(22, 60, 317554925629380),(21, 60, 314306009032740),(20, 16, -188790777872749),(19, 28, -338343969292336),(18, 10, -121592261877902),(17, 2, -25966302615731),(16, 9, -227431219070522),(15, 4, -94096100996783),(14, 1, -22233007004762),(13, 16, 27446855612113),(12, 7, -104151971310119),(11, 2, -13870561852260),(10, 9, -121949446638882),(9, 4, -54540436334918),(8, 1, -14321874072389),(7, 5, -130022421569389),(6, 2, -34993570165156),(5, 3, -71950770124377),(4, 1, -22248157461608),(3, 2, -33961885071736),(2, 1, -16994479688354),(1, 1, -16994479688354),(0, 1, -17001248264597)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,2,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06993

namespace NOTTKernel.R06993
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06993
