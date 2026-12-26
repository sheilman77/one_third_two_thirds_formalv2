import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029989523790,[],[[42107922605640000,7,5,6],[789207739436000,28,4,7,3],[25000000000000000000,32,8,200,1849,9245,3],[33321693100000000,1,0],[33321693100000000,1,1],[33321693100000000,1,2],[33321693100000000,1,3],[33321693100000000,1,4],[33321693100000000,1,5],[33321693100000000,1,6],[33321693100000000,1,7],[33321693100000000,1,8]]⟩
def wire : List Int := (([9,7,-43233007724978,19,0,0,0,5029989523789,0,0,1,1,0,5026657354479,0,1,0,3332169310,2,1,0,5026657354479,0,1,0,3332169310,3,2,1,5023325185169,0,2,2,6664338620,1,6664338620,5,2,1,5023325185169,0,1,1,6664338620,7,3,1,5019993015859] ++ [0,2,5,9996507930,3,9996507930,15,4,1,6063253262913,0,1,7,-4173040988216,31,5,1,5270713354167,0,1,15,3962699543730,47,5,1,802536416676,0,1,15,26303584231185,63,6,1,9996507930,0,2,47,4755239452476,31,31564301077422,79,5,1,10270713354167,0,1,15,-21037300456270]) ++ ([95,6,1,9478173445421,0,2,79,4755239452476,31,-25244760547524,111,6,1,5009996507930,0,2,79,31564301077422,47,-25244760547524,127,7,1,4217456599184,0,3,111,5547779361222,95,36825017923659,63,-29452220638778,159,6,1,6056588924293,0,1,31,-4715253420756,191,7,1,795872078056,0,2,159,36825017923659] ++ [63,-5501128990882,223,7,1,10264049015547,0,2,159,-29452220638778,95,-5501128990882,255,8,1,5003332169310,0,3,223,42085734769896,191,-33659680730032,127,-6287004561008,511,9,1,0,0,1,255,45029989523790]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,511],19,511,-43233007724978,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5029989523789,0,32774955514181,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨1,5026657354479,0,32771623344871,[(0, 3332169310)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5026657354479,0,32771623344871,[(0, 3332169310)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨3,5023325185169,0,32764959006251,[(2, 6664338620),(1, 6664338620)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5023325185169,0,32764959006251,[(1, 6664338620)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5019993015859,0,32754962498321,[(5, 9996507930),(3, 9996507930)],[7,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6063253262913,0,36928003486537,[(7, -4173040988216)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5270713354167,0,37433480880298,[(15, 3962699543730)],[31,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,802536416676,0,10624419255352,[(15, 26303584231185)],[47,63,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,9996507930,0,5869179802876,[(47, 4755239452476),(31, 31564301077422)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,10270713354167,0,75855065401426,[(15, -21037300456270)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,9478173445421,0,75568002886441,[(79, 4755239452476),(31, -25244760547524)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5009996507930,0,44290764324004,[(79, 31564301077422),(47, -25244760547524)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4217456599184,0,38742984962782,[(111, 5547779361222),(95, 36825017923659),(63, -29452220638778)],[127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6056588924293,0,48195326717417,[(31, -4715253420756)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,795872078056,0,11370308793758,[(159, 36825017923659),(63, -5501128990882)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,10264049015547,0,87115724293686,[(159, -29452220638778),(95, -5501128990882)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,5003332169310,0,45029989523790,[(223, 42085734769896),(191, -33659680730032),(127, -6287004561008)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 45029989523790)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(18, 36, 115850689289358),(17, 36, -1505228933567082),(16, 9, -662787964791474),(15, 9, -151506410166960),(14, 3, -144415828723080),(13, 18, -653602962869280),(12, 6, -249558861269565),(11, 6, -397008700206768),(10, 3, -205270068460812),(9, 6, -84558861269565),(8, 3, -63247414398447),(7, 3, -130270068460812),(6, 3, -142158167092002),(5, 3, -129639044127354),(4, 1, -43223011217048),(3, 2, -86446022434096),(2, 1, -43229675555668),(1, 1, -43229675555668),(0, 1, -43233007724978)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,18,[]⟩,⟨7,17,[]⟩,⟨15,16,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩]
def batchB006 : List Choice := [⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10584

namespace NOTTKernel.R10584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10584
