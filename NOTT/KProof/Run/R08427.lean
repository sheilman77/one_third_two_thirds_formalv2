import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000572255393,[],[[379044162864700000,0,3,4],[308715569930300000,0,4,5],[281910049959300000,0,5,6],[3033737043820000000,1,7],[715319240000000,1,0],[715319240000000,1,1],[715319240000000,1,2],[715319240000000,1,3],[715319240000000,1,4],[715319240000000,1,5],[715319240000000,1,6]]⟩
def wire : List Int := (([8,7,-6078049825856,21,0,0,0,303874427850,0,0,1,1,0,303802895926,0,1,0,71531924,2,1,0,303802895926,0,1,0,71531924,3,2,1,303731364002,0,2,2,143063848,1,143063848,5,2,1,303731364002,0,1,1,143063848,7,3,1,303659832078] ++ [0,2,5,214595772,3,214595772,11,3,1,303659832078,0,1,3,214595772,15,4,1,303588300154,0,2,11,286127696,7,286127696,21,3,1,303659832078,0,1,5,3790656224419,23,4,1,303588300154,0,2,21,286127696,7,3790727756343,31,5,1,303516768230,0,2]) ++ ([23,357659620,15,357659620,37,3,1,303659832078,0,1,5,3087370295075,39,4,1,303588300154,0,2,37,286127696,7,3087441826999,47,5,1,303516768230,0,2,39,357659620,15,3087513358923,53,4,1,303588300154,0,2,37,3790727756343,21,286127696,55,5,1,303516768230,0,3] ++ ([53,357659620,39,3790799288267,23,357659620,63,6,1,303445236306,0,3,55,429191544,47,429191544,31,429191544,95,6,1,303445236306,0,1,31,2819529691137,127,7,1,303373704382,0,2,95,500723468,63,500723468,223,7,1,71531924,0,1,95,2123615930674,255,8,1,0] ++ [0,2,223,572255392,127,2426989635056])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255],21,255,-6078049825856,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,303874427850,0,2428992528928,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩] [⟨1,303802895926,0,2428920997004,[(0, 71531924)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,303802895926,0,2428920997004,[(0, 71531924)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] [⟨3,303731364002,0,2428777933156,[(2, 143063848),(1, 143063848)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,303731364002,0,2428777933156,[(1, 143063848)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,303659832078,0,2428563337384,[(5, 214595772),(3, 214595772)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,303659832078,0,2428563337384,[(3, 214595772)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,303588300154,0,2428277209688,[(11, 286127696),(7, 286127696)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,303659832078,0,2428563337384,[(5, 3790656224419)],[21,23,31,53,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,303588300154,0,2428277209688,[(21, 286127696),(7, 3790727756343)],[23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,303516768230,0,2427919550068,[(23, 357659620),(15, 357659620)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,303659832078,0,2428563337384,[(5, 3087370295075)],[37,39,47,53,55,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,303588300154,0,2428277209688,[(37, 286127696),(7, 3087441826999)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,303516768230,0,2427919550068,[(39, 357659620),(15, 3087513358923)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,303588300154,0,2428277209688,[(37, 3790727756343),(21, 286127696)],[53,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,303516768230,0,2427919550068,[(53, 357659620),(39, 3790799288267),(23, 357659620)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,303445236306,0,2427490358524,[(55, 429191544),(47, 429191544),(31, 429191544)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,303445236306,0,2124188186066,[(31, 2819529691137)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,303373704382,0,2426989635056,[(95, 500723468),(63, 500723468)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨19,71531924,0,572255392,[(95, 2123615930674)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 572255392),(127, 2426989635056)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(20, 46, 6767349402340),(19, 9, 4957285487923),(18, 37, -87993702881183),(17, 9, -14155257888143),(16, 28, -73856971761356),(15, 10, -7429573686975),(14, 2, -1486630056635),(13, 9, -26908390329237),(12, 4, -11960715229252),(11, 1, -2990464935009),(10, 9, -39531025108376),(9, 4, -9147571511876),(8, 1, -2287179005665),(7, 5, -30386672533080),(6, 2, -12155241268624),(5, 3, -18232861902936),(4, 1, -6077835230084),(3, 2, -12155670460168),(2, 1, -6077978293932),(1, 1, -6077978293932),(0, 1, -6078049825856)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,55,[]⟩,⟨5,29,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,31,[]⟩,⟨15,12,[]⟩,⟨21,3,[]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R08427

namespace NOTTKernel.R08427
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08427
