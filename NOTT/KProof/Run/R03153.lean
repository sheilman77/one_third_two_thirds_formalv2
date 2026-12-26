import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019062465534,[],[[212830201403100000,4,1,2],[128823765304200000,4,3,4],[341731654966400000,4,4,5],[19035557608760000000,1,6],[1265311231749000000000,5,5,6],[27232093620000000,1,0],[27232093620000000,1,1],[27232093620000000,1,2],[27232093620000000,1,3],[27232093620000000,1,4],[27232093620000000,1,5]]⟩
def wire : List Int := (([7,2,-13335448273250,28,0,0,0,2074835403665,0,0,1,1,0,2320836282067,0,1,0,-246000878402,2,1,1,1302961670216,0,1,0,771873733449,3,2,1,1548962548618,0,2,2,-492001756804,1,1543747466898,5,2,1,4634039046072,0,1,1,-4626405528010,7,3,1,3862165312623] ++ ([0,2,5,2315621200347,3,-6939608292015,9,2,1,936091718522,0,1,1,2769489127090,11,3,1,164217985073,0,2,9,2315621200347,3,4154233690635,13,3,1,3249294482527,0,2,9,-6939608292015,5,4154233690635,15,4,1,2477420749078,0,3,13,3087494933796,11,-9252811056020,7,5538978254180,21,3] ++ [1,2159672594132,0,1,5,7423099355820,23,4,1,1387798860683,0,2,21,3087494933796,7,9897465807760,29,4,1,774928030587,0,2,21,5538978254180,13,9897465807760,31,5,1,3054297138,0,3,29,3859368667245,23,6923722817725,15,12371832259700,34,2,1,1938151902205,0,1,2,-1270380463978,35,3])) ++ ([1,2184152780607,0,2,34,-738002635206,3,-1905570695967,39,4,1,4497355544612,0,2,35,-9252811056020,7,-2540760927956,43,4,1,799408217062,0,2,35,5538978254180,11,-2540760927956,47,5,1,3112610981067,0,3,43,-11566013820025,39,6923722817725,15,-3175951159945,55,5,1,2022989092672,0,2,39,12371832259700] ++ ([23,-3175951159945,63,6,1,638244529127,0,3,55,8308467381270,47,14846198711640,31,-3811141391934,98,3,1,1299907373078,0,1,34,1914733587381,99,4,1,1545908251480,0,2,98,-984003513608,35,2552978116508,103,5,1,3859111015485,0,2,99,-11566013820025,39,3191222645635,107,5,1,161163687935,0,2] ++ [99,6923722817725,43,3191222645635,111,6,1,2474366451940,0,3,107,-13879216584030,103,8308467381270,47,3829467174762,119,6,1,1384744563545,0,2,103,14846198711640,55,3829467174762,127,7,1,0,0,3,119,9693211944815,111,17320565163580,63,4467711703889])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127],28,127,-13335448273250,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2074835403665,0,8209697182915,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨1,2320836282067,0,8860701843072,[(0, -246000878402)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] [⟨2,1302961670216,0,7437823449466,[(0, 771873733449)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩])) (HAppend.hAppend [⟨3,1548962548618,0,7929825206270,[(2, -492001756804),(1, 1543747466898)],[3,7,11,15,23,31,35,39,43,47,55,63,99,103,107,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4634039046072,0,17478016589200,[(1, -4626405528010)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3862165312623,0,17477758937440,[(5, 2315621200347),(3, -6939608292015)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,936091718522,0,6091212715982,[(1, 2769489127090)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,164217985073,0,3775591515635,[(9, 2315621200347),(3, 4154233690635)],[11,15,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3249294482527,0,14413404786960,[(9, -6939608292015),(5, 4154233690635)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2477420749078,0,13028402571655,[(13, 3087494933796),(11, -9252811056020),(7, 5538978254180)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2159672594132,0,10054917233380,[(5, 7423099355820)],[21,23,29,31,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1387798860683,0,7580293129680,[(21, 3087494933796),(7, 9897465807760)],[23,31,55,63,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,774928030587,0,4515938979200,[(21, 5538978254180),(13, 9897465807760)],[29,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3054297138,0,656570311955,[(29, 3859368667245),(23, 6923722817725),(15, 12371832259700)],[31,63,127]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1938151902205,0,11295801471048,[(2, -1270380463978)],[34,35,39,43,47,55,63,98,99,103,107,111,119,127]⟩] (HAppend.hAppend [⟨15,2184152780607,0,12171549479365,[(34, -738002635206),(3, -1905570695967)],[35,39,43,47,55,63,99,103,107,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,4497355544612,0,25148011344859,[(35, -9252811056020),(7, -2540760927956)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,799408217062,0,6632571225185,[(35, 5538978254180),(11, -2540760927956)],[43,47,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,3112610981067,0,19313910415529,[(43, -11566013820025),(39, 6923722817725),(15, -3175951159945)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨19,2022989092672,0,12776179085159,[(39, 12371832259700),(23, -3175951159945)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,638244529127,0,4467711703889,[(55, 8308467381270),(47, 14846198711640),(31, -3811141391934)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 34 (default : Site)) (HAppend.hAppend [⟨21,1299907373078,0,9381067883667,[(34, 1914733587381)],[98,99,103,107,111,119,127]⟩] [⟨22,1545908251480,0,10365071397275,[(98, -984003513608),(35, 2552978116508)],[99,103,107,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,3859111015485,0,24539410656455,[(99, -11566013820025),(39, 3191222645635)],[103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,161163687935,0,3441348579550,[(99, 6923722817725),(43, 3191222645635)],[107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,2474366451940,0,17320565163580,[(107, -13879216584030),(103, 8308467381270),(47, 3829467174762)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1384744563545,0,9693211944815,[(103, 14846198711640),(55, 3829467174762)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 9693211944815),(111, 17320565163580),(63, 4467711703889)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,98,99,103,107,111,119]⟩
def initial : Sparse.Cells := [(27, 105, 171202934607894),(26, 20, -127866772245900),(25, 40, -613982297519000),(24, 10, -61641314905960),(23, 10, -209559208007960),(22, 4, -48720667592760),(21, 1, -11919221416398),(20, 45, -174681867741711),(19, 10, -105064223101960),(18, 20, -363663626072720),(17, 6, -59762874457910),(16, 6, -133721821008910),(15, 3, -43476377012278),(14, 1, -13833955003779),(13, 15, -28795545733521),(12, 3, -17256034759746),(11, 4, -32869591011470),(10, 1, -10784755323842),(9, 8, -116917575312540),(8, 2, -31805189305604),(7, 3, -25281149424304),(6, 1, -10811960024562),(5, 3, -54864728044704),(4, 1, -18207854679662),(3, 2, -25093277981359),(2, 1, -12563574539801),(1, 1, -13581449151652),(0, 1, -13335448273250)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,17,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,31,[]⟩,⟨11,15,[]⟩]
def batchB006 : List Choice := [⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨34,8,[]⟩,⟨35,6,[]⟩,⟨39,0,[]⟩,⟨43,4,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨98,3,[]⟩,⟨99,2,[]⟩,⟨103,0,[]⟩,⟨107,1,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03153

namespace NOTTKernel.R03153
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03153
