import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002877251696,[],[[757379067000400000,0,3,4],[168013785746500000,0,5,6],[7464311289930000000,1,7],[3596564620000000,1,0],[3596564620000000,1,1],[3596564620000000,1,2],[3596564620000000,1,3],[3596564620000000,1,4],[3596564620000000,1,5],[3596564620000000,1,6]]⟩
def wire : List Int := (([8,7,-10088125637449,21,0,0,0,748948724227,0,0,1,1,0,748589067765,0,1,0,359656462,2,1,0,748589067765,0,1,0,359656462,3,2,1,748229411303,0,2,2,719312924,1,719312924,5,2,1,748229411303,0,1,1,719312924,7,3,1,747869754841] ++ [0,2,5,1078969386,3,1078969386,11,3,1,747869754841,0,1,3,1078969386,15,4,1,747510098379,0,2,11,1438625848,7,1438625848,21,3,1,747869754841,0,1,5,7574869639390,23,4,1,747510098379,0,2,21,1438625848,7,7575229295852,31,5,1,747150441917,0,2]) ++ ([23,1798282310,15,1798282310,47,5,1,747150441917,0,1,15,1798282310,63,6,1,746790785455,0,2,47,2157938772,31,2157938772,85,4,1,747510098379,0,1,21,1681576483313,87,5,1,747150441917,0,2,85,1798282310,23,1681936139775,95,6,1,746790785455,0,2,87,2157938772] ++ ([31,1682295796237,127,7,1,746431128993,0,2,95,2517595234,63,2517595234,213,5,1,1078969386,0,1,85,3732155644965,215,6,1,719312924,0,2,213,2157938772,87,4478586773958,223,7,1,359656462,0,2,215,2517595234,95,5225017902951,255,8,1,0,0,2,223,2877251696] ++ [127,5971449031944])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255],21,255,-10088125637449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,748948724227,0,5981519412880,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩] [⟨1,748589067765,0,5981159756418,[(0, 359656462)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,748589067765,0,5981159756418,[(0, 359656462)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,748229411303,0,5980440443494,[(2, 719312924),(1, 719312924)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,748229411303,0,5980440443494,[(1, 719312924)],[5,7,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,747869754841,0,5979361474108,[(5, 1078969386),(3, 1078969386)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,747869754841,0,5979361474108,[(3, 1078969386)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,747510098379,0,5977922848260,[(11, 1438625848),(7, 1438625848)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,747869754841,0,5421284913980,[(5, 7574869639390)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,747510098379,0,5977922848260,[(21, 1438625848),(7, 7575229295852)],[23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,747150441917,0,5976124565950,[(23, 1798282310),(15, 1798282310)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,747150441917,0,5976124565950,[(15, 1798282310)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,746790785455,0,5973966627178,[(47, 2157938772),(31, 2157938772)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,747510098379,0,3739708430667,[(21, 1681576483313)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,747150441917,0,4483981620888,[(85, 1798282310),(23, 1681936139775)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,746790785455,0,5227895154647,[(87, 2157938772),(31, 1682295796237)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,746431128993,0,5971449031944,[(95, 2517595234),(63, 2517595234)],[127,255]⟩]) (HAppend.hAppend (List.replicate 85 (default : Site)) (HAppend.hAppend [⟨17,1078969386,0,7552785702,[(85, 3732155644965)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,719312924,0,5394846930,[(213, 2157938772),(87, 4478586773958)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,359656462,0,2877251696,[(215, 2517595234),(95, 5225017902951)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 2877251696),(127, 5971449031944)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223]⟩
def initial : Sparse.Cells := [(20, 48, 51929797376273),(19, 20, 44876017915723),(18, 6, 21152635592917),(17, 1, 2901555099605),(16, 28, -160204338467802),(15, 14, -49441973889912),(14, 5, -4144011315250),(13, 1, -830600545360),(12, 14, -110832857244442),(11, 5, -50413653952595),(10, 9, -60449414434655),(9, 4, -10042953611300),(8, 1, -2512177028673),(7, 5, -50422645364145),(6, 2, -20171935397354),(5, 3, -30257903096031),(4, 1, -10087046668063),(3, 2, -20174093336126),(2, 1, -10087765980987),(1, 1, -10087765980987),(0, 1, -10088125637449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,33,[]⟩,⟨5,19,[]⟩,⟨7,13,[]⟩,⟨11,19,[13]⟩]
def batchB004 : List Choice := [⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨47,6,[1]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09399

namespace NOTTKernel.R09399
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09399
