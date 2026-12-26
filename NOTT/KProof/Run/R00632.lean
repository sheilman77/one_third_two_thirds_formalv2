import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,55],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006012968416,[],[[190938359697200000,0,2,3],[98976822674600000,0,3,4],[628629196142200000,0,4,5],[1894085254080000,7,2,3],[31257384472600000,4,3,4],[15628692236300000000,25,6,20,157],[8589954880000000,1,0],[8589954880000000,1,1],[8589954880000000,1,2],[8589954880000000,1,3],[8589954880000000,1,4],[8589954880000000,1,5],[8589954880000000,1,6]]⟩
def wire : List Int := (([7,4,-5366455374463,22,0,0,0,318586813140,0,0,1,1,1,387560682539,0,1,0,-68973869399,2,1,1,317727817652,0,1,0,858995488,3,2,1,409457062948,0,2,2,-183458490592,1,-43792760818,5,2,1,150215672653,0,1,1,474690019772,7,3,1,172112053062] ++ [0,2,5,-65689141227,3,712035029658,9,2,1,240780991837,0,1,1,2202942978376,11,3,1,262677372246,0,2,9,-65689141227,3,2349722669078,13,3,1,3435981951,0,2,9,712035029658,5,440339072106,15,4,1,25332362360,0,3,13,-87585521636,11,949380039544,7,587118762808,19,3]) ++ ([1,698416536290,0,1,3,122889806720,23,4,1,461071526404,0,2,19,949380039544,7,-166069666622,27,4,1,551636845588,0,2,19,2496502359780,11,-1155837893368,31,5,1,314291835702,0,3,27,1186725049430,23,733898453510,15,-1444797366710,37,3,1,149356677165,0,1,5,6288868947886,39,4] ++ ([1,171253057574,0,2,37,-87585521636,7,6289727943374,45,4,1,2576986463,0,2,37,587118762808,13,6289727943374,47,5,1,24473366872,0,3,45,-109481902045,39,733898453510,15,6290586938862,55,5,1,460212530916,0,2,39,-455029139964,23,4294977440,63,6,1,313432840214,0,3,55,880678144212] ++ [47,-1733756840052,31,5153972928,119,6,1,146779690702,0,1,55,1880597041284,127,7,1,0,0,2,119,1027457834914,63,2194029881498])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127],22,127,-5366455374463,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,318586813140,0,1512856188559,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩] [⟨1,387560682539,0,1581830057958,[(0, -68973869399)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,317727817652,0,1870081789590,[(0, 858995488)],[2,3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,409457062948,0,2053540280182,[(2, -183458490592),(1, -43792760818)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,150215672653,0,1107140038186,[(1, 474690019772)],[5,7,13,15,23,31,37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,172112053062,0,1341505250524,[(5, -65689141227),(3, 712035029658)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,240780991837,0,1378835995738,[(1, 2202942978376)],[9,11,13,15,27,31,45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,262677372246,0,1703766527260,[(9, -65689141227),(3, 2349722669078)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3435981951,0,666800966080,[(9, 712035029658),(5, 440339072106)],[13,15,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,25332362360,0,754386487716,[(13, -87585521636),(11, 949380039544),(7, 587118762808)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,698416536290,0,3861729893182,[(3, 122889806720)],[19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,461071526404,0,2912349853638,[(19, 949380039544),(7, -166069666622)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,551636845588,0,3385908903856,[(19, 2496502359780),(11, -1155837893368)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,314291835702,0,2199183854426,[(27, 1186725049430),(23, 733898453510),(15, -1444797366710)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,149356677165,0,937909902209,[(5, 6288868947886)],[37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,171253057574,0,1194171494956,[(37, -87585521636),(7, 6289727943374)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,2576986463,0,350791139401,[(37, 587118762808),(13, 6289727943374)],[45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,24473366872,0,460273041446,[(45, -109481902045),(39, 733898453510),(15, 6290586938862)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,460212530916,0,2908054876198,[(39, -455029139964),(23, 4294977440)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,313432840214,0,2194029881498,[(55, 880678144212),(47, -1733756840052),(31, 5153972928)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨20,146779690702,0,1027457834914,[(55, 1880597041284)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 1027457834914),(63, 2194029881498)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119]⟩
def initial : Sparse.Cells := [(21, 51, 26954607970867),(20, 9, -3406756810899),(19, 42, -71035010755376),(18, 9, -20332130182455),(17, 15, 39000621309295),(16, 3, 7453852985540),(15, 4, 5479092852034),(14, 1, 1328129723796),(13, 18, -71716024092048),(12, 5, -18884013164155),(11, 5, -24012581361833),(10, 2, -10782497260807),(9, 8, -26864168147080),(8, 2, -7040851387812),(7, 3, -9627006942804),(6, 1, -3232486265486),(5, 3, -14630635180248),(4, 1, -4960739224090),(3, 2, -11028276874247),(2, 1, -5365596378975),(1, 1, -5435429243862),(0, 1, -5366455374463)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,183,[]⟩]
def batchB001 : List Choice := [⟨2,77,[]⟩]
def batchB002 : List Choice := [⟨3,44,[]⟩]
def batchB003 : List Choice := [⟨5,55,[54]⟩,⟨7,17,[16]⟩]
def batchB005 : List Choice := [⟨9,40,[]⟩,⟨11,15,[]⟩,⟨13,14,[13]⟩,⟨15,5,[4]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩]
def batchB014 : List Choice := [⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB014)))⟩
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 20, 1734716960031797530299337126946628813582996464041223729472316190298124485612367975499110354131234326600115025966088595651788875576256375059691849779647189052376500741546089169974276620950978640268269722726976761853156631115578767698763509072210962666840668377691765363743603101367236402302745324128431736309015209036686969592363324328349704714132452247306783254376409221606627203665020622264968617006732108835361626872166010423217322982040755939706038997518054278498883973991715185922013632923274306948398164406253895504113378695358699571818225485305264151015241592022405150060986988713443085280049699982998064593892718274940630062655984497266139571338049067905540117)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 185047396333903479458889035830495813421118931739102562983095175043182254354911671901905695440975639814012740595007842757042810137650278337851216975135202110601549430974669841605224670655941988897337309915311297352377407200850793162979077354351019457775993246247848336125416427384325292476606840862678694617183025494428241480170680701647609125824014769305911681873249203599762028670665358491603259442771143379600422711876226131378332332494319994810948105434700613985276121109)] 4 266401265683),(Sparse.frame 127 [(1125899906842624, 20, 1734716960031797530299337126946628813582996464041223729472316190298124485612367975499110354131234326600115025966088595651788875576256375059691849779647189052376500741546089169974276620950978640268269722726976761853156631115578767698763509072210962666840668377691765363743603101367236402302745324128431736309015209036686969592363324328349704714132452247306783254376409221606627203665020622264968617006732108835361626872166010423217322982040755939706038997518054278498883973991715185922013632923274306948398164406253895504113378695358699571818225485305264151015241592022405150060986988713443085280049699982998064593892718274940630062655984497266139571338049067905540117)] 10 19656943875866956642463502055429)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 183 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 87 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB014)))
end NOTTKernel.R00632

namespace NOTTKernel.R00632
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,55],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00632
