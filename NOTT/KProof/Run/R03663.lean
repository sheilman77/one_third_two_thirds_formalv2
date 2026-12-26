import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,7,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10062820837168,[],[[50000000000000000,7,4,5],[28097902262750000000,1,7],[2198062378371000000000,5,5,7],[78526046460000000,1,0],[78526046460000000,1,1],[78526046460000000,1,2],[78526046460000000,1,3],[78526046460000000,1,4],[78526046460000000,1,5],[78526046460000000,1,6]]⟩
def wire : List Int := (([8,2,-24928516254315,28,0,0,0,2864758458797,0,0,1,1,0,2856905854151,0,1,0,7852604646,2,1,1,6297718232522,0,1,0,-3432959773725,3,2,1,6289865627876,0,2,2,15705209292,1,-6865919547450,5,2,1,2849053249505,0,1,1,15705209292,7,3,1,6282013023230] ++ ([0,2,5,-10298879321175,3,23557813938,9,2,1,2849053249505,0,1,1,15705209292,11,3,1,6282013023230,0,2,9,-10298879321175,3,23557813938,13,3,1,2841200644859,0,2,9,23557813938,5,23557813938,15,4,1,6274160418584,0,3,13,-13731839094900,11,31410418584,7,31410418584,23,4] ++ [1,31410418584,0,1,7,25002410418584,31,5,1,23557813938,0,2,23,39263023230,15,31253013023230,34,2,1,6893740871134,0,1,2,-1192045277224,35,3,1,6885888266488,0,2,34,23557813938,3,-1788067915836,39,4,1,6878035661842,0,2,35,31410418584,7,-2384090554448,43,4,1,6878035661842])) ++ ([0,2,35,31410418584,11,-2384090554448,47,5,1,6870183057196,0,3,43,39263023230,39,39263023230,15,-2980113193060,55,5,1,627433057196,0,2,39,31253013023230,23,-2980113193060,63,6,1,619580452550,0,3,55,47115627876,47,37503615627876,31,-3576135831672,71,4,1,6274160418584,0,1,7,31410418584] ++ ([79,5,1,6266307813938,0,2,71,39263023230,15,39263023230,87,5,1,23557813938,0,2,71,31253013023230,23,39263023230,95,6,1,15705209292,0,3,87,47115627876,79,37503615627876,31,47115627876,103,5,1,6870183057196,0,2,71,-2980113193060,39,39263023230,111,6,1,6862330452550,0,3] ++ [103,47115627876,79,-3576135831672,47,47115627876,119,6,1,619580452550,0,3,103,37503615627876,87,-3576135831672,55,47115627876,127,7,1,611727847904,0,4,119,54968232522,111,43754218232522,95,-4172158470284,63,54968232522,255,8,1,0,0,1,127,4893822783232])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255],28,255,-24928516254315,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2864758458797,0,15535131875401,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,2856905854151,0,15527279270755,[(0, 7852604646)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨2,6297718232522,0,25849716405868,[(0, -3432959773725)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,6289865627876,0,25834011196576,[(2, 15705209292),(1, -6865919547450)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2849053249505,0,15511574061463,[(1, 15705209292)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6282013023230,0,25810453382638,[(5, -10298879321175),(3, 23557813938)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2849053249505,0,18313511683092,[(1, 15705209292)],[9,11,13,15,31,43,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6282013023230,0,32053203382638,[(9, -10298879321175),(3, 23557813938)],[11,15,31,43,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2841200644859,0,18289953869154,[(9, 23557813938),(5, 23557813938)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6274160418584,0,32021792964054,[(13, -13731839094900),(11, 31410418584),(7, 31410418584)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,31410418584,0,808042964054,[(7, 25002410418584)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,23557813938,0,768779940824,[(23, 39263023230),(15, 31253013023230)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6893740871134,0,36303887899382,[(2, -1192045277224)],[34,35,39,43,47,55,63,103,111,119,127,255]⟩] [⟨13,6885888266488,0,36280330085444,[(34, 23557813938),(3, -1788067915836)],[35,39,43,47,55,63,103,111,119,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6878035661842,0,36248919666860,[(35, 31410418584),(7, -2384090554448)],[39,47,55,63,103,111,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,6878035661842,0,42491669666860,[(35, 31410418584),(11, -2384090554448)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,6870183057196,0,42452406643630,[(43, 39263023230),(39, 39263023230),(15, -2980113193060)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,627433057196,0,4995906643630,[(39, 31253013023230),(23, -2980113193060)],[55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,619580452550,0,4948791015754,[(55, 47115627876),(47, 37503615627876),(31, -3576135831672)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6274160418584,0,32021792964054,[(7, 31410418584)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6266307813938,0,38225279940824,[(71, 39263023230),(15, 39263023230)],[79,95,111,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,23557813938,0,768779940824,[(71, 31253013023230),(23, 39263023230)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,15705209292,0,721664312948,[(87, 47115627876),(79, 37503615627876),(31, 47115627876)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6870183057196,0,42452406643630,[(71, -2980113193060),(39, 39263023230)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6862330452550,0,48648041015754,[(103, 47115627876),(79, -3576135831672),(47, 47115627876)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,619580452550,0,4948791015754,[(103, 37503615627876),(87, -3576135831672),(55, 47115627876)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,611727847904,0,4893822783232,[(119, 54968232522),(111, 43754218232522),(95, -4172158470284),(63, 54968232522)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,0,0,0,[(127, 4893822783232)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(27, 132, 804545060148436),(26, 132, 158560452761812),(25, 24, -41874947795648),(24, 40, -1381992496326080),(23, 9, -299485176229591),(22, 28, -8394365804716),(21, 6, -21599861648202),(20, 11, -362379120868521),(19, 3, -95194844893791),(18, 40, -46043996326080),(17, 9, -37289676229591),(16, 20, -682157058287980),(15, 6, -195585569896000),(14, 6, -195585569896000),(13, 3, -93238453338865),(12, 1, -29553521305264),(11, 11, -37756120868521),(10, 3, -20281844893791),(9, 8, -267616169230260),(8, 2, -49762801252878),(7, 3, -95289076149543),(6, 1, -24904958440377),(5, 3, -95289076149543),(4, 1, -24904958440377),(3, 2, -60132354015867),(2, 1, -28361476028040),(1, 1, -24920663649669),(0, 1, -24928516254315)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,22,[]⟩,⟨7,14,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,38,[1]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,4,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03663

namespace NOTTKernel.R03663
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,7,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03663
