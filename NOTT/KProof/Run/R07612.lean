import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032937982192,[],[[50000000000000000,7,5,6],[168243697479000000000,5,6,7],[241587815126050000000,25,7,20,173],[41172477740000000,1,0],[41172477740000000,1,1],[41172477740000000,1,2],[41172477740000000,1,3],[41172477740000000,1,4],[41172477740000000,1,5],[41172477740000000,1,6],[41172477740000000,1,7]]⟩
def wire : List Int := (([8,1,-40321958602485,18,0,0,0,4864694284713,0,0,1,1,1,4860577036939,0,1,0,4117247774,2,1,1,4860577036939,0,1,0,4117247774,3,2,1,4856459789165,0,2,2,8234495548,1,8234495548,5,2,1,4856459789165,0,1,1,8234495548,7,3,1,4852342541391] ++ [0,2,5,12351743322,3,12351743322,15,4,1,6259218991096,0,1,7,-5627505798820,21,3,1,4852342541391,0,1,5,12351743322,23,4,1,4848225293617,0,2,21,16468991096,7,16468991096,31,5,1,6255101743322,0,2,23,-7034382248525,15,20586238870,47,5,1,12351743322,0,1]) ++ ([15,31234336238870,63,6,1,8234495548,0,2,47,24703486644,31,37481203486644,79,5,1,10918614348364,0,1,15,-23296976786340,95,6,1,10914497100590,0,2,79,24703486644,31,-27956372143608,111,6,1,4671747100590,0,2,79,37481203486644,47,-27956372143608,127,7,1,4667629852816,0,3,111,28820734418] ++ [95,43728070734418,63,-32615767500876,223,7,1,6246867247774,0,1,95,32673408969712,255,8,1,0,0,2,223,49974937982192,127,37341038822528]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255],18,255,-40321958602485,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4864694284713,0,30381508734990,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩] [⟨1,4860577036939,0,30377391487216,[(0, 4117247774)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,4860577036939,0,30377391487216,[(0, 4117247774)],[2,3,7,15,23,31,47,63,79,95,111,127,223,255]⟩] [⟨3,4856459789165,0,30369156991668,[(2, 8234495548),(1, 8234495548)],[3,7,15,23,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4856459789165,0,30369156991668,[(1, 8234495548)],[5,7,15,21,23,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4852342541391,0,30356805248346,[(5, 12351743322),(3, 12351743322)],[7,15,23,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6259218991096,0,35984311047166,[(7, -5627505798820)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,4852342541391,0,35188561550867,[(5, 12351743322)],[21,23,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4848225293617,0,35172092559771,[(21, 16468991096),(7, 16468991096)],[23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,6255101743322,0,42206474808296,[(23, -7034382248525),(15, 20586238870)],[31,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,12351743322,0,4749974808296,[(15, 31234336238870)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,8234495548,0,4725271321652,[(47, 24703486644),(31, 37481203486644)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,10918614348364,0,74851063043590,[(15, -23296976786340)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10914497100590,0,81069109556946,[(79, 24703486644),(31, -27956372143608)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,4671747100590,0,37369859556946,[(79, 37481203486644),(47, -27956372143608)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4667629852816,0,37341038822528,[(111, 28820734418),(95, 43728070734418),(63, -32615767500876)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨16,6246867247774,0,49974937982192,[(95, 32673408969712)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 49974937982192),(127, 37341038822528)],[255]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(17, 36, 116364695526482),(16, 10, -403524815471660),(15, 26, -950726878209506),(14, 6, -223161993101268),(13, 10, -730258905168780),(12, 3, -207665213103003),(11, 10, -108601936681386),(10, 3, -44071274027373),(9, 7, -326973197520453),(8, 4, -161123144498980),(7, 1, -40297255115841),(6, 3, -137774282743983),(5, 3, -120891765347523),(4, 1, -40309606859163),(3, 2, -80619213718326),(2, 1, -40317841354711),(1, 1, -40317841354711),(0, 1, -40321958602485)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07612

namespace NOTTKernel.R07612
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07612
