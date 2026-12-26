import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000189112648,[],[[287825361318400000,0,1,2],[314447447972900000,0,2,3],[332718279515200000,0,3,4],[47374558304700000,0,6,7],[176343528888000000,27,8688],[236390810000000,1,0],[236390810000000,1,1],[236390810000000,1,2],[236390810000000,1,3],[236390810000000,1,4],[236390810000000,1,5],[236390810000000,1,6],[236390810000000,1,7]]⟩
def wire : List Int := (([8,6,-4811334953507,19,0,0,0,176532641536,-1058061173328,0,1,1,0,176509002455,-1058061173328,1,0,23639081,2,1,1,176509002455,0,1,0,23639081,3,2,1,176485363374,0,2,2,47278162,1,47278162,5,2,1,176485363374,-1058061173328,1,1,2878300891346,7,3,1,176461724293] ++ [0,2,5,70917243,3,70917243,9,2,1,176485363374,-1058061173328,1,1,3144521757891,11,3,1,176461724293,0,2,9,70917243,3,3144545396972,13,3,1,176461724293,-1058061173328,2,9,2878324530427,5,70917243,15,4,1,176438085212,0,3,13,94556324,11,94556324,7,94556324,23,4]) ++ ([1,176438085212,0,1,7,3327277351476,31,5,1,176414446131,0,2,23,118195405,15,118195405,55,5,1,176414446131,0,1,23,118195405,63,6,1,176390807050,0,2,55,141834486,31,141834486,95,6,1,176390807050,0,1,31,141834486,127,7,1,176367167969,0,2] ++ [95,165473567,63,165473567,183,6,1,47278162,0,1,55,1531948590861,191,7,1,23639081,0,2,183,165473567,63,1708315758830,255,8,1,0,0,2,191,189112648,127,1410937343752]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,183,191,255],19,255,-4811334953507,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,176532641536,-1058061173328,1411599238020,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,183,191,255]⟩] [⟨1,176509002455,-1058061173328,1411575598939,[(0, 23639081)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,176509002455,0,1411575598939,[(0, 23639081)],[2,3,7,11,15,23,31,55,63,95,127,183,191,255]⟩] [⟨3,176485363374,0,1411528320777,[(2, 47278162),(1, 47278162)],[3,7,11,15,23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,176485363374,-1058061173328,1411528320777,[(1, 2878300891346)],[5,7,13,15,23,31,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,176461724293,0,1411457403534,[(5, 70917243),(3, 70917243)],[7,15,23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,176485363374,-1058061173328,1411528320777,[(1, 3144521757891)],[9,11,13,15,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,176461724293,0,1411457403534,[(9, 70917243),(3, 3144545396972)],[11,15,31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,176461724293,-1058061173328,1411457403534,[(9, 2878324530427),(5, 70917243)],[13,15,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,176438085212,0,1411362847210,[(13, 94556324),(11, 94556324),(7, 94556324)],[15,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,176438085212,0,1411362847210,[(7, 3327277351476)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,176414446131,0,1411244651805,[(23, 118195405),(15, 118195405)],[31,63,95,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,176414446131,0,1411244651805,[(23, 118195405)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,176390807050,0,1411102817319,[(55, 141834486),(31, 141834486)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,176390807050,0,1411102817319,[(31, 141834486)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,176367167969,0,1410937343752,[(95, 165473567),(63, 165473567)],[127,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,47278162,0,354586215,[(55, 1531948590861)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,23639081,0,189112648,[(183, 165473567),(63, 1708315758830)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 189112648),(127, 1410937343752)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(18, 42, 2534692550829),(17, 17, 6520147010132),(16, 3, 3022706669347),(15, 25, -39262102968119),(14, 11, -18846763103758),(13, 14, -20419476703536),(12, 3, -1573139103236),(11, 11, -18848323283104),(10, 3, -1573493689451),(9, 8, -17276129743108),(8, 2, -2837526878601),(7, 3, -5000155917876),(6, 1, -2724850729863),(5, 3, -11555325743879),(4, 1, -2991071596408),(3, 2, -9622528072528),(2, 1, -4811311314426),(1, 1, -5869372487754),(0, 1, -5869396126835)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [105]
def batchB000 : List Choice := [⟨2,108,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,51,[]⟩,⟨5,28,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,10,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 38758307705169625181852370527404394318170425476848842876198985097607352082159158445636175701881298344836483160570102526616707054308136399172191555779636434398489761643288627482680468973980532708805151891780013746187380212741737564313956803339729998092388033246894259078001321911441499622023942322627207379539534298583298522167456854995948214271371573347652776448247579817246351027706536569818990989893611976576227609088774297660283509059237866008752021413906)] 11 164915658167860890082195705822189570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 7, 4982636154864379281713362159286404842436679866322863641520325480222275184127075138591135773345906532981924900607529407642467425999457454810201747453825050513565929487154435917935241641120686324230365570468257573529519732294053900306)] 2 260191),(Sparse.frame 127 [(562949953421312, 14, 38758307705169625181852370527404394318170425476848842876198985097607352082159158445636175701881298344836483160570102526616707054308136399172191555779636434398489761643288627482680468973980532708805151891780013746187380212741737564313956803339729998092388033246894259078001321911441499622023942322627207379539534298583298522167456854995948214271371573347652776448247579817246351027706536569818990989893611976576227609088774297660283509059237866008752021413906)] 6 4577329020479272983)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 108 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R06468

namespace NOTTKernel.R06468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06468
