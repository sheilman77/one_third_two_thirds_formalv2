import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005426840798,[],[[72072304450900000,0,2,3],[465492307309800000,0,3,4],[402715061848000000,0,4,5],[2986016319570000,7,2,3],[14930081597850000000,25,6,20,157],[7752629710000000,1,0],[7752629710000000,1,1],[7752629710000000,1,2],[7752629710000000,1,3],[7752629710000000,1,4],[7752629710000000,1,5],[7752629710000000,1,6]]⟩
def wire : List Int := (([7,4,-5411344824686,24,0,0,0,304028472753,0,0,1,1,1,377470645405,0,1,0,-73442172652,2,1,1,303253209782,0,1,0,775262971,3,2,1,376695382434,0,2,2,-146884345304,1,1550525942,5,2,1,3876314855,0,1,1,747188661100,7,3,1,3101051884] ++ [0,2,5,2325788913,3,1120782991650,9,2,1,675297014391,0,1,1,125070306537,11,3,1,674521751420,0,2,9,2325788913,3,-172756062449,13,3,1,301702683841,0,2,9,1120782991650,5,-893479106958,15,4,1,300927420870,0,3,13,3101051884,11,1494377322200,7,-1191305475944,18,2]) ++ ([1,302477946811,0,1,2,4656473599040,19,3,1,375920119463,0,2,18,-220326517956,3,4657248862011,23,4,1,2325788913,0,2,19,1494377322200,7,4658024124982,27,4,1,673746488449,0,2,19,-470582431435,11,3101051884,31,5,1,300152157899,0,3,27,1867971652750,23,-1489131844930,15,3876314855] ++ ([37,3,1,3101051884,0,1,5,4029476407393,39,4,1,2325788913,0,2,37,3101051884,7,4030251670364,45,4,1,300927420870,0,2,37,-1191305475944,13,4030251670364,47,5,1,300152157899,0,3,45,3876314855,39,-1489131844930,15,4031026933335,55,5,1,1550525942,0,2,39,4658799387953] ++ [23,3876314855,63,6,1,299376894928,0,3,55,-1786958213916,47,4651577826,31,4651577826,109,5,1,1550525942,0,1,45,1496884474640,111,6,1,775262971,0,2,109,4651577826,47,1796261369568,127,7,1,0,0,2,111,5426840797,63,2095638264496])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111,127],24,127,-5411344824686,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,304028472753,0,1588932958594,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩] [⟨1,377470645405,0,1662375131246,[(0, -73442172652)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,303253209782,0,1886759327579,[(0, 775262971)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,376695382434,0,2033643672883,[(2, -146884345304),(1, 1550525942)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3876314855,0,915186470146,[(1, 747188661100)],[5,7,13,15,23,31,37,39,45,47,55,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3101051884,0,912860681233,[(5, 2325788913),(3, 1120782991650)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,675297014391,0,3228050200711,[(1, 125070306537)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,674521751420,0,3598543479377,[(9, 2325788913),(3, -172756062449)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,301702683841,0,2107267209061,[(9, 1120782991650),(5, -893479106958)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,300927420870,0,2104166157177,[(13, 3101051884),(11, 1494377322200),(7, -1191305475944)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,302477946811,0,1586607169679,[(2, 4656473599040)],[18,19,23,27,31,55,63,127]⟩])) (HAppend.hAppend [⟨11,375920119463,0,1806933687635,[(18, -220326517956),(3, 4657248862011)],[19,23,27,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2325788913,0,312556365435,[(19, 1494377322200),(7, 4658024124982)],[23,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,673746488449,0,3968261495072,[(19, -470582431435),(11, 3101051884)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,300152157899,0,2100289842322,[(27, 1867971652750),(23, -1489131844930),(15, 3876314855)],[31,63,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3101051884,0,315657417319,[(5, 4029476407393)],[37,39,45,47,55,63,109,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2325788913,0,312556365435,[(37, 3101051884),(7, 4030251670364)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨17,300927420870,0,1506962893263,[(37, -1191305475944),(13, 4030251670364)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,300152157899,0,1801688210365,[(45, 3876314855),(39, -1489131844930),(15, 4031026933335)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1550525942,0,308680050580,[(39, 4658799387953),(23, 3876314855)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,299376894928,0,2095638264496,[(55, -1786958213916),(47, 4651577826),(31, 4651577826)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨21,1550525942,0,10078418623,[(45, 1496884474640)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨22,775262971,0,5426840797,[(109, 4651577826),(47, 1796261369568)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 5426840797),(63, 2095638264496)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,109,111]⟩
def initial : Sparse.Cells := [(23, 63, 30039481954865),(22, 18, 8952728663866),(21, 3, 781718217512),(20, 45, -73314651745667),(19, 10, 18731984896715),(18, 15, -18786864830644),(17, 3, -3708935206408),(16, 4, -2148662808309),(15, 1, -708121928845),(14, 20, -55552994896488),(13, 6, -20846652678878),(12, 6, 2222192264082),(11, 3, -2700615135024),(10, 1, -754095962675),(9, 8, -39232583847452),(8, 2, -9870011142347),(7, 3, -16743593405201),(6, 1, -5359716690801),(5, 3, -13534396942440),(4, 1, -4737598336238),(3, 2, -11040690378415),(2, 1, -5410569561715),(1, 1, -5484786997338),(0, 1, -5411344824686)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,107,[]⟩]
def batchB001 : List Choice := [⟨2,39,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,48,[]⟩,⟨7,12,[]⟩,⟨9,21,[]⟩,⟨11,10,[]⟩]
def batchB007 : List Choice := [⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,4,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 21, 4556620550396467172113359527960819273929701747142848755325758180692169261870526700828937435755745424505784700435932822344019576564928507655858096642239341021491711808276353691846071028269092805213185965434192547424212738155697659890506166394113404943924409989202973515773375331606918919843654371062317580728021574534750454019822384867561886951102955261508125511239662562800564063353905306670844052161711476805283365346744486421845885849529848304265959055266662527292358174652800916602892131904035227131624722546631538957803176619780301245619909991205648903160993822465050618364995065167811393471636370940415109694336970918494174566362334394404254643086783012918948009834034474916437853802120483586071)] 14 435066060979762673154596537395479181241882625)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 21, 4556620550396467172113359527960819273929701747142848755325758180692169261870526700828937435755745424505784700435932822344019576564928507655858096642239341021491711808276353691846071028269092805213185965434192547424212738155697659890506166394113404943924409989202973515773375331606918919843654371062317580728021574534750454019822384867561886951102955261508125511239662562800564063353905306670844052161711476805283365346744486421845885849529848304265959055266662527292358174652800916602892131904035227131624722546631538957803176619780301245619909991205648903160993822465050618364995065167811393471636370940415109694336970918494174566362334394404254643086783012918948009834034474916437853802120483586071)] 7 2879025686578183837711)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00488

namespace NOTTKernel.R00488
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00488
