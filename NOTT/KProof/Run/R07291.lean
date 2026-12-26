import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001203153999,[],[[677479871563900000,0,0,1],[64219313360900000,0,4,5],[223181096262100000,0,6,7],[17559859406500000000,25,7,20,173],[1503942500000000,1,0],[1503942500000000,1,1],[1503942500000000,1,2],[1503942500000000,1,3],[1503942500000000,1,4],[1503942500000000,1,5],[1503942500000000,1,6],[1503942500000000,1,7]]⟩
def wire : List Int := (([8,1,-6264711668087,18,0,0,0,352400342130,0,0,1,1,1,352249947880,0,1,0,150394250,2,1,1,352249947880,0,1,0,6774949109889,3,2,1,352099553630,0,2,2,300788500,1,300788500,5,2,1,352099553630,0,1,1,300788500,7,3,1,351949159380] ++ [0,2,5,451182750,3,451182750,11,3,1,351949159380,0,1,3,451182750,15,4,1,351798765130,0,2,11,601577000,7,601577000,21,3,1,351949159380,0,1,5,451182750,23,4,1,351798765130,0,2,21,601577000,7,601577000,31,5,1,351648370880,0,2]) ++ ([23,751971250,15,751971250,47,5,1,351648370880,0,1,15,642945104859,63,6,1,351497976630,0,2,47,902365500,31,902365500,111,6,1,351497976630,0,1,47,902365500,127,7,1,351347582380,0,2,111,1052759750,63,1052759750,159,6,1,300788500,0,1,31,4339896456901] ++ [191,7,1,150394250,0,2,159,1052759750,63,4691244039281,255,8,1,0,0,2,191,1203154000,127,2810780659040]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255],18,255,-6264711668087,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,352400342130,0,2814991698040,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255]⟩] [⟨1,352249947880,0,2814841303790,[(0, 150394250)],[1,3,5,7,11,15,21,23,31,47,63,111,127,159,191,255]⟩]) (HAppend.hAppend [⟨2,352249947880,0,2814841303790,[(0, 6774949109889)],[2,3,7,11,15,23,31,47,63,111,127,159,191,255]⟩] [⟨3,352099553630,0,2814540515290,[(2, 300788500),(1, 300788500)],[3,7,11,15,23,31,47,63,111,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,352099553630,0,2814540515290,[(1, 300788500)],[5,7,15,21,23,31,47,63,111,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,351949159380,0,2814089332540,[(5, 451182750),(3, 451182750)],[7,15,23,31,47,63,111,127,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,351949159380,0,2814089332540,[(3, 451182750)],[11,15,31,47,63,111,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,351798765130,0,2813487755540,[(11, 601577000),(7, 601577000)],[15,31,47,63,111,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,351949159380,0,2814089332540,[(5, 451182750)],[21,23,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,351798765130,0,2813487755540,[(21, 601577000),(7, 601577000)],[23,31,63,127,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,351648370880,0,2812735784290,[(23, 751971250),(15, 751971250)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,351648370880,0,2812735784290,[(15, 642945104859)],[47,63,111,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,351497976630,0,2811833418790,[(47, 902365500),(31, 902365500)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,351497976630,0,2811833418790,[(47, 902365500)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,351347582380,0,2810780659040,[(111, 1052759750),(63, 1052759750)],[127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,300788500,0,2255913750,[(31, 4339896456901)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,150394250,0,1203154000,[(159, 1052759750),(63, 4691244039281)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(191, 1203154000),(127, 2810780659040)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,159,191]⟩
def initial : Sparse.Cells := [(17, 42, 6459981116869),(16, 23, 18131465660199),(15, 9, 3021362469993),(14, 19, -65103989607090),(13, 5, -14547203844862),(12, 14, -50576788197478),(11, 5, -14551715672362),(10, 9, -36037705642116),(9, 4, -18278032186709),(8, 1, -6263809302587),(7, 5, -17766441196657),(6, 2, -5752819889535),(5, 3, -12016629192122),(4, 1, -6264260485337),(3, 2, -5753722255035),(2, 1, 510237441802),(1, 1, -6264561273837),(0, 1, -6264711668087)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [133,136]
def batchB000 : List Choice := [⟨1,137,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,7,[]⟩,⟨3,10,[]⟩,⟨5,57,[53,56]⟩,⟨7,12,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,28,[1,15,27]⟩,⟨23,12,[11]⟩,⟨31,4,[3]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 44725973941606776108745867150150464100063602130760799717809319945231637185205361232303828927282729099473791065563790844406402501673950131455186820055037098641868292736872621437863121268007297215741389177789571261310000664990649001219975678607290466773573203894752502106116932822071690422970612728391464355861983057348510510214530126788172569031100800454360891951310081729194267525824801938454575330677773240358150441162239223953989826389190514474939329399667463101745570343038433763555058519144936593803904084311716431767949309906961)] 13 691748940006886117622776647976135382013953)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 11, 378751835654797768939945563770491129315793549960724021708218121395494871310354371697803762756382315630631304448398552256632177469955093805610402381895540346007556514614838148863098200721755470717825276069655071926508372394555923674265706561504512859929853963586351838725851009474051630472064937474363600103178044820976168984365664243063266998951877274911814751907978313745)] 6 4577610495422429207),(Sparse.frame 127 [(1125899906842624, 16, 44725973941606776108745867150150464100063602130760799717809319945231637185205361232303828927282729099473791065563790844406402501673950131455186820055037098641868292736872621437863121268007297215741389177789571261310000664990649001219975678607290466773573203894752502106116932822071690422970612728391464355861983057348510510214530126788172569031100800454360891951310081729194267525824801938454575330677773240358150441162239223953989826389190514474939329399667463101745570343038433763555058519144936593803904084311716431767949309906961)] 9 39321374743331382297968539659)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 137 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 41 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R07291

namespace NOTTKernel.R07291
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07291
