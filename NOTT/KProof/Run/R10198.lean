import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10087444207896,[],[[37452933631050000,7,5,6],[25109305259870000000,1,7],[2500000000000000000000,5,6,7],[1254706636895000,28,4,6,5],[109305259870000000,1,0],[109305259870000000,1,1],[109305259870000000,1,2],[109305259870000000,1,3],[109305259870000000,1,4],[109305259870000000,1,5],[109305259870000000,1,6]]⟩
def wire : List Int := (([8,7,-20172361300198,20,0,0,0,2587444207895,0,0,1,1,0,2576513681908,0,1,0,10930525987,2,1,0,2576513681908,0,1,0,10930525987,3,2,1,5996475821321,0,2,2,-6839924278826,1,-6839924278826,5,2,1,2565583155921,0,1,1,21861051974,7,3,1,5985545295334] ++ [0,2,5,-10259886418239,3,32791577961,15,4,1,5974614769347,0,1,7,43722103948,23,4,1,4719908132452,0,1,7,5062548651528,31,5,1,4708977606465,0,2,23,54652629935,15,6328185814410,47,5,1,1287498214856,0,1,15,23435582772455,63,6,1,21861051974,0,2,47,7593822977292]) ++ ([31,28122699326946,67,3,1,5985545295334,0,1,3,32791577961,71,4,1,5974614769347,0,2,67,43722103948,7,43722103948,79,5,1,5963684243360,0,2,71,54652629935,15,54652629935,87,5,1,4708977606465,0,2,71,6328185814410,23,54652629935,95,6,1,4698047080478,0,3,87,65583155922] ++ [79,7593822977292,31,65583155922,111,6,1,1276567688869,0,2,79,28122699326946,47,65583155922,127,7,1,10930525987,0,3,111,8859460140174,95,32809815881437,63,76513681909,239,7,1,1265637162882,0,1,111,76513681909,255,8,1,0,0,2,239,10125097303056,127,87444207896]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,239,255],20,255,-20172361300198,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2587444207895,0,21009990903222,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,239,255]⟩] [⟨1,2576513681908,0,20999060377235,[(0, 10930525987)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2576513681908,0,24429953042635,[(0, 10930525987)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,239,255]⟩] [⟨3,5996475821321,0,31269877321461,[(2, -6839924278826),(1, -6839924278826)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2565583155921,0,20977199325261,[(1, 21861051974)],[5,7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5985545295334,0,31237085743500,[(5, -10259886418239),(3, 32791577961)],[7,15,23,31,47,63,71,79,87,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5974614769347,0,31193363639552,[(7, 43722103948)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4719908132452,0,28341309846686,[(7, 5062548651528)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4708977606465,0,28286657216751,[(23, 54652629935),(15, 6328185814410)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,1287498214856,0,7757780867097,[(15, 23435582772455)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,21861051974,0,163957889805,[(47, 7593822977292),(31, 28122699326946)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,5985545295334,0,37167978408899,[(3, 32791577961)],[67,71,79,87,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5974614769347,0,37124256304951,[(67, 43722103948),(7, 43722103948)],[71,79,87,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5963684243360,0,37069603675016,[(71, 54652629935),(15, 54652629935)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4708977606465,0,32962843245255,[(71, 6328185814410),(23, 54652629935)],[87,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4698047080478,0,32897260089333,[(87, 65583155922),(79, 7593822977292),(31, 65583155922)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,1276567688869,0,8946904348070,[(79, 28122699326946),(47, 65583155922)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10930525987,0,87444207896,[(111, 8859460140174),(95, 32809815881437),(63, 76513681909)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨18,1265637162882,0,10125097303056,[(111, 76513681909)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 10125097303056),(127, 87444207896)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,239]⟩
def initial : Sparse.Cells := [(19, 53, 488415394674316),(18, 11, -9701969137430),(17, 42, 383068636746498),(16, 11, -10543619638429),(15, 22, -469759535536122),(14, 8, -175399149695229),(13, 8, -221823295260344),(12, 5, -138055099521040),(11, 2, -53937126950152),(10, 9, 43413157850340),(9, 3, -13898668461419),(8, 6, -134205838581793),(7, 3, -69148937136044),(6, 3, -84205416778784),(5, 3, -84336583090628),(4, 1, -20139569722237),(3, 2, -54002710106074),(2, 1, -20161430774211),(1, 1, -20161430774211),(0, 1, -20172361300198)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10198

namespace NOTTKernel.R10198
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10198
