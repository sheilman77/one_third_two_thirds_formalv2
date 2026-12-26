import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003343660088,[],[[28552500761230000,7,4,5],[288879905791000000,4,5,6],[21459313165740000,7,6,7],[211001954939300000,6,7],[4179575110000000,1,0],[4179575110000000,1,1],[4179575110000000,1,2],[4179575110000000,1,3],[4179575110000000,1,4],[4179575110000000,1,5],[4179575110000000,1,6],[4179575110000000,1,7]]⟩
def wire : List Int := (([8,7,-16669270644880,21,0,0,0,2113363209477,0,0,1,1,0,2112945251966,0,1,0,417957511,2,1,0,2112945251966,0,1,0,417957511,3,2,1,2112527294455,0,2,2,835915022,1,835915022,5,2,1,2112527294455,0,1,1,835915022,7,3,1,3761689361610] ++ [0,2,5,-4947486201465,3,-4947486201465,15,4,1,3761271404099,0,1,7,1671830044,31,5,1,406235535461,0,1,15,16775179343190,39,4,1,3517417850897,0,1,7,977086042852,47,5,1,3516999893386,0,2,39,2089787555,15,1221357553565,63,6,1,161964024748,0,2,47,20130215211828]) ++ ([31,1465629064278,95,6,1,405009519136,0,1,31,7356097950,127,7,1,160738008423,0,2,95,1709900574991,63,8582114275,135,4,1,3600951353187,0,1,7,642952033692,143,5,1,3600533395676,0,2,135,2089787555,15,803690042115,159,6,1,245497527038,0,2,143,20130215211828,31,964428050538] ++ ([167,5,1,3356679842474,0,2,135,1221357553565,39,803690042115,175,6,1,3356261884963,0,3,167,2507745066,143,1465629064278,47,964428050538,191,7,1,1226016325,0,3,175,23485251080466,159,1709900574991,63,1125166058961,223,7,1,244271510713,0,2,159,8582114275,95,1125166058961,255,8,1,0] ++ [0,3,223,1954172085704,191,9808130600,127,1285904067384])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255],21,255,-16669270644880,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2113363209477,0,14431222098141,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] [⟨1,2112945251966,0,14430804140630,[(0, 417957511)],[1,3,5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2112945251966,0,14430804140630,[(0, 417957511)],[2,3,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] [⟨3,2112527294455,0,14429968225608,[(2, 835915022),(1, 835915022)],[3,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2112527294455,0,14429968225608,[(1, 835915022)],[5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3761689361610,0,19377454427073,[(5, -4947486201465),(3, -4947486201465)],[7,15,31,39,47,63,95,127,135,143,159,167,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3761271404099,0,19375782597029,[(7, 1671830044)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,406235535461,0,2600603253839,[(15, 16775179343190)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3517417850897,0,21267279188944,[(7, 977086042852)],[39,47,63,127,167,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,3516999893386,0,21265189401389,[(39, 2089787555),(15, 1221357553565)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,161964024748,0,1134974189561,[(47, 20130215211828),(31, 1465629064278)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,405009519136,0,2995804642375,[(31, 7356097950)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,160738008423,0,1285904067384,[(95, 1709900574991),(63, 8582114275)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3600951353187,0,21852013704974,[(7, 642952033692)],[135,143,159,167,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3600533395676,0,21849923917419,[(135, 2089787555),(15, 803690042115)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,245497527038,0,1719708705591,[(143, 20130215211828),(31, 964428050538)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3356679842474,0,23497566956132,[(135, 1221357553565),(39, 803690042115)],[167,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3356261884963,0,23495059211066,[(167, 2507745066),(143, 1465629064278),(47, 964428050538)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1226016325,0,9808130600,[(175, 23485251080466),(159, 1709900574991),(63, 1125166058961)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,244271510713,0,1954172085704,[(159, 8582114275),(95, 1125166058961)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 1954172085704),(191, 9808130600),(127, 1285904067384)],[255]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,135,143,159,167,175,191,223]⟩
def initial : Sparse.Cells := [(20, 60, 57350717044140),(19, 12, -27224336644332),(18, 36, 67052172643008),(17, 18, -352590580630386),(16, 6, -118757760826200),(15, 9, -16183186741806),(14, 6, -125341806762654),(13, 3, -62917652820360),(12, 12, -21711125493192),(11, 3, -14493887107884),(10, 9, -12424179138756),(9, 6, -123086402200824),(8, 3, -61915250792880),(7, 3, -14515955401734),(6, 3, -64841493431304),(5, 3, -64846508921436),(4, 1, -16668016772347),(3, 2, -33336033544694),(2, 1, -16668852687369),(1, 1, -16668852687369),(0, 1, -16669270644880)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,1,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,3,[]⟩]
def batchB004 : List Choice := [⟨31,89,(steps [(8,49,0,72886559978409353792439854281230863110120009)])⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,3,[2]⟩]
def batchB008 : List Choice := [⟨95,21,[1,2,3,5,7,8,11,12,13,16,17,18,20]⟩,⟨127,3,[1,2]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB008))⟩
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB008))
end NOTTKernel.R10528

namespace NOTTKernel.R10528
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10528
