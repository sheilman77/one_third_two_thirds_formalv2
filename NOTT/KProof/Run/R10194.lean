import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[64161106182100000,0,4,5],[111412570821100000,4,4,5],[41221316149840000,7,5,6],[20735658074920000000,1,7],[2061065807492000000000,5,6,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-17426469928699,24,0,0,0,2161065807490,0,0,1,1,0,2148565807490,0,1,0,12500000000,2,1,0,2148565807490,0,1,0,12500000000,3,2,1,5221687427887,0,2,2,-6146243240794,1,-6146243240794,5,2,1,2136065807490,0,1,1,25000000000,7,3,1,5290295779445] ++ [0,2,5,-9462689915865,3,-205825054674,15,4,1,5358904131003,0,1,7,-274433406232,23,4,1,4082561719677,0,1,7,4830936239072,31,5,1,4151170071235,0,2,23,-343041757790,15,6038670298840,47,5,1,1232734059768,0,1,15,21272461417996,63,6,1,25000000000,0,2,47,7246404358608]) ++ ([31,24757020427410,67,3,1,5209187427887,0,1,3,37500000000,71,4,1,5277795779445,0,2,67,-274433406232,7,50000000000,79,5,1,5346404131003,0,2,71,-343041757790,15,62500000000,87,5,1,4070061719677,0,2,71,6038670298840,23,62500000000,95,6,1,4138670071235,0,3,87,-411650109348] ++ ([79,7246404358608,31,75000000000,111,6,1,1220234059768,0,2,79,25398631489231,47,75000000000,127,7,1,12500000000,0,3,111,8454138418376,95,28883190498645,63,87500000000,199,5,1,5265295779445,0,1,71,62500000000,207,6,1,5333904131003,0,2,199,-411650109348,79,75000000000,215,6,1,4057561719677] ++ [0,2,199,7246404358608,87,75000000000,223,7,1,4126170071235,0,3,215,-480258460906,207,8454138418376,95,87500000000,239,7,1,1207734059768,0,2,207,29524801560466,111,87500000000,255,8,1,0,0,3,239,9661872478144,223,33009360569880,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239,255],24,255,-17426469928699,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2161065807490,0,19006742454507,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,2148565807490,0,18994242454507,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2148565807490,0,22079864074904,[(0, 12500000000)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,5221687427887,0,28226107315698,[(2, -6146243240794),(1, -6146243240794)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2136065807490,0,18969242454507,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5290295779445,0,28431932370372,[(5, -9462689915865),(3, -205825054674)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5358904131003,0,28706365776604,[(7, -274433406232)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4082561719677,0,24601478669620,[(7, 4830936239072)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,4151170071235,0,24944520427410,[(23, -343041757790),(15, 6038670298840)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,1232734059768,0,7433904358608,[(15, 21272461417996)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(47, 7246404358608),(31, 24757020427410)],[63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,5209187427887,0,33335294743585,[(3, 37500000000)],[67,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5277795779445,0,33609728149817,[(67, -274433406232),(7, 50000000000)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,5346404131003,0,33952769907607,[(71, -343041757790),(15, 62500000000)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4070061719677,0,28571540389297,[(71, 6038670298840),(23, 62500000000)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4138670071235,0,28983190498645,[(87, -411650109348),(79, 7246404358608),(31, 75000000000)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1220234059768,0,8554138418376,[(79, 25398631489231),(47, 75000000000)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,12500000000,0,100000000000,[(111, 8454138418376),(95, 28883190498645),(63, 87500000000)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5265295779445,0,38775023929262,[(71, 62500000000)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,5333904131003,0,39186674038610,[(199, -411650109348),(79, 75000000000)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4057561719677,0,32529102108974,[(199, 7246404358608),(87, 75000000000)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,4126170071235,0,33009360569880,[(215, -480258460906),(207, 8454138418376),(95, 87500000000)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1207734059768,0,9661872478144,[(207, 29524801560466),(111, 87500000000)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 9661872478144),(223, 33009360569880),(127, 100000000000)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(23, 114, 1363259102745808),(22, 24, 56709990461428),(21, 48, -864756653206776),(20, 13, -236021613177138),(19, 13, -321536554735980),(18, 5, -121515529444348),(17, 42, 350771518661460),(16, 11, -6538375088650),(15, 22, -412783924740768),(14, 8, -151338105525830),(13, 8, -198562774744892),(12, 5, -121828029444348),(11, 2, -47045426338986),(10, 9, 40880604918552),(9, 3, -11389652257606),(8, 6, -118011078464126),(7, 3, -59890927575682),(6, 3, -75207036511594),(5, 3, -74383736292898),(4, 1, -17388969928699),(3, 2, -47120426338986),(2, 1, -17413969928699),(1, 1, -17413969928699),(0, 1, -17426469928699)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10194

namespace NOTTKernel.R10194
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10194
