import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,5,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002164863890,[],[[373894534431900000,0,1,2],[290767009585500000,0,4,5],[274844009517900000,0,5,6],[14843236987600000,2,1,2],[2971740060220000000,1,6],[1121498514300000,4,5,6],[3092662700000000,1,0],[3092662700000000,1,1],[3092662700000000,1,2],[3092662700000000,1,3],[3092662700000000,1,4],[3092662700000000,1,5]]⟩
def wire : List Int := (([7,7,-5426850279929,16,0,0,0,299029603640,0,0,1,1,0,298720337370,0,1,0,309266270,2,1,0,1855597618,0,1,0,297174006022,3,2,1,1546331348,0,2,2,618532540,1,594348012044,5,2,1,596092261771,0,1,1,3144201495517,7,3,1,298918255749] ++ [0,2,5,891522018066,3,-892115773203,15,4,1,299425440398,0,1,7,-2028738596,31,5,1,299116174128,0,1,15,1546331350,37,3,1,583751559440,0,1,5,2944692202848,39,4,1,286577553418,0,2,37,1188696024088,7,2957032905179,47,5,1,287084738067,0,2,39,-2535923245]) ++ ([15,2969373607510,63,6,1,286775471797,0,2,47,1855597620,31,74044213986,79,5,1,12649968601,0,1,15,4182317454164,95,6,1,12340702331,0,2,79,1855597620,31,4469092925961,111,6,1,309266270,0,2,79,2981714309841,47,1720652830782,127,7,1,0,0,3,111,2164863890] ++ [95,86384916317,63,2007428302579]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,37,39,47,63,79,95,111,127],16,127,-5426850279929,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299029603640,0,1486666874678,[],[0,1,2,3,5,7,15,31,37,39,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,298720337370,0,1783222348160,[(0, 309266270)],[1,3,5,7,15,31,37,39,47,63,79,95,111,127]⟩] [⟨2,1855597618,0,1189492868656,[(0, 297174006022)],[2,3,7,15,31,39,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1546331348,0,1188874336116,[(2, 618532540),(1, 594348012044)],[3,7,15,31,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,596092261771,0,2972512127385,[(1, 3144201495517)],[5,7,15,31,37,39,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,298918255749,0,2080990109319,[(5, 891522018066),(3, -892115773203)],[7,15,31,39,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,299425440398,0,2083018847915,[(7, -2028738596)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,299116174128,0,2081472516565,[(15, 1546331350)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,583751559440,0,2908977795515,[(5, 2944692202848)],[37,39,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,286577553418,0,1720281771427,[(37, 1188696024088),(7, 2957032905179)],[39,47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,287084738067,0,1722817694672,[(39, -2535923245),(15, 2969373607510)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,286775471797,0,2007428302579,[(47, 1855597620),(31, 74044213986)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,12649968601,0,88240513937,[(15, 4182317454164)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,12340702331,0,86384916317,[(79, 1855597620),(31, 4469092925961)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,309266270,0,2164863890,[(79, 2981714309841),(47, 1720652830782)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 2164863890),(95, 86384916317),(63, 2007428302579)],[127]⟩])))))).toArray,[3,5,7,15,31,37,39,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 26, 14468437514036),(14, 10, 13735717861402),(13, 6, -320335083219),(12, 3, -595433642760),(11, 10, -19561186426739),(10, 7, -6658561240835),(9, 4, -2414152365133),(8, 1, 662352684706),(7, 3, -13137747011202),(6, 3, -13142386005252),(5, 3, -13136299789464),(4, 1, -2282339518142),(3, 2, -9961250742982),(2, 1, -5129676273907),(1, 1, -5426541013659),(0, 1, -5426850279929)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,3,26,27,28,29,48,49,50,51,52,53,57,58,59,60,62,63,64,65,67,68,69,70,72,73,74,75,77,78,79,81,96]
def hB000P00000_2 : List Nat := (steps [(128,61,0,3067631524463041425941841144811804446932461387280198334293722732132004389451068676904449527033358356383110982437796222645321958)])
def hB000P00000_3 : List Nat := (steps [(256,49,0,78958530073321362610919493114208656518967193744448093634427064973475333297992428593007699716577087573304856830607810)])
def batchB000 : List Choice := [⟨3,251,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨5,15,[]⟩,⟨7,9,[8]⟩,⟨15,5,[4]⟩,⟨31,4,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,8,[1,2,4,6]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 145235945537749740258800638748583496616669593559634464743871881384046776365814916242856600809118492319774740560933303351564478397502706883083007844162550533622604129220193553325766130010066924050556860138610593677627708845293159101639673551033939759306255035521414512191498411950400107100437554978153102300365525857726564744415507007780840332723711705103)] 9 29413018725770022388259371011)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 4, 8509751896858523721756177451463605320785177651594678251792309611768980713143939771267818083889542173659225360569614034729696729358351)] 2 129055),(Sparse.frame 126 [(562949953421312, 11, 304487260968750631613929739544483307053615979477496136507014348423843992835070524726807163002804240863516475240639057923969977104150140110695448590677314749855044246878117948839993231244401128406476715678847590960881230028338539165266007722012329859164407145627006570732793040932575132189411622298681811478597088904467425917894899280600986433562502574926315535)] 5 1671936543389735),(Sparse.frame 127 [(281474976710656, 11, 145235945537749740258800638748583496616669593559634464743871881384046776365814916242856600809118492319774740560933303351564478397502706883083007844162550533622604129220193553325766130010066924050556860138610593677627708845293159101639673551033939759306255035521414512191498411950400107100437554978153102300365525857726564744415507007780840332723711705103)] 8 14361825549692393744267271)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 145235945537749740258800638748583496616669593559634464743871881384046776365814916242856600809118492319774740560933303351564478397502706883083007844162550533622604129220193553325766130010066924050556860138610593677627708845293159101639673551033939759306255035521414512191498411950400107100437554978153102300365525857726564744415507007780840332723711705103)] 3 398620735)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 251 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 59 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10516

namespace NOTTKernel.R10516
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,5,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10516
