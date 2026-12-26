import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028162358192,[],[[43976362744820000,7,4,5],[12082477458090000000,1,6],[35508167551020000000,1,7],[850339814155000000000,5,5,7],[35202947740000000,1,0],[35202947740000000,1,1],[35202947740000000,1,2],[35202947740000000,1,3],[35202947740000000,1,4],[35202947740000000,1,5]]⟩
def wire : List Int := (([8,2,-41974175263513,27,0,0,0,4780186269554,0,0,1,1,0,4776665974780,0,1,0,3520294774,2,1,1,4776665974780,0,1,0,3520294774,3,2,1,6716517990184,0,2,2,-3879704030808,1,-3879704030808,5,2,1,4773145680006,0,1,1,7040589548,7,3,1,6712997695410] ++ ([0,2,5,-5819556046212,3,10560884322,9,2,1,4773145680006,0,1,1,7040589548,11,3,1,6712997695410,0,2,9,-5819556046212,3,10560884322,13,3,1,4769625385232,0,2,9,10560884322,5,10560884322,15,4,1,6709477400636,0,3,13,-7759408061616,11,14081179096,7,14081179096,23,4] ++ [1,1218808630132,0,1,7,21976756261112,31,5,1,1215288335358,0,2,23,17601473870,15,27470945326390,35,3,1,9409954341582,0,1,3,-8080309054194,39,4,1,9406434046808,0,2,35,14081179096,7,-10773745405592,43,4,1,9406434046808,0,2,35,14081179096,11,-10773745405592,47,5,1,9402913752034])) ++ ([0,3,43,17601473870,39,17601473870,15,-13467181756990,55,5,1,3912244981530,0,2,39,27470945326390,23,-13467181756990,63,6,1,3908724686756,0,3,55,21121768644,47,32965134391668,31,-16160618108388,77,4,1,3561377639423,0,1,13,4832990983236,79,5,1,5501229654827,0,2,77,-9699260077020,15,6041238729045] ++ ([95,6,1,7040589549,0,2,79,32965134391668,31,7249486474854,111,6,1,8194666006225,0,2,79,-16160618108388,47,7249486474854,127,7,1,2700476940947,0,3,111,38459323456946,95,-18854054459786,63,8457734220663,175,6,1,6702436811087,0,1,47,16202861645682,191,7,1,1208247745809,0,2,175,38459323456946] ++ [63,18903338586629,239,7,1,5494189065278,0,2,175,8457734220663,111,18903338586629,255,8,1,0,0,3,239,43953512522224,191,9665981966472,127,21603815527576])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255],27,255,-41974175263513,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4780186269554,0,26184610115736,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4776665974780,0,26181089820962,[(0, 3520294774)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,175,191,239,255]⟩] [⟨2,4776665974780,0,28124462131140,[(0, 3520294774)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6716517990184,0,32004166161948,[(2, -3879704030808),(1, -3879704030808)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4773145680006,0,26174049231414,[(1, 7040589548)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6712997695410,0,31993605277626,[(5, -5819556046212),(3, 10560884322)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4773145680006,0,29721345691740,[(1, 7040589548)],[9,11,13,15,31,43,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6712997695410,0,37484274048130,[(9, -5819556046212),(3, 10560884322)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4769625385232,0,29710784807418,[(9, 10560884322),(5, 10560884322)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6709477400636,0,37470192869034,[(13, -7759408061616),(11, 14081179096),(7, 14081179096)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1218808630132,0,10016849016514,[(7, 21976756261112)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1215288335358,0,9999247542644,[(23, 17601473870),(15, 27470945326390)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9409954341582,0,56075468827231,[(3, -8080309054194)],[35,39,43,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,9406434046808,0,56061387648135,[(35, 14081179096),(7, -10773745405592)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9406434046808,0,61552056418639,[(35, 14081179096),(11, -10773745405592)],[43,47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9402913752034,0,61534454944769,[(43, 17601473870),(39, 17601473870),(15, -13467181756990)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3912244981530,0,28590442321745,[(39, 27470945326390),(23, -13467181756990)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3908724686756,0,28569320553101,[(55, 21121768644),(47, 32965134391668),(31, -16160618108388)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,3561377639423,0,26015635382438,[(13, 4832990983236)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,5501229654827,0,35714895459458,[(77, -9699260077020),(15, 6041238729045)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7040589549,0,2749761067790,[(79, 32965134391668),(31, 7249486474854)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8194666006225,0,60063138984522,[(79, -16160618108388),(47, 7249486474854)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2700476940947,0,21603815527576,[(111, 38459323456946),(95, -18854054459786),(63, 8457734220663)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6702436811087,0,48125305423418,[(47, 16202861645682)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1208247745809,0,9665981966472,[(175, 38459323456946),(63, 18903338586629)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,5494189065278,0,43953512522224,[(175, 8457734220663),(111, 18903338586629)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 43953512522224),(191, 9665981966472),(127, 21603815527576)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(26, 187, 491099926117927),(25, 46, -1571629447034048),(24, 55, -479180663586174),(23, 18, -753410252288882),(22, 86, -1869508682811651),(21, 28, -1499751891142712),(20, 21, -246157109744859),(19, 10, -423574704695046),(18, 2, -74240125023266),(17, 37, -1117461761227593),(16, 8, -256196493133456),(15, 18, -1045061761911158),(14, 5, -279617176621919),(13, 5, -279617176621919),(12, 2, -107861336107482),(11, 11, -231978100189887),(10, 3, -73532497872517),(9, 8, -378265969350100),(8, 2, -83906106989738),(7, 3, -139462766655853),(6, 1, -41963614379191),(5, 3, -139462766655853),(4, 1, -41963614379191),(3, 2, -91700717999094),(2, 1, -41970654968739),(1, 1, -41970654968739),(0, 1, -41974175263513)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,18,[]⟩,⟨5,22,[]⟩,⟨7,16,[]⟩,⟨9,10,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,8,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04366

namespace NOTTKernel.R04366
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04366
