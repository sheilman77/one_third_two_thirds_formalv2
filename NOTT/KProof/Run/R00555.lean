import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016980913229,[],[[505310261929600000,0,2,3],[167728769368200000,0,4,5],[11159130160590000,7,2,3],[10377836549040000,7,5,6],[55795650802950000000,25,6,20,157],[24258447470000000,1,0],[24258447470000000,1,1],[24258447470000000,1,2],[24258447470000000,1,3],[24258447470000000,1,4],[24258447470000000,1,5],[24258447470000000,1,6]]⟩
def wire : List Int := (([7,4,-10379362082498,25,0,0,0,1132893929286,0,0,1,1,1,1407828264681,0,1,0,-274934335395,2,1,1,1130468084539,0,1,0,2425844747,3,2,1,1405402419934,0,2,2,-549868670790,1,4851689494,5,2,1,12129223734,0,1,1,2791398081894,7,3,1,9703378987] ++ ([0,2,5,7277534241,3,4187097122841,9,2,1,2779256563420,0,1,1,2310246021818,11,3,1,2776830718673,0,2,9,7277534241,3,938817723079,13,3,1,1383557522473,0,2,9,4187097122841,5,-4114284896217,15,4,1,1381131677726,0,3,13,9703378988,11,5582796163788,7,-5485713194956,18,2] ++ [1,1128042239792,0,1,2,4851689494,19,3,1,1402976575187,0,2,18,-824803006185,3,7277534241,23,4,1,7277534240,0,2,19,5582796163788,7,9703378988,27,4,1,2774404873926,0,2,19,-432610575660,11,9703378988,31,5,1,1378705832979,0,3,27,6978495204735,23,-6857141493695,15,12129223735])) ++ ([47,5,1,82981050649,0,1,15,8168040829067,63,6,1,80555205902,0,2,47,14555068482,31,7788903762462,73,3,1,2698701357518,0,1,9,241665617706,75,4,1,2696275512771,0,2,73,9703378988,11,322220823608,77,4,1,1303002316571,0,2,73,5582796163788,13,322220823608,79,5] ++ ([1,1300576471824,0,3,77,12129223735,75,6978495204735,15,402776029510,91,5,1,2693849668024,0,2,75,12129223735,27,402776029510,95,6,1,1298150627077,0,3,91,8374194245682,79,14555068482,31,483331235412,111,6,1,2425844747,0,2,79,9466191456144,47,483331235412,127,7,1,0,0,3] ++ [111,16980913229,95,9087054389539,63,563886441314])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,73,75,77,79,91,95,111,127],25,127,-10379362082498,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1132893929286,0,4029093369809,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩] [⟨1,1407828264681,0,4304027705204,[(0, -274934335395)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,1130468084539,0,5142580541120,[(0, 2425844747)],[2,3,7,11,15,18,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,1405402419934,0,5692449211910,[(2, -549868670790),(1, 4851689494)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,12129223734,0,1512629623310,[(1, 2791398081894)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,9703378987,0,1505352089069,[(5, 7277534241),(3, 4187097122841)],[7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2779256563420,0,12561719929340,[(1, 2310246021818)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2776830718673,0,13947715591299,[(9, 7277534241),(3, 938817723079)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1383557522473,0,8374622806499,[(9, 4187097122841),(5, -4114284896217)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1381131677726,0,8364919427511,[(13, 9703378988),(11, 5582796163788),(7, -5485713194956)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,1128042239792,0,6253641867684,[(2, 4851689494)],[18,19,23,27,31,63,91,95,127]⟩] [⟨11,1402976575187,0,7078444873869,[(18, -824803006185),(3, 7277534241)],[19,23,27,31,63,91,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7277534240,0,1495648710081,[(19, 5582796163788),(7, 9703378988)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2774404873926,0,15331285408511,[(19, -432610575660),(11, 9703378988)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1378705832979,0,8352790203776,[(27, 6978495204735),(23, -6857141493695),(15, 12129223735)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,82981050649,0,500312148641,[(15, 8168040829067)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,80555205902,0,563886441314,[(47, 14555068482),(31, 7788903762462)],[63,127]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨17,2698701357518,0,14696534845544,[(9, 241665617706)],[73,75,77,79,91,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2696275512771,0,16080104662756,[(73, 9703378988),(11, 322220823608)],[75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,1303002316571,0,9113738681756,[(73, 5582796163788),(13, 322220823608)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,1300576471824,0,9101609458021,[(77, 12129223735),(75, 6978495204735),(15, 402776029510)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,2693849668024,0,17461248635221,[(75, 12129223735),(27, 402776029510)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,1298150627077,0,9087054389539,[(91, 8374194245682),(79, 14555068482),(31, 483331235412)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,2425844747,0,16980913229,[(79, 9466191456144),(47, 483331235412)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(111, 16980913229),(95, 9087054389539),(63, 563886441314)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,73,75,77,79,91,95,111]⟩
def initial : Sparse.Cells := [(24, 96, 226359410426337),(23, 23, 59372647457009),(22, 45, -251239525780398),(21, 10, -94758923674705),(20, 15, -86914656814373),(19, 3, -18009283472815),(18, 4, -35161405981173),(17, 1, -8102384778369),(16, 28, -6870540140588),(15, 8, 427782545926),(14, 20, -163192838483610),(13, 6, -62062690765532),(12, 6, -37038759687588),(11, 3, -32758582122900),(10, 1, -10372084548257),(9, 8, -64916544086610),(8, 2, -16134136505450),(7, 3, -28035387052616),(6, 1, -8344050396075),(5, 3, -21057676193016),(4, 1, -7862898335999),(3, 2, -21576249636940),(2, 1, -10376936237751),(1, 1, -10654296417893),(0, 1, -10379362082498)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,50,[]⟩,⟨2,27,[]⟩,⟨3,14,[]⟩]
def batchB003 : List Choice := [⟨5,39,[1,19,21,29,33]⟩,⟨7,8,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00555

namespace NOTTKernel.R00555
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00555
