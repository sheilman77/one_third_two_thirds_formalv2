import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022051928187,[],[[47377470152740000,7,5,6],[1236784545065000000000,5,6,8],[26225298472600000,26,7,20000,163707],[175048123510450000000,26,8,20,177],[24502142430000000,1,0],[24502142430000000,1,1],[24502142430000000,1,2],[24502142430000000,1,3],[24502142430000000,1,4],[24502142430000000,1,5],[24502142430000000,1,6],[24502142430000000,1,7],[24502142430000000,1,8]]⟩
def wire : List Int := (([9,1,-33838652653557,22,0,0,0,4047520367847,0,0,1,1,1,4045070153604,0,1,0,2450214243,2,1,1,4045070153604,0,1,0,2450214243,3,2,1,4042619939361,0,2,2,4900428486,1,4900428486,5,2,1,4042619939361,0,1,1,4900428486,7,3,1,4040169725118] ++ [0,2,5,7350642729,3,7350642729,11,3,1,4040169725118,0,1,3,7350642729,15,4,1,6452071076587,0,2,11,-9647605405876,7,-9647605405876,21,3,1,4040169725118,0,1,5,7350642729,23,4,1,4037719510875,0,2,21,9800856972,7,9800856972,31,5,1,6449620862344,0,2]) ++ ([23,-12059506757345,15,12251071215,47,5,1,534306826424,0,1,15,29588821250815,63,6,1,531856612181,0,2,47,14701285458,31,35506585500978,79,5,1,8713798787488,0,1,15,-11308638554505,95,6,1,8711348573245,0,2,79,14701285458,31,-13570366265406,111,6,1,2796034537325,0,2,79,35506585500978] ++ ([47,-13570366265406,127,7,1,2793584323082,0,3,111,17151499701,95,41424349751141,63,-15832093976307,191,7,1,4900428486,0,1,63,3688693285865,255,8,1,2266628139387,0,2,191,-18093821687208,127,4215649469560,351,7,1,6444720433858,0,1,95,15866396975709,383,8,1,526956183695,0,2,351,47342114001304] ++ [127,18133025115096,511,9,1,0,0,2,383,4742605653255,255,20399653254483])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511],22,511,-33838652653557,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4047520367847,0,25965143268995,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] [⟨1,4045070153604,0,25962693054752,[(0, 2450214243)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,4045070153604,0,25962693054752,[(0, 2450214243)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨3,4042619939361,0,25957792626266,[(2, 4900428486),(1, 4900428486)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4042619939361,0,25957792626266,[(1, 4900428486)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4040169725118,0,25950441983537,[(5, 7350642729),(3, 7350642729)],[7,15,23,31,47,63,79,95,111,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4040169725118,0,25950441983537,[(3, 7350642729)],[11,15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6452071076587,0,35598047389413,[(11, -9647605405876),(7, -9647605405876)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4040169725118,0,29451404453745,[(5, 7350642729)],[21,23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4037719510875,0,29441603596773,[(21, 9800856972),(7, 9800856972)],[23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6449620862344,0,41501110354118,[(23, -12059506757345),(15, 12251071215)],[31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,534306826424,0,6009226138598,[(15, 29588821250815)],[47,63,111,127,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,531856612181,0,5994524853140,[(47, 14701285458),(31, 35506585500978)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,8713798787488,0,58399367769030,[(15, -11308638554505)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8711348573245,0,64299980519492,[(79, 14701285458),(31, -13570366265406)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2796034537325,0,22892782268052,[(79, 35506585500978),(47, -13570366265406)],[111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2793584323082,0,22875630768351,[(111, 17151499701),(95, 41424349751141),(63, -15832093976307)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,4900428486,0,2305831567275,[(63, 3688693285865)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,2266628139387,0,20399653254483,[(191, -18093821687208),(127, 4215649469560)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6444720433858,0,52084719654559,[(95, 15866396975709)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,526956183695,0,4742605653255,[(351, 47342114001304),(127, 18133025115096)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 4742605653255),(255, 20399653254483)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(21, 104, 247581578630832),(20, 52, -45272261834124),(19, 14, -574622366531526),(18, 52, -1014543622737420),(17, 14, -98930353265286),(16, 38, -822494445694502),(15, 10, -233633558080340),(14, 14, -796751924191452),(13, 5, -273900976642400),(12, 14, -150572059267396),(11, 5, -69413677615800),(10, 9, -400791157587688),(9, 4, -135256602044508),(8, 1, -33823951368099),(7, 5, -217357783869875),(6, 2, -67647902736198),(5, 3, -101471854104297),(4, 1, -33831302010828),(3, 2, -67662604021656),(2, 1, -33836202439314),(1, 1, -33836202439314),(0, 1, -33838652653557)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,20,[]⟩,⟨3,19,[]⟩,⟨5,19,[]⟩]
def batchB004 : List Choice := [⟨7,17,[]⟩,⟨11,16,[]⟩,⟨15,15,[]⟩,⟨21,7,[]⟩,⟨23,6,[]⟩,⟨31,5,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def batchB016 : List Choice := [⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB016))
end NOTTKernel.R07162

namespace NOTTKernel.R07162
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07162
