import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[50000000000000000,7,4,5],[33688638040300000000,1,7],[1643636195970000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-30335815215821,31,0,0,0,3456363804030,0,0,1,1,0,3443863804030,0,1,0,12500000000,2,1,1,6330250000000,0,1,0,-2873886195970,3,2,1,6317750000000,0,2,2,25000000000,1,-5747772391940,5,2,1,3431363804030,0,1,1,25000000000,7,3,1,6305250000000] ++ ([0,2,5,-8621658587910,3,37500000000,9,2,1,3431363804030,0,1,1,25000000000,11,3,1,6305250000000,0,2,9,-8621658587910,3,37500000000,13,3,1,3418863804030,0,2,9,37500000000,5,37500000000,15,4,1,6292750000000,0,3,13,-11495544783880,11,50000000000,7,50000000000,23,4] ++ [1,50000000000,0,1,7,25021000000000,31,5,1,37500000000,0,2,23,62500000000,15,31276250000000,34,2,1,8030477608060,0,1,2,-3400455216120,35,3,1,8017977608060,0,2,34,37500000000,3,-5100682824180,39,4,1,8005477608060,0,2,35,50000000000,7,-6800910432240,43,4,1,8005477608060])) ++ (([0,2,35,50000000000,11,-6800910432240,47,5,1,7992977608060,0,3,43,62500000000,39,62500000000,15,-8501138040300,55,5,1,1750227608060,0,2,39,31276250000000,23,-8501138040300,63,6,1,1737727608060,0,3,55,75000000000,47,37531500000000,31,-10201365648360,75,4,1,6292750000000,0,1,11,50000000000] ++ [79,5,1,6280250000000,0,2,75,62500000000,15,62500000000,95,6,1,25000000000,0,2,79,37531500000000,31,75000000000,107,5,1,7992977608060,0,2,75,-8501138040300,43,62500000000,111,6,1,7980477608060,0,3,107,75000000000,79,-10201365648360,47,75000000000,127,7,1,1725227608060,0,3]) ++ ([111,43786750000000,95,-11901593256420,63,87500000000,171,5,1,6280250000000,0,1,43,8626138040300,175,6,1,6267750000000,0,2,171,75000000000,47,10351365648360,191,7,1,12500000000,0,2,175,43786750000000,63,12076593256420,235,6,1,6267750000000,0,2,171,75000000000,107,10351365648360,239,7,1,6255250000000] ++ [0,3,235,87500000000,175,87500000000,111,12076593256420,255,8,1,0,0,3,239,50042000000000,191,100000000000,127,13801820864480])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255],31,255,-30335815215821,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3456363804030,0,18474569020150,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (HAppend.hAppend [⟨1,3443863804030,0,18462069020150,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] [⟨2,6330250000000,0,27121227608060,[(0, -2873886195970)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6317750000000,0,27096227608060,[(2, 25000000000),(1, -5747772391940)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3431363804030,0,18437069020150,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6305250000000,0,27058727608060,[(5, -8621658587910),(3, 37500000000)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3431363804030,0,21793432824180,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6305250000000,0,33301477608060,[(9, -8621658587910),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3418863804030,0,21755932824180,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6292750000000,0,33251477608060,[(13, -11495544783880),(11, 50000000000),(7, 50000000000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,50000000000,0,2037727608060,[(7, 25021000000000)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,37500000000,0,1975227608060,[(23, 62500000000),(15, 31276250000000)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,8030477608060,0,43615343256420,[(2, -3400455216120)],[34,35,39,43,47,55,63,107,111,127,171,175,191,235,239,255]⟩] (HAppend.hAppend [⟨13,8017977608060,0,43577843256420,[(34, 37500000000),(3, -5100682824180)],[35,39,43,47,55,63,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,8005477608060,0,43527843256420,[(35, 50000000000),(7, -6800910432240)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,8005477608060,0,49770593256420,[(35, 50000000000),(11, -6800910432240)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,7992977608060,0,49708093256420,[(43, 62500000000),(39, 62500000000),(15, -8501138040300)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1750227608060,0,12251593256420,[(39, 31276250000000),(23, -8501138040300)],[55,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1737727608060,0,12176593256420,[(55, 75000000000),(47, 37531500000000),(31, -10201365648360)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6292750000000,0,39494227608060,[(11, 50000000000)],[75,79,95,107,111,127,235,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6280250000000,0,39431727608060,[(75, 62500000000),(15, 62500000000)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,25000000000,0,1900227608060,[(79, 37531500000000),(31, 75000000000)],[95,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨22,7992977608060,0,57663570864480,[(75, -8501138040300),(43, 62500000000)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,7980477608060,0,57588570864480,[(107, 75000000000),(79, -10201365648360),(47, 75000000000)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1725227608060,0,13801820864480,[(111, 43786750000000),(95, -11901593256420),(63, 87500000000)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨25,6280250000000,0,43961750000000,[(43, 8626138040300)],[171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6267750000000,0,43886750000000,[(171, 75000000000),(47, 10351365648360)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,12500000000,0,100000000000,[(175, 43786750000000),(63, 12076593256420)],[191,255]⟩]) (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨28,6267750000000,0,50129500000000,[(171, 75000000000),(107, 10351365648360)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,6255250000000,0,50042000000000,[(235, 87500000000),(175, 87500000000),(111, 12076593256420)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 50042000000000),(191, 100000000000),(127, 13801820864480)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239]⟩
def initial : Sparse.Cells := [(30, 249, 2509794806353371),(29, 81, -2580034537210081),(28, 15, -476476668698795),(27, 66, 367258631488714),(26, 26, -840589125006846),(25, 6, -192626477174026),(24, 102, -745217016102222),(23, 40, -1749619973761240),(22, 9, -377462482360009),(21, 22, -75060516938502),(20, 11, -406677508469251),(19, 3, -107950762823283),(18, 40, -413671473761240),(17, 9, -115266982360009),(16, 20, -855439960800020),(15, 6, -244383305415826),(14, 6, -244383305415826),(13, 3, -116029811295823),(12, 1, -36610156627911),(11, 11, -82054508469251),(10, 3, -33037762823283),(9, 8, -299414245645968),(8, 2, -60521630431642),(7, 3, -108100762823283),(6, 1, -30298315215821),(5, 3, -108100762823283),(4, 1, -30298315215821),(3, 2, -69255789019552),(2, 1, -33209701411791),(1, 1, -30323315215821),(0, 1, -30335815215821)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03678

namespace NOTTKernel.R03678
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03678
