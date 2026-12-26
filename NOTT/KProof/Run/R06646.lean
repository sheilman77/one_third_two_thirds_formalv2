import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,5,7,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007902413673,[],[[133913042642500000,0,3,4],[416262778058400000,0,4,5],[14994139309970000,7,0,1],[1499413930997000,12,3,5],[74970696549850000000,25,6,20,157],[11289162390000000,1,0],[11289162390000000,1,1],[11289162390000000,1,2],[11289162390000000,1,3],[11289162390000000,1,4],[11289162390000000,1,5],[11289162390000000,1,6]]⟩
def wire : List Int := (([7,1,-11103063017951,17,0,0,0,1879995677219,0,0,1,1,1,6773497434,0,1,0,1873222179785,2,1,1,3378280691977,0,1,0,-1498285014758,3,2,1,1505058512192,0,2,2,3746444359570,1,-2996570029516,5,2,1,5644581195,0,1,1,2257832478,7,3,1,1503929595953] ++ [0,2,5,-4494855044274,3,3386748717,10,2,1,1877737844741,0,1,2,3001085694472,11,3,1,4515664956,0,2,10,5619666539355,3,4501628541708,15,4,1,3386748717,0,2,11,4515664956,7,6002171388944,21,3,1,4515664956,0,1,5,1342517175142,23,4,1,1502800679714,0,2]) ++ ([21,-5993140059032,7,1343646091381,31,5,1,2257832478,0,2,23,7502714236180,15,5644581195,39,4,1,3002214610711,0,1,7,-1830512278448,47,5,1,1501671763475,0,2,39,7502714236180,15,-3328797293206,55,5,1,3001085694472,0,2,39,1344775007620,23,-7491425073790,63,6,1,1500542847236,0,3] ++ [55,9003257083416,47,6773497434,31,-8989710088548,127,7,1,0,0,1,63,10503799930652]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,127],17,127,-11103063017951,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1879995677219,0,4902530780232,[],[0,1,2,3,5,7,10,11,15,21,23,31,39,47,55,63,127]⟩] (HAppend.hAppend [⟨1,6773497434,0,3029308600447,[(0, 1873222179785)],[1,3,5,7,11,15,21,23,31,39,47,55,63,127]⟩] [⟨2,3378280691977,0,9772322989533,[(0, -1498285014758)],[2,3,7,10,11,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1505058512192,0,6025878629963,[(2, 3746444359570),(1, -2996570029516)],[3,7,11,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5644581195,0,3027050767969,[(1, 2257832478)],[5,7,15,21,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1503929595953,0,7521905812243,[(5, -4494855044274),(3, 3386748717)],[7,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨6,1877737844741,0,7143916627610,[(2, 3001085694472)],[10,11,15,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨7,4515664956,0,1524250088255,[(10, 5619666539355),(3, 4501628541708)],[11,15,31,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,3386748717,0,1519734423299,[(11, 4515664956),(7, 6002171388944)],[15,31,47,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4515664956,0,3023664019252,[(5, 1342517175142)],[21,23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1502800679714,0,9016804078284,[(21, -5993140059032),(7, 1343646091381)],[23,31,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2257832478,0,1514089842104,[(23, 7502714236180),(15, 5644581195)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3002214610711,0,18013287664266,[(7, -1830512278448)],[39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1501671763475,0,10510573428086,[(39, 7502714236180),(15, -3328797293206)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3001085694472,0,19507057014068,[(39, 1344775007620),(23, -7491425073790)],[55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1500542847236,0,10503799930652,[(55, 9003257083416),(47, 6773497434),(31, -8989710088548)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(63, 10503799930652)],[127]⟩])))))).toArray,[1,2,3,5,7,10,11,15,21,23,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(16, 26, 17397498830358),(15, 26, -255701299366594),(14, 7, -110864137909777),(13, 9, -70588728167325),(12, 3, -40288515928693),(11, 10, -47435093464830),(10, 4, -44644246708784),(9, 1, -7885065830546),(8, 6, -32835571187936),(7, 3, -16058653256287),(6, 1, -9600262338237),(5, 3, -34796979093349),(4, 1, -9227583005688),(3, 2, -21081314540821),(2, 1, -12601348032709),(1, 1, -9229840838166),(0, 1, -11103063017951)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,126,[]⟩]
def batchB001 : List Choice := [⟨2,51,[]⟩,⟨3,38,[]⟩]
def batchB003 : List Choice := [⟨5,31,[]⟩,⟨7,12,[]⟩,⟨10,27,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨21,6,[]⟩,⟨23,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 14, 186482730578012796602876770388294610233631522987052775676197972292446298461367111168996051105895032694353141892783852114116726720629628783908639867456640183684881819318882640206580817100738493028921472390827860782108684788052416603134752190064197682360240085281735410804343788137533778850209628181365489224154315141297042564342699693166407248809628278635728951705514850194538271450937666747996136645899126952750844336668488358980936455286343360533791048114243740790267204212489887760)] 9 9597512516260216910429296641)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 5, 1859947573432955560371415056784688658983902971928056527584700006584763041118722921063517563943792243825447176279185878484278591572600218649027402805020311621722957262864)] 2 63503),(Sparse.frame 126 [(4503599627370496, 11, 3184758139978017361254899626409038739492174725971170768024945207400305468203305427185116481329283391403895589625545812277362685395814064696253376023199118164433479382176465262439690856686249306410316783203254489725218872688388719719191402039862128597245389396136993319397191394175491571205253606673580238796330407942851031205777755454627584386564404782068181186318028867534864)] 3 130070549),(Sparse.frame 127 [(4503599627370496, 14, 186482730578012796602876770388294610233631522987052775676197972292446298461367111168996051105895032694353141892783852114116726720629628783908639867456640183684881819318882640206580817100738493028921472390827860782108684788052416603134752190064197682360240085281735410804343788137533778850209628181365489224154315141297042564342699693166407248809628278635728951705514850194538271450937666747996136645899126952750844336668488358980936455286343360533791048114243740790267204212489887760)] 6 1117297508318468103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 126 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R06646

namespace NOTTKernel.R06646
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,5,7,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06646
