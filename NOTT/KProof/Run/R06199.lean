import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,127,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001940723981,[],[[873042911964400000,0,1,2],[34749024990800000,0,7,8],[3680637335000000,3,7,8,7],[3980747029550000,7,8,9],[487199554144000000,27,10450],[1940723980000000,1,0],[1940723980000000,1,1],[1940723980000000,1,2],[1940723980000000,1,3],[1940723980000000,1,4],[1940723980000000,1,5],[1940723980000000,1,6],[1940723980000000,1,7],[1940723980000000,1,8],[1940723980000000,1,9]]⟩
def wire : List Int := ((([10,6,-7902059168543,36,0,0,0,489140278122,-2923197324864,0,1,1,0,488946205724,-2923197324864,1,0,194072398,2,1,1,488946205724,0,1,0,194072398,3,2,1,488752133326,0,2,2,388144796,1,388144796,5,2,1,488752133326,-2923197324864,1,1,8730817264440,7,3,1,488558060928] ++ [0,2,5,582217194,3,582217194,9,2,1,488752133326,-2923197324864,1,1,388144796,11,3,1,488558060928,0,2,9,582217194,3,582217194,13,3,1,488558060928,-2923197324864,2,9,8731011336838,5,582217194,15,4,1,488363988530,0,3,13,776289592,11,776289592,7,776289592,23,4]) ++ ([1,587305455950,0,1,7,-394989580088,31,5,1,590534376274,0,2,23,-16144601620,15,-510851938720,39,4,1,488363988530,0,1,7,776289592,47,5,1,488169916132,0,2,39,970361990,15,970361990,55,5,1,587111383552,0,2,39,-493736975110,23,970361990,63,6,1,590340303876] ++ [0,3,55,-19373521944,47,-613022326464,31,1164434388,95,6,1,590340303876,0,1,31,1164434388,127,7,1,590146231478,0,2,95,1358506786,63,1358506786,159,6,1,550110937805,0,1,31,242540630814,191,7,1,549916865407,0,2,159,1358506786,63,282964069283,223,7,1,549916865407])) ++ (([0,2,159,1358506786,95,282964069283,255,8,1,549722793009,0,3,223,1552579184,191,1552579184,127,323387507752,383,8,1,129742362056,0,1,127,4030721205284,511,9,1,89318923587,0,2,383,363810946221,255,4143634824798,535,5,1,497986532363,0,1,23,446594617935,543,6,1,501215452687] ++ [0,2,535,-19373521944,31,535913541522,567,6,1,497792459965,0,2,535,1164434388,55,535913541522,575,7,1,501021380289,0,3,567,-22602442268,543,1358506786,63,625232465109,607,7,1,501021380289,0,2,543,1358506786,95,625232465109,639,8,1,500827307891,0,3,607,1552579184,575,1552579184]) ++ ([127,714551388696,671,7,1,460792014218,0,2,543,282964069283,159,625232465109,703,8,1,460597941820,0,3,671,1552579184,575,323387507752,191,714551388696,735,8,1,460597941820,0,3,671,1552579184,607,323387507752,223,714551388696,767,9,1,460403869422,0,4,735,1746651582,703,1746651582,639,363810946221] ++ [255,803870312283,895,9,1,40423438469,0,2,639,4491125074706,383,803870312283,1023,10,1,0,0,3,895,404234384690,767,4604038694220,511,893189235870])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023],36,1023,-7902059168543,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,489140278122,-2923197324864,4630073168549,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩] [⟨1,488946205724,-2923197324864,4629879096151,[(0, 194072398)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩]) (HAppend.hAppend [⟨2,488946205724,0,4629879096151,[(0, 194072398)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩] [⟨3,488752133326,0,4629490951355,[(2, 388144796),(1, 388144796)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,488752133326,-2923197324864,4629490951355,[(1, 8730817264440)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,488558060928,0,4628908734161,[(5, 582217194),(3, 582217194)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,488752133326,-2923197324864,4629490951355,[(1, 388144796)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511,543,575,607,639,671,703,735,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,488558060928,0,4628908734161,[(9, 582217194),(3, 582217194)],[11,15,31,47,63,95,127,159,191,223,255,383,511,543,575,607,639,671,703,735,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,488558060928,-2923197324864,4628908734161,[(9, 8731011336838),(5, 582217194)],[13,15,31,47,63,95,127,159,191,223,255,383,511,543,575,607,639,671,703,735,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,488363988530,0,4628132444569,[(13, 776289592),(11, 776289592),(7, 776289592)],[15,31,47,63,95,127,159,191,223,255,383,511,543,575,607,639,671,703,735,767,895,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,587305455950,0,5221781249089,[(7, -394989580088)],[23,31,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,590534376274,0,5241348843431,[(23, -16144601620),(15, -510851938720)],[31,63,95,127,159,191,223,255,383,511,543,575,607,639,671,703,735,767,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,488363988530,0,4628132444569,[(7, 776289592)],[39,47,55,63,127,191,255,383,511,567,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,488169916132,0,4627162082579,[(39, 970361990),(15, 970361990)],[47,63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,587111383552,0,5220810887099,[(39, -493736975110),(23, 970361990)],[55,63,127,191,255,383,511,567,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,590340303876,0,5240184409043,[(55, -19373521944),(47, -613022326464),(31, 1164434388)],[63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,590340303876,0,5240184409043,[(31, 1164434388)],[95,127,223,255,383,511,607,639,735,767,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,590146231478,0,5238825902257,[(95, 1358506786),(63, 1358506786)],[127,255,383,511,639,767,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,550110937805,0,5039735146638,[(31, 242540630814)],[159,191,223,255,511,671,703,735,767,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,549916865407,0,5038376639852,[(159, 1358506786),(63, 282964069283)],[191,255,511,703,767,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,549916865407,0,5038376639852,[(159, 1358506786),(95, 282964069283)],[223,255,511,735,767,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,549722793009,0,5036824060668,[(223, 1552579184),(191, 1552579184),(127, 323387507752)],[255,511,767,1023]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,129742362056,0,1208104696973,[(127, 4030721205284)],[383,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,89318923587,0,893189235870,[(383, 363810946221),(255, 4143634824798)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,497986532363,0,4870928472325,[(23, 446594617935)],[535,543,567,575,607,639,671,703,735,767,895,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,501215452687,0,4890301994269,[(535, -19373521944),(31, 535913541522)],[543,575,607,639,671,703,735,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨26,497792459965,0,4874309596312,[(535, 1164434388),(55, 535913541522)],[567,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,501021380289,0,4896912038580,[(567, -22602442268),(543, 1358506786),(63, 625232465109)],[575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,501021380289,0,4896912038580,[(543, 1358506786),(95, 625232465109)],[607,639,735,767,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,500827307891,0,4895359459396,[(607, 1552579184),(575, 1552579184),(127, 714551388696)],[639,767,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,460792014218,0,4607337924986,[(543, 282964069283),(159, 625232465109)],[671,703,735,767,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,460597941820,0,4605785345802,[(671, 1552579184),(575, 323387507752),(191, 714551388696)],[703,767,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,460597941820,0,4605785345802,[(671, 1552579184),(607, 323387507752),(223, 714551388696)],[735,767,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,460403869422,0,4604038694220,[(735, 1746651582),(703, 1746651582),(639, 363810946221),(255, 803870312283)],[767,1023]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨34,40423438469,0,404234384690,[(639, 4491125074706),(383, 803870312283)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨35,0,0,0,[(895, 404234384690),(767, 4604038694220),(511, 893189235870)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,535,543,567,575,607,639,671,703,735,767,895]⟩
def initial : Sparse.Cells := [(35, 695, 155939041321701),(34, 154, -37468100718191),(33, 402, -1726144450744767),(32, 72, -311705500375123),(31, 115, -502985745812931),(30, 25, -110077777223809),(29, 115, -536537037116145),(28, 25, -116675393259453),(27, 51, -241887627655471),(26, 9, -44203915293474),(25, 14, -66282644913647),(24, 3, -14817439969280),(23, 139, -117677361319971),(22, 39, -48761389372273),(21, 100, -497468081330117),(20, 22, -108795962616573),(19, 39, -195419422467747),(18, 11, -54634186396323),(17, 39, -205959516378349),(16, 11, -57289324557009),(15, 28, -148723173585994),(14, 6, -32605449876490),(13, 11, -51968912429727),(12, 3, -14969926214045),(11, 11, -57302133335277),(10, 3, -16157223823085),(9, 8, -37009660197572),(8, 2, -4187325878750),(7, 3, -23702684202465),(6, 1, -10824674276213),(5, 3, -14972255082821),(4, 1, -2094245156569),(3, 2, -15802953902698),(2, 1, -7901865096145),(1, 1, -10825062421009),(0, 1, -10825256493407)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,23,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,5,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩,⟨511,0,[]⟩,⟨535,0,[]⟩,⟨543,0,[]⟩,⟨567,0,[]⟩,⟨575,0,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨671,0,[]⟩,⟨703,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R06199

namespace NOTTKernel.R06199
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,127,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06199
