import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,23,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000884949016,[],[[335153918326800000,0,1,2],[630620439721500000,0,2,3],[7329791452300000,0,6,7],[268958504994000000,27,8688],[1106186270000000,1,0],[1106186270000000,1,1],[1106186270000000,1,2],[1106186270000000,1,3],[1106186270000000,1,4],[1106186270000000,1,5],[1106186270000000,1,6],[1106186270000000,1,7]]⟩
def wire : List Int := (([8,6,-5589145849507,19,0,0,0,269843454010,-1613751029964,0,1,1,0,269732835383,-1613751029964,1,0,110618627,2,1,1,269732835383,0,1,0,110618627,3,2,1,269622216756,0,2,2,221237254,1,221237254,5,2,1,269622216756,-1613751029964,1,1,3351760420522,7,3,1,269511598129] ++ [0,2,5,331855881,3,331855881,9,2,1,269622216756,-1613751029964,1,1,6306425634469,11,3,1,269511598129,0,2,9,331855881,3,6306536253096,13,3,1,269511598129,-1613751029964,2,9,3351871039149,5,331855881,15,4,1,269400979502,0,3,13,442474508,11,442474508,7,442474508,23,4]) ++ ([1,269400979502,0,1,7,442474508,31,5,1,269290360875,0,2,23,553093135,15,553093135,47,5,1,269290360875,0,1,15,553093135,63,6,1,269179742248,0,2,47,663711762,31,663711762,87,5,1,269290360875,0,1,23,553093135,95,6,1,269179742248,0,2] ++ [87,663711762,31,663711762,127,7,1,269069123621,0,2,95,774330389,63,774330389,191,7,1,110618627,0,1,63,1956781779870,255,8,1,0,0,2,191,884949016,127,2152552988968]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,191,255],19,255,-5589145849507,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,269843454010,-1613751029964,1959989720053,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,191,255]⟩] [⟨1,269732835383,-1613751029964,1959879101426,[(0, 110618627)],[1,3,5,7,9,11,13,15,23,31,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,269732835383,0,1959879101426,[(0, 110618627)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255]⟩] [⟨3,269622216756,0,1959657864172,[(2, 221237254),(1, 221237254)],[3,7,11,15,23,31,47,63,87,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,269622216756,-1613751029964,1959657864172,[(1, 3351760420522)],[5,7,13,15,23,31,47,63,87,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,269511598129,0,1959326008291,[(5, 331855881),(3, 331855881)],[7,15,23,31,47,63,87,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,269622216756,-1613751029964,1959657864172,[(1, 6306425634469)],[9,11,13,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,269511598129,0,1959326008291,[(9, 331855881),(3, 6306536253096)],[11,15,31,47,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,269511598129,-1613751029964,1959326008291,[(9, 3351871039149),(5, 331855881)],[13,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,269400979502,0,1958883533783,[(13, 442474508),(11, 442474508),(7, 442474508)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,269400979502,0,1958883533783,[(7, 442474508)],[23,31,63,87,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,269290360875,0,1958330440648,[(23, 553093135),(15, 553093135)],[31,63,95,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,269290360875,0,1958330440648,[(15, 553093135)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,269179742248,0,1957666728886,[(47, 663711762),(31, 663711762)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,269290360875,0,2153991031119,[(23, 553093135)],[87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,269179742248,0,2153327319357,[(87, 663711762),(31, 663711762)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,269069123621,0,2152552988968,[(95, 774330389),(63, 774330389)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,110618627,0,884949016,[(63, 1956781779870)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 884949016),(127, 2152552988968)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,87,95,127,191]⟩
def initial : Sparse.Cells := [(18, 52, 7544013180327),(17, 19, 4939628969666),(16, 33, -68446678456587),(15, 14, -36233006511560),(14, 3, -13410920527038),(13, 19, -32239224847864),(12, 8, -9420457422152),(11, 11, -22831377949190),(10, 3, -13412579806443),(9, 8, -9424882167232),(8, 2, -1395183571667),(7, 3, 2153166778410),(6, 1, -896360626375),(5, 3, -13413907229967),(4, 1, -3851025840322),(3, 2, -11177627987252),(2, 1, -5589035230880),(1, 1, -7202786260844),(0, 1, -7202896879471)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,127,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩,⟨5,39,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,10,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 5970327493928387409203479343185926879495133692637229504212227988127754696462879066770349624778535199903782192615186695599982728285563950786076771169223748300670104935796246541699949154365494660047619884001687389076860558996735767928274368330345278692205476082300688311050235362267630596719025397611159217370748506244577943746930708776206899279244159890843441648054149344926875890187537555463435382698530226907546185059754144981641247339039787919302838790518442655762)] 9 29414225289541282069859014658)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 5970327493928387409203479343185926879495133692637229504212227988127754696462879066770349624778535199903782192615186695599982728285563950786076771169223748300670104935796246541699949154365494660047619884001687389076860558996735767928274368330345278692205476082300688311050235362267630596719025397611159217370748506244577943746930708776206899279244159890843441648054149344926875890187537555463435382698530226907546185059754144981641247339039787919302838790518442655762)] 7 7012897798905678288903)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 127 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R06346

namespace NOTTKernel.R06346
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,23,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06346
