import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015244953128,[],[[319335495320300000,4,4,5],[32536151761310000,7,6,7],[177651493533300000000,25,7,20,173],[19056191410000000,1,0],[19056191410000000,1,1],[19056191410000000,1,2],[19056191410000000,1,3],[19056191410000000,1,4],[19056191410000000,1,5],[19056191410000000,1,6],[19056191410000000,1,7]]⟩
def wire : List Int := (([8,1,-27819478138190,19,0,0,0,3568274823791,0,0,1,1,1,3566369204650,0,1,0,1905619141,2,1,1,3566369204650,0,1,0,1905619141,3,2,1,3564463585509,0,2,2,3811238282,1,3811238282,5,2,1,3564463585509,0,1,1,3811238282,7,3,1,3795034206962] ++ [0,2,5,-691711864359,3,-691711864359,15,4,1,4834290880443,0,1,7,-4157026693924,23,4,1,367297394025,0,1,7,13710947251748,31,5,1,1406554067506,0,2,23,-5196283367405,15,17138684064685,47,5,1,7793263973912,0,1,15,-14794865467345,63,6,1,4365527160975,0,2,47,20566420877622]) ++ ([31,-17753838560814,111,6,1,3729057126613,0,1,47,24385241083794,127,7,1,301320313676,0,2,111,23994157690559,63,28449447931093,143,5,1,4532970566767,0,1,15,1506601568380,159,6,1,1105233753830,0,2,143,20566420877622,31,1807921882056,175,6,1,7491943660236,0,2,143,-17753838560814,47,1807921882056] ++ [191,7,1,4064206847299,0,3,175,23994157690559,159,-20712811654283,63,2109242195732,239,7,1,3427736812937,0,2,175,28449447931093,111,2109242195732,255,8,1,0,0,3,239,27421894503496,191,32513654778392,127,2410562509408]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,143,159,175,191,239,255],19,255,-27819478138190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3568274823791,0,20934840757094,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩] [⟨1,3566369204650,0,20932935137953,[(0, 1905619141)],[1,3,5,7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3566369204650,0,20932935137953,[(0, 1905619141)],[2,3,7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩] [⟨3,3564463585509,0,20929123899671,[(2, 3811238282),(1, 3811238282)],[3,7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3564463585509,0,20929123899671,[(1, 3811238282)],[5,7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3795034206962,0,21620835764030,[(5, -691711864359),(3, -691711864359)],[7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4834290880443,0,30244855944372,[(7, -4157026693924)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,367297394025,0,7909888512282,[(7, 13710947251748)],[23,31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1406554067506,0,13106171879687,[(23, -5196283367405),(15, 17138684064685)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,7793263973912,0,50789961283761,[(15, -14794865467345)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4365527160975,0,30860010440501,[(47, 20566420877622),(31, -17753838560814)],[63,127,191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨11,3729057126613,0,26404720199967,[(47, 24385241083794)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,301320313676,0,2410562509408,[(111, 23994157690559),(63, 28449447931093)],[127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4532970566767,0,32367264001731,[(15, 1506601568380)],[143,159,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1105233753830,0,11800843124109,[(143, 20566420877622),(31, 1807921882056)],[159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,7491943660236,0,55871342434589,[(143, -17753838560814),(47, 1807921882056)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,4064206847299,0,32513654778392,[(175, 23994157690559),(159, -20712811654283),(63, 2109242195732)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨17,3427736812937,0,27421894503496,[(175, 28449447931093),(111, 2109242195732)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(239, 27421894503496),(191, 32513654778392),(127, 2410562509408)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,143,159,175,191,239]⟩
def initial : Sparse.Cells := [(18, 45, 116904172591341),(17, 9, -175869499261518),(16, 24, -728349235499973),(15, 6, -283677540767469),(14, 9, -127464775992252),(13, 3, -93467694812010),(12, 12, -34928607972936),(11, 3, -69216372667803),(10, 9, -293739739756647),(9, 3, -142372095919185),(8, 6, -106543875105444),(7, 3, -44383577680134),(6, 3, -97987499517150),(5, 3, -85516419435378),(4, 1, -27813761280767),(3, 2, -55627522561534),(2, 1, -27817572519049),(1, 1, -27817572519049),(0, 1, -27819478138190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,12,[9,10]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07823

namespace NOTTKernel.R07823
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07823
