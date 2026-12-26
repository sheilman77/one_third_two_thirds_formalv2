import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072450937041,[],[[35456473096950000,7,4,5],[2343962807072000000000,5,5,6],[1454352690305000,12,2,5],[132801859646400000000,25,6,20,157],[103501338630000000,1,0],[103501338630000000,1,1],[103501338630000000,1,2],[103501338630000000,1,3],[103501338630000000,1,4],[103501338630000000,1,5],[103501338630000000,1,6]]⟩
def wire : List Int := (([7,4,-16776994973428,27,0,0,0,2728488129968,0,0,1,1,1,2718137996105,0,1,0,10350133863,2,1,1,5943371442002,0,1,0,-3214883312034,3,2,1,5933021308139,0,2,2,20700267726,1,-6429766624068,5,2,1,1253435171937,0,1,1,2929405648336,7,3,1,4468318483971] ++ ([0,2,5,-9644649936102,3,4394108472504,9,2,1,2707787862242,0,1,1,20700267726,11,3,1,5922671174276,0,2,9,-9644649936102,3,31050401589,13,3,1,1243085038074,0,2,9,4394108472504,5,31050401589,15,4,1,4457968350108,0,3,13,-12859533248136,11,5858811296672,7,41400535452,18,2] ++ [1,1506103359620,0,1,2,8874536164764,19,3,1,1495753225757,0,2,18,31050401589,3,13311804247146,23,4,1,31050401589,0,2,19,5858811296672,7,17749072329528,27,4,1,1485403091894,0,2,19,41400535452,11,17749072329528,31,5,1,20700267726,0,3,27,7323514120840,23,51750669315,15,22186340411910])) ++ ([34,2,1,6245095693995,0,1,2,-603448503986,35,3,1,6234745560132,0,2,34,31050401589,3,-905172755979,39,4,1,4770042735964,0,2,35,5858811296672,7,-1206897007972,43,4,1,6224395426269,0,2,35,41400535452,11,-1206897007972,47,5,1,4759692602101,0,3,43,7323514120840,39,51750669315] ++ ([15,-1508621259965,50,3,1,1807827611613,0,2,34,13311804247146,18,-905172755979,51,4,1,1797477477750,0,3,50,41400535452,35,17749072329528,19,-1206897007972,55,5,1,332774653582,0,3,51,7323514120840,39,22186340411910,23,-1508621259965,59,5,1,1787127343887,0,3,51,51750669315,43,22186340411910,27,-1508621259965] ++ [63,6,1,322424519719,0,4,59,8788216945008,55,62100803178,47,26623608494292,31,-1810345511958,111,6,1,4437268082382,0,1,47,1934547118314,127,7,1,0,0,2,111,31060876576674,63,2256971638033])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127],27,127,-16776994973428,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2728488129968,0,11542554971015,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127]⟩] [⟨1,2718137996105,0,11532204837152,[(0, 10350133863)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩]) (HAppend.hAppend [⟨2,5943371442002,0,15262774658415,[(0, -3214883312034)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨3,5933021308139,0,19668992339208,[(2, 20700267726),(1, -6429766624068)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1253435171937,0,8602799188816,[(1, 2929405648336)],[5,7,13,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4468318483971,0,18247449124918,[(5, -9644649936102),(3, 4394108472504)],[7,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2707787862242,0,14167541762353,[(1, 20700267726)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5922671174276,0,25519212576443,[(9, -9644649936102),(3, 31050401589)],[11,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1243085038074,0,9773433289849,[(9, 4394108472504),(5, 31050401589)],[13,15,31,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4457968350108,0,22632966537985,[(13, -12859533248136),(11, 5858811296672),(7, 41400535452)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1506103359620,0,6388238493651,[(2, 8874536164764)],[18,19,23,27,31,50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨11,1495753225757,0,6357188092062,[(18, 31050401589),(3, 13311804247146)],[19,23,27,31,51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,31050401589,0,498376795390,[(19, 5858811296672),(7, 17749072329528)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1485403091894,0,7770140246915,[(19, 41400535452),(11, 17749072329528)],[27,31,59,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,20700267726,0,446626126075,[(27, 7323514120840),(23, 51750669315),(15, 22186340411910)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,6245095693995,0,22995791344649,[(2, -603448503986)],[34,35,39,43,47,50,51,55,59,63,111,127]⟩] (HAppend.hAppend [⟨16,6234745560132,0,27391658891579,[(34, 31050401589),(3, -905172755979)],[35,39,43,47,51,55,59,63,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4770042735964,0,24505412853121,[(35, 5858811296672),(7, -1206897007972)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6224395426269,0,33231528994951,[(35, 41400535452),(11, -1206897007972)],[43,47,59,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,4759692602101,0,28880580132325,[(43, 7323514120840),(39, 51750669315),(15, -1508621259965)],[47,63,111,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1807827611613,0,9683987097503,[(34, 13311804247146),(18, -905172755979)],[50,51,55,59,63,127]⟩] (HAppend.hAppend [⟨21,1797477477750,0,9642586562051,[(50, 41400535452),(35, 17749072329528),(19, -1206897007972)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,332774653582,0,2319072441211,[(51, 7323514120840),(39, 22186340411910),(23, -1508621259965)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1787127343887,0,11045188583041,[(51, 51750669315),(43, 22186340411910),(27, -1508621259965)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,322424519719,0,2256971638033,[(59, 8788216945008),(55, 62100803178),(47, 26623608494292),(31, -1810345511958)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨25,4437268082382,0,31060876576674,[(47, 1934547118314)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 31060876576674),(63, 2256971638033)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,111]⟩
def initial : Sparse.Cells := [(26, 100, 636047141830075),(25, 20, -338642753874865),(24, 80, 172914633128820),(23, 20, -120578595486845),(22, 20, -4230380262445),(21, 8, -62769194470779),(20, 2, -19306037418979),(19, 20, -377333696241145),(18, 6, -138534783984878),(17, 6, -109447730178778),(16, 3, -65542211381186),(15, 1, -20595326789448),(14, 20, 1785690508855),(13, 6, -43754937297378),(12, 6, -14667883491278),(11, 3, -27630272706186),(10, 1, -11117342120698),(9, 8, -161533800738699),(8, 2, -26158024888975),(7, 3, -69496083186132),(6, 1, -16745944571839),(5, 3, -57861261663692),(4, 1, -13837239191229),(3, 2, -43167589481369),(2, 1, -19991878285462),(1, 1, -16766644839565),(0, 1, -16776994973428)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,2,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,15,[]⟩,⟨19,4,[]⟩,⟨23,5,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00444

namespace NOTTKernel.R00444
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00444
