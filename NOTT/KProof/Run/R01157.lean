import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001776635304,[],[[461255837998300000,0,1,2],[188482454712300000,0,3,4],[293440434191400000,0,4,5],[24638448877400000,0,6,7],[16091412110300000000,25,7,20,173],[2220794130000000,1,0],[2220794130000000,1,1],[2220794130000000,1,2],[2220794130000000,1,3],[2220794130000000,1,4],[2220794130000000,1,5],[2220794130000000,1,6],[2220794130000000,1,7]]⟩
def wire : List Int := (([8,4,-6023831303541,23,0,0,0,323604877510,0,0,1,1,1,323382798097,0,1,0,222079413,2,1,1,323382798097,0,1,0,222079413,3,2,1,323160718684,0,2,2,444158826,1,444158826,5,2,1,323160718684,0,1,1,4613002538809,7,3,1,322938639271] ++ [0,2,5,666238239,3,666238239,9,2,1,323160718684,0,1,1,444158826,11,3,1,322938639271,0,2,9,666238239,3,666238239,13,3,1,322938639271,0,2,9,4613224618222,5,666238239,15,4,1,322716559858,0,3,13,888317652,11,888317652,7,888317652,23,4]) ++ ([1,322716559858,0,1,7,1885712864775,31,5,1,322494480445,0,2,23,1110397065,15,1110397065,39,4,1,322716559858,0,1,7,2935292659566,47,5,1,322494480445,0,2,39,1110397065,15,2935514738979,55,5,1,322494480445,0,2,39,1885934944188,23,1110397065,63,6,1,322272401032] ++ ([0,3,55,1332476478,47,1332476478,31,1332476478,87,5,1,322494480445,0,1,23,1110397065,95,6,1,322272401032,0,2,87,1332476478,31,1332476478,119,6,1,322272401032,0,2,87,1332476478,55,1332476478,127,7,1,322050321619,0,3,119,1554555891,95,1554555891,63,1554555891] ++ [175,6,1,444158826,0,1,47,2178686418488,191,7,1,222079413,0,2,175,1554555891,63,2500736740107,255,8,1,0,0,2,191,1776635304,127,2576402572952])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255],23,255,-6023831303541,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,323604877510,0,2507177043084,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,323382798097,0,2506954963671,[(0, 222079413)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,323382798097,0,2506954963671,[(0, 222079413)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,323160718684,0,2506510804845,[(2, 444158826),(1, 444158826)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,323160718684,0,2506510804845,[(1, 4613002538809)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,322938639271,0,2505844566606,[(5, 666238239),(3, 666238239)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,323160718684,0,2506510804845,[(1, 444158826)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,322938639271,0,2505844566606,[(9, 666238239),(3, 666238239)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,322938639271,0,2505844566606,[(9, 4613224618222),(5, 666238239)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,322716559858,0,2504956248954,[(13, 888317652),(11, 888317652),(7, 888317652)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,322716559858,0,2504956248954,[(7, 1885712864775)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,322494480445,0,2503845851889,[(23, 1110397065),(15, 1110397065)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,322716559858,0,2183128006748,[(7, 2935292659566)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,322494480445,0,2182017609683,[(39, 1110397065),(15, 2935514738979)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,322494480445,0,2503845851889,[(39, 1885934944188),(23, 1110397065)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,322272401032,0,2502513375411,[(55, 1332476478),(47, 1332476478),(31, 1332476478)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,322494480445,0,2579289605321,[(23, 1110397065)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,322272401032,0,2577957128843,[(87, 1332476478),(31, 1332476478)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,322272401032,0,2577957128843,[(87, 1332476478),(55, 1332476478)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,322050321619,0,2576402572952,[(119, 1554555891),(95, 1554555891),(63, 1554555891)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,444158826,0,3331191195,[(47, 2178686418488)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,222079413,0,1776635304,[(175, 1554555891),(63, 2500736740107)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1776635304),(127, 2576402572952)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(22, 90, 16854697894539),(21, 39, 14140431192774),(20, 11, 8468730648548),(19, 51, -128751553295643),(18, 9, -14568199633014),(17, 14, -49896607719499),(16, 3, -7794468315686),(15, 28, -64366028293571),(14, 6, -6785723605630),(13, 11, -15496819954820),(12, 3, -4649060122508),(11, 11, -42120794074505),(10, 3, -7797799506881),(9, 8, -34335208935339),(8, 2, -2819880894160),(7, 3, -18067496481189),(6, 1, -6023165065302),(5, 3, -13454938101206),(4, 1, -1410606685319),(3, 2, -12046330130604),(2, 1, -6023609224128),(1, 1, -6023609224128),(0, 1, -6023831303541)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[]⟩]
def batchB001 : List Choice := [⟨2,118,[]⟩]
def batchB002 : List Choice := [⟨3,67,[]⟩,⟨5,8,[]⟩,⟨7,13,[]⟩]
def batchB005 : List Choice := [⟨9,32,[]⟩,⟨11,26,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB015 : List Choice := [⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 9986274612028620823193234182285189642915637022539470621040033296869027953872441574354666197146041588364782537891246713385649430945538782256938122901368947766154331699004639583807745234935172956686977412253311327099647120787814768565185162740572360195663400259738075241032203224652957576349633177299455105104441045881056065023101335004557992861764490381381591952412117826770443911930665970960420240236394564691423717235065744876729006947436624447535154893196728979433695737062854151104892770592730341464615525520929682516410706356229245797504908191384521259636480767886628180789159283723416527430411105492918294)] 9 29414225289541282069859014658)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 9, 2415340195196139953353733590403384436769072985624679374247084991969832064352453214494195146391511111476689447424619086478467313083847208368446270409610409900300628412634890137915109214449290463402727009832900408429395685179336372934943137813725156321134968905539347039386386451474879609890078534416027670)] 3 398522383),(Sparse.frame 126 [(2251799813685248, 10, 25099587175083705787117227685168203022968159489292887926863760643859106459924669484201212946085784883977100575808901173664644193475474974350986820646957908218631920909140193526843462179408240474916294545045492825663792185800481968647310942671178538009062846212177095316158917826592001547841479502673425158232177847071709109601202718429206)] 2 194591),(Sparse.frame 127 [(2251799813685248, 18, 9986274612028620823193234182285189642915637022539470621040033296869027953872441574354666197146041588364782537891246713385649430945538782256938122901368947766154331699004639583807745234935172956686977412253311327099647120787814768565185162740572360195663400259738075241032203224652957576349633177299455105104441045881056065023101335004557992861764490381381591952412117826770443911930665970960420240236394564691423717235065744876729006947436624447535154893196728979433695737062854151104892770592730341464615525520929682516410706356229245797504908191384521259636480767886628180789159283723416527430411105492918294)] 5 1672005128599567)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  Sparse.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 118 :=
  Sparse.segment view sB001P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB015)))
end NOTTKernel.R01157

namespace NOTTKernel.R01157
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01157
