import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005982594751,[],[[198495070963700000,0,3,4],[664396729282000000,0,4,5],[34277049938550000,2,1,2],[86145744420000000,1,6],[6784220730170000000,1,7],[7478243440000000,1,0],[7478243440000000,1,1],[7478243440000000,1,2],[7478243440000000,1,3],[7478243440000000,1,4],[7478243440000000,1,5]]⟩
def wire : List Int := (([8,7,-8867680126239,27,0,0,0,691523593523,0,0,1,1,0,690775769179,0,1,0,747824344,2,1,0,5234770408,0,1,0,686288823115,3,2,1,4486946064,0,2,2,1495648688,1,1372577646230,5,2,1,1375568943606,0,1,1,-1369586348854,7,3,1,689280120491] ++ ([0,2,5,2058866469345,3,-2054379523281,11,3,1,3739121720,0,1,3,2243473032,15,4,1,688532296147,0,2,11,-2739172697708,7,2991297376,21,3,1,1374821119262,0,1,5,1987194182669,23,4,1,688532296147,0,2,21,2745155292460,7,1987942007013,31,5,1,687784471803,0,2] ++ [23,3739121720,15,3739121720,37,3,1,1374821119262,0,1,5,6646210765852,39,4,1,688532296147,0,2,37,2745155292460,7,6646958590196,47,5,1,687784471803,0,2,39,3739121720,15,6647706414540,53,4,1,1374073294918,0,2,37,1987942007013,21,2991297376,55,5,1,687784471803,0,3])) ++ ([53,3431444115575,39,1988689831357,23,3739121720,63,6,1,687036647459,0,3,55,4486946064,47,4486946064,31,4486946064,79,5,1,679917721705,0,1,15,43072872210,95,6,1,679169897361,0,2,79,4486946064,31,51687446652,111,6,1,679169897361,0,2,79,6648454238884,47,51687446652,127,7] ++ ([1,678422073017,0,3,111,5234770408,95,5234770408,63,60302021094,167,5,1,10110223130,0,1,39,3392110365085,175,6,1,9362398786,0,2,167,4486946064,47,4070532438102,183,6,1,9362398786,0,2,167,1989437655701,55,4070532438102,191,7,1,8614574442,0,3,183,5234770408,175,5234770408] ++ [63,4748954511119,239,7,1,747824344,0,2,175,60302021094,111,4748954511119,255,8,1,0,0,3,239,5982594752,191,68916595536,127,5427376584136])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255],27,255,-8867680126239,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,691523593523,0,2776952421566,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,690775769179,0,3461745595993,[(0, 747824344)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,5234770408,0,2090663598451,[(0, 686288823115)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,4486946064,0,2089167949763,[(2, 1495648688),(1, 1372577646230)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1375568943606,0,6887954941160,[(1, -1369586348854)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,689280120491,0,4829088471815,[(5, 2058866469345),(3, -2054379523281)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3739121720,0,2086924476731,[(3, 2243473032)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,688532296147,0,4826097174439,[(11, -2739172697708),(7, 2991297376)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1374821119262,0,6893578218226,[(5, 1987194182669)],[21,23,31,53,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,688532296147,0,4148422925766,[(21, 2745155292460),(7, 1987942007013)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,687784471803,0,4822358052719,[(23, 3739121720),(15, 3739121720)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,1374821119262,0,6208037219455,[(5, 6646210765852)],[37,39,47,53,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,688532296147,0,3462881926995,[(37, 2745155292460),(7, 6646958590196)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,687784471803,0,4136817053948,[(39, 3739121720),(15, 6647706414540)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1374073294918,0,7576127919621,[(37, 1987942007013),(21, 2991297376)],[53,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,687784471803,0,4144683804046,[(53, 3431444115575),(39, 1988689831357),(23, 3739121720)],[55,63,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,687036647459,0,4817871106655,[(55, 4486946064),(47, 4486946064),(31, 4486946064)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,679917721705,0,5437098300608,[(15, 43072872210)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,679169897361,0,5432611354544,[(79, 4486946064),(31, 51687446652)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,679169897361,0,4754937105871,[(79, 6648454238884),(47, 51687446652)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,678422073017,0,5427376584136,[(111, 5234770408),(95, 5234770408),(63, 60302021094)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,10110223130,0,70771561910,[(39, 3392110365085)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,9362398786,0,66284615846,[(167, 4486946064),(47, 4070532438102)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,9362398786,0,74151365944,[(167, 1989437655701),(55, 4070532438102)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,8614574442,0,68916595536,[(183, 5234770408),(175, 5234770408),(63, 4748954511119)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,747824344,0,5982594752,[(175, 60302021094),(111, 4748954511119)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 5982594752),(191, 68916595536),(127, 5427376584136)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 138, 95565952598328),(25, 27, 44026066015976),(24, 55, 39206803004582),(23, 14, 21984540046554),(22, 13, 16644996621870),(21, 4, 4703503100424),(20, 56, -295551947946630),(19, 14, -39888220035782),(18, 14, -124963959296714),(17, 5, -48884432044342),(16, 28, -132534798776190),(15, 10, -31382038057694),(14, 2, -9848699048588),(13, 9, -24711246205728),(12, 4, -8864938359916),(11, 1, -3590307884897),(10, 9, -76567149002560),(9, 4, -27501004692648),(8, 1, -8249324468080),(7, 5, -49099796405392),(6, 2, -15669763364037),(5, 3, -27960661538067),(4, 1, -10236518650749),(3, 2, -15674250310101),(2, 1, -8181391303124),(1, 1, -8866932301895),(0, 1, -8867680126239)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,71,[]⟩]
def batchB001 : List Choice := [⟨5,26,[]⟩,⟨7,23,[]⟩,⟨11,30,[21]⟩,⟨15,13,[]⟩]
def batchB005 : List Choice := [⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R08304

namespace NOTTKernel.R08304
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08304
