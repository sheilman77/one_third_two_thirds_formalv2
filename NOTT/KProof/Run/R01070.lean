import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006092142615,[],[[546841899721600000,0,6,7],[166073323933500000,4,1,2],[12101145241130000,7,4,5],[83036661966750000000,25,7,20,173],[7615178270000000,1,0],[7615178270000000,1,1],[7615178270000000,1,2],[7615178270000000,1,3],[7615178270000000,1,4],[7615178270000000,1,5],[7615178270000000,1,6],[7615178270000000,1,7]]⟩
def wire : List Int := (([8,4,-15176845094869,27,0,0,0,1787726761772,0,0,1,1,1,1907866623769,0,1,0,-120139861997,2,1,1,5330624787,0,1,0,1782396136985,3,2,1,125470486784,0,2,2,-240279723994,1,3564792273970,5,2,1,3446936965454,0,1,1,-3078140683370,7,3,1,1965314793438] ++ ([0,2,5,4444866516048,3,-5519532919962,9,2,1,1907105105942,0,1,1,1523035654,11,3,1,124708968957,0,2,9,5347188410955,3,2284553481,13,3,1,3446175447627,0,2,9,-4617211025055,5,2284553481,15,4,1,1964553275611,0,3,13,5926488688064,11,-7359377226616,7,3046071308,23,4] ++ [1,453664786530,0,1,7,6046600027632,31,5,1,452903268703,0,2,23,3807589135,15,7558250034540,39,4,1,3174667799724,0,1,7,-4837412025144,47,5,1,3173906281897,0,2,39,3807589135,15,-6046765031430,55,5,1,1663017792816,0,2,39,7558250034540,23,-6046765031430,63,6,1,1662256274989])) ++ ([0,3,55,4569106962,47,9069900041448,31,-7256118037716,77,4,1,3445413929800,0,1,13,3046071308,79,5,1,1963791757784,0,2,77,7408110860080,15,3807589135,95,6,1,452141750876,0,2,79,9069900041448,31,4569106962,111,6,1,3173144764070,0,2,79,-7256118037716,47,4569106962,127,7] ++ ([1,1661494757162,0,3,111,10581550048356,95,-8465471044002,63,5330624789,167,5,1,1513173042562,0,1,39,13775892783026,175,6,1,1512411524735,0,2,167,4569106962,47,15437387540188,183,6,1,1523035654,0,2,167,9069900041448,55,15437387540188,191,7,1,761517827,0,3,183,5330624789,175,10581550048356] ++ [63,17098882297350,239,7,1,1511650006908,0,2,175,5330624789,111,11630463300134,255,8,1,0,0,3,239,12093200055264,191,6092142616,127,13291958057296])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255],27,255,-15176845094869,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1787726761772,0,6574329894652,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,1907866623769,0,8597005755631,[(0, -120139861997)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,5330624787,0,4791933757667,[(0, 1782396136985)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,125470486784,0,5032213481661,[(2, -240279723994),(1, 3564792273970)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3446936965454,0,15326330253071,[(1, -3078140683370)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1965314793438,0,10881463737023,[(5, 4444866516048),(3, -5519532919962)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1907105105942,0,10377117339135,[(1, 1523035654)],[9,11,13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,124708968957,0,5029928928180,[(9, 5347188410955),(3, 2284553481)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3446175447627,0,18315794842860,[(9, -4617211025055),(5, 2284553481)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1964553275611,0,12389306154796,[(13, 5926488688064),(11, -7359377226616),(7, 3046071308)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,453664786530,0,4834863709391,[(7, 6046600027632)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,452903268703,0,4831056120256,[(23, 3807589135),(15, 7558250034540)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3174667799724,0,20860107823587,[(7, -4837412025144)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3173906281897,0,22367188723533,[(39, 3807589135),(15, -6046765031430)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1663017792816,0,13301857789047,[(39, 7558250034540),(23, -6046765031430)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1662256274989,0,13297288682085,[(55, 4569106962),(47, 9069900041448),(31, -7256118037716)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,3445413929800,0,21304497914822,[(13, 3046071308)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1963791757784,0,13896387054742,[(77, 7408110860080),(15, 3807589135)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,452141750876,0,4826487013294,[(79, 9069900041448),(31, 4569106962)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3173144764070,0,23723663355398,[(79, -7256118037716),(47, 4569106962)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1661494757162,0,13291958057296,[(111, 10581550048356),(95, -8465471044002),(63, 5330624789)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,1513173042562,0,9081322808853,[(39, 13775892783026)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1512411524735,0,10587642190972,[(167, 4569106962),(47, 15437387540188)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1523035654,0,11422767405,[(167, 9069900041448),(55, 15437387540188)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,761517827,0,6092142616,[(183, 5330624789),(175, 10581550048356),(63, 17098882297350)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,1511650006908,0,12093200055264,[(175, 5330624789),(111, 11630463300134)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 12093200055264),(191, 6092142616),(127, 13291958057296)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 156, 92441812892240),(25, 35, -334192701836195),(24, 51, 103947247906409),(23, 9, 3802747669254),(22, 14, -101055415900412),(21, 3, -23520804055240),(20, 70, -1031322498396350),(19, 21, -477451643985643),(18, 21, -172699306507915),(17, 10, -157581141676939),(16, 2, -38279421890406),(15, 28, -425758464488318),(14, 6, -92510473640978),(13, 11, -247359582108126),(12, 3, -64848482404318),(11, 11, -105867425422038),(10, 3, -32196446245990),(9, 8, -134148402219773),(8, 2, -38285514033022),(7, 3, -35310625768069),(6, 1, -15295461921212),(5, 3, -50336246328886),(4, 1, -18375125640236),(3, 2, -25366921364774),(2, 1, -13394448957884),(1, 1, -15296984956866),(0, 1, -15176845094869)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,136,[]⟩]
def batchB002 : List Choice := [⟨3,75,[]⟩,⟨5,16,[]⟩]
def batchB004 : List Choice := [⟨7,25,[]⟩,⟨9,20,[]⟩,⟨11,18,[]⟩,⟨13,8,[]⟩,⟨15,8,[]⟩]
def batchB009 : List Choice := [⟨23,13,[10]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 21, 279332439341867255620564148128766285367920534237745820650907883640566173915914579328245804445764574438635415040553010941158869221947856539570332865207248040668188593877229137750253267939709792332485867097304939808001693527294067603134269525832964838435318887815787571807452108726251655555148052802967173232772428230385659356876731534899168343528186612049454457098858160153188653614962111738306115447656330536974014262808359408860449073910479062258058463630470467980564072914128319134350219022261728504259559687322487970749825632220633162520800967501021863384883190421568694630687368235201942403744931386716983110598647200701572430026914523856526957089946920197811276875825652421835857850257797422086693995779033415950109123847456140035774292315611162)] 15 2901405520376326484605738615608367840477843560450)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 18, 28793480444771779222165873584723421032830869397526308540244377512999114962561126066082187170650709396051670729878010261274185329063928678821593834533305594809282830076762583844715939779615365568817345280739702873955708314430037100165700899460070823626778252846462119687887656398831530330189069247282805801553457597427682883503648104209456489220634784919571713539048238367648159685816669092222570852688104602261023112049305480142810359201287250399586136672420433370034109110656321063844644417076764607211081859987832152399810277241309415079716733876880907659666771451462285757813012194057566459556927717548660815710655918513373658211354495141696686931994)] 5 1671936409122831),(Sparse.frame 127 [(18014398509481984, 21, 279332439341867255620564148128766285367920534237745820650907883640566173915914579328245804445764574438635415040553010941158869221947856539570332865207248040668188593877229137750253267939709792332485867097304939808001693527294067603134269525832964838435318887815787571807452108726251655555148052802967173232772428230385659356876731534899168343528186612049454457098858160153188653614962111738306115447656330536974014262808359408860449073910479062258058463630470467980564072914128319134350219022261728504259559687322487970749825632220633162520800967501021863384883190421568694630687368235201942403744931386716983110598647200701572430026914523856526957089946920197811276875825652421835857850257797422086693995779033415950109123847456140035774292315611162)] 12 337768057405055324151848747349387016203)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB009)))
end NOTTKernel.R01070

namespace NOTTKernel.R01070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01070
