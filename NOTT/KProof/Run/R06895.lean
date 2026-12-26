import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,53],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011581730096,[],[[258048302422700000,4,3,4],[36848077616450000,7,4,5],[1154226189901000000000,5,5,7],[2495072624150000,25,6,20000,159707],[126529078587200000000,25,7,20,173],[14477162620000000,1,0],[14477162620000000,1,1],[14477162620000000,1,2],[14477162620000000,1,3],[14477162620000000,1,4],[14477162620000000,1,5],[14477162620000000,1,6],[14477162620000000,1,7]]⟩
def wire : List Int := (([8,1,-20124736553631,23,0,0,0,2592064754321,0,0,1,1,1,2590617038059,0,1,0,1447716262,2,1,1,2590617038059,0,1,0,1447716262,3,2,1,2777028485961,0,2,2,-372822895804,1,-372822895804,5,2,1,4847113645019,0,1,1,-4512993213920,7,3,1,5033525092921] ++ [0,2,5,-559234343706,3,-6769489820880,11,3,1,7238581309,0,1,3,8309369713956,15,4,1,2263735188269,0,2,11,-9025986427840,7,11079159618608,21,3,1,2637623058019,0,1,5,6628471761000,23,4,1,2824034505921,0,2,21,-745645791608,7,8837962348000,31,5,1,54244601269,0,2]) ++ ([23,13848949523260,15,11047452935000,37,3,1,6222021310600,0,1,5,-4124722996743,39,4,1,6408432758502,0,2,37,-745645791608,7,-5499630662324,47,5,1,3638642853850,0,2,39,13848949523260,15,-6874538327905,53,4,1,4012530723600,0,2,37,8837962348000,21,-5499630662324,55,5,1,4198942171502,0,3] ++ ([53,-932057239510,39,11047452935000,23,-6874538327905,63,6,1,1429152266850,0,3,55,16618739427912,47,13256943522000,31,-8249445993486,95,6,1,2895432524,0,1,31,308095012470,127,7,1,1377803098105,0,2,95,-9624353659067,63,359444181215,181,5,1,2634727625495,0,1,53,6889015490525,183,6,1,2821139073397] ++ [0,2,181,-1118468687412,55,8266818588630,191,7,1,51349168745,0,2,183,19388529332564,63,9644621686735,255,8,1,0,0,2,191,410793349960,127,11022424784840])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255],23,255,-20124736553631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2592064754321,0,11665627179817,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩] [⟨1,2590617038059,0,11664179463555,[(0, 1447716262)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩]) (HAppend.hAppend [⟨2,2590617038059,0,11664179463555,[(0, 1447716262)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,2777028485961,0,12037002359359,[(2, -372822895804),(1, -372822895804)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4847113645019,0,21437941630895,[(1, -4512993213920)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5033525092921,0,23832778691851,[(5, -559234343706),(3, -6769489820880)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7238581309,0,3727632645403,[(3, 8309369713956)],[11,15,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2263735188269,0,12753619073243,[(11, -9025986427840),(7, 11079159618608)],[15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2637623058019,0,14809469869895,[(5, 6628471761000)],[21,23,31,53,55,63,95,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2824034505921,0,15555115661503,[(21, -745645791608),(7, 8837962348000)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,54244601269,0,1706166138243,[(23, 13848949523260),(15, 11047452935000)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,6222021310600,0,34407831833637,[(5, -4124722996743)],[37,39,47,53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6408432758502,0,37161308081955,[(37, -745645791608),(7, -5499630662324)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3638642853850,0,23312358558695,[(39, 13848949523260),(15, -6874538327905)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,4012530723600,0,25569869485637,[(37, 8837962348000),(21, -5499630662324)],[53,55,63,127,181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4198942171502,0,26674154464607,[(53, -932057239510),(39, 11047452935000),(23, -6874538327905)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1429152266850,0,10055415036695,[(55, 16618739427912),(47, 13256943522000),(31, -8249445993486)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2895432524,0,1398071125773,[(31, 308095012470)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1377803098105,0,11022424784840,[(95, -9624353659067),(63, 359444181215)],[127,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨19,2634727625495,0,18680853995112,[(53, 6889015490525)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,2821139073397,0,19799322682524,[(181, -1118468687412),(55, 8266818588630)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,51349168745,0,410793349960,[(183, 19388529332564),(63, 9644621686735)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 410793349960),(127, 11022424784840)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,181,183,191]⟩
def initial : Sparse.Cells := [(22, 77, 109583910922635),(21, 40, 68270669215045),(20, 12, -175522694734115),(19, 2, -29652452671595),(18, 37, -382948209329890),(17, 9, -47475068202119),(16, 28, -258918395270188),(15, 10, -226301490573996),(14, 2, -43430483652645),(13, 9, -193623853417589),(12, 4, -125732262329713),(11, 1, -28761005048032),(10, 9, -50247923314349),(9, 4, -71966288540998),(8, 1, -18007810290289),(7, 5, -88914697541391),(6, 2, -24373484038434),(5, 3, -79726719503101),(4, 1, -24636282051289),(3, 2, -40992223466346),(2, 1, -20123288837369),(1, 1, -20123288837369),(0, 1, -20124736553631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,33,[]⟩,⟨2,36,[]⟩]
def batchB002 : List Choice := [⟨3,32,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,24,[]⟩,⟨15,10,[]⟩]
def batchB007 : List Choice := [⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R06895

namespace NOTTKernel.R06895
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,53],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06895
