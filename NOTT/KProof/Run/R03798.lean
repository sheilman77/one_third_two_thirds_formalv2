import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090057275936,[],[[50000000000000000,7,4,5],[33821039111870000000,1,7],[1629153248305000000000,5,5,7],[112571594920000000,1,0],[112571594920000000,1,1],[112571594920000000,1,2],[112571594920000000,1,3],[112571594920000000,1,4],[112571594920000000,1,5],[112571594920000000,1,6]]⟩
def wire : List Int := (([8,2,-30413111242941,28,0,0,0,3460904027631,0,0,1,1,0,3449646868139,0,1,0,11257159492,2,1,1,6321550116444,0,1,0,-2860646088813,3,2,1,6310292956952,0,2,2,22514318984,1,-5721292177626,5,2,1,3438389708647,0,1,1,22514318984,7,3,1,6299035797460] ++ ([0,2,5,-8581938266439,3,33771478476,9,2,1,3438389708647,0,1,1,22514318984,11,3,1,6299035797460,0,2,9,-8581938266439,3,33771478476,13,3,1,3427132549155,0,2,9,33771478476,5,33771478476,15,4,1,6287778637968,0,3,13,-11442584355252,11,45028637968,7,45028637968,23,4] ++ [1,45028637968,0,1,7,25016028637968,31,5,1,33771478476,0,2,23,56285797460,15,31270035797460,34,2,1,8051986460342,0,1,2,-3460872687796,35,3,1,8040729300850,0,2,34,33771478476,3,-5191309031694,39,4,1,8029472141358,0,2,35,45028637968,7,-6921745375592,43,4,1,8029472141358])) ++ ([0,2,35,45028637968,11,-6921745375592,47,5,1,8018214981866,0,3,43,56285797460,39,56285797460,15,-8652181719490,55,5,1,1775464981866,0,2,39,31270035797460,23,-8652181719490,63,6,1,1764207822374,0,3,55,67542956952,47,37524042956952,31,-10382618063388,79,5,1,6276521478476,0,1,15,56285797460] ++ ([95,6,1,22514318984,0,2,79,37524042956952,31,67542956952,111,6,1,8006957822374,0,2,79,-10382618063388,47,67542956952,127,7,1,1752950662882,0,3,111,43778050116444,95,-12113054407286,63,78800116444,171,5,1,6276521478476,0,1,43,8764753314410,175,6,1,6265264318984,0,2,171,67542956952] ++ [47,10517703977292,191,7,1,11257159492,0,2,175,43778050116444,63,12270654640174,239,7,1,6254007159492,0,2,175,78800116444,111,12270654640174,255,8,1,0,0,3,239,50032057275936,191,90057275936,127,14023605303056])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255],28,255,-30413111242941,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3460904027631,0,18502241500187,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3449646868139,0,18490984340695,[(0, 11257159492)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] [⟨2,6321550116444,0,27106694085610,[(0, -2860646088813)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6310292956952,0,27084179766626,[(2, 22514318984),(1, -5721292177626)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3438389708647,0,18468470021711,[(1, 22514318984)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6299035797460,0,27050408288150,[(5, -8581938266439),(3, 33771478476)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3438389708647,0,21839316773406,[(1, 22514318984)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6299035797460,0,33293158288150,[(9, -8581938266439),(3, 33771478476)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3427132549155,0,21805545294930,[(9, 33771478476),(5, 33771478476)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6287778637968,0,33248129650182,[(13, -11442584355252),(11, 45028637968),(7, 45028637968)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,45028637968,0,2034379650182,[(7, 25016028637968)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,33771478476,0,1978093852722,[(23, 56285797460),(15, 31270035797460)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,8051986460342,0,43777090786966,[(2, -3460872687796)],[34,35,39,43,47,55,63,111,127,171,175,191,239,255]⟩] [⟨13,8040729300850,0,43743319308490,[(34, 33771478476),(3, -5191309031694)],[35,39,43,47,55,63,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,8029472141358,0,43698290670522,[(35, 45028637968),(7, -6921745375592)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,8029472141358,0,49941040670522,[(35, 45028637968),(11, -6921745375592)],[43,47,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,8018214981866,0,49884754873062,[(43, 56285797460),(39, 56285797460),(15, -8652181719490)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1775464981866,0,12428254873062,[(39, 31270035797460),(23, -8652181719490)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1764207822374,0,12360711916110,[(55, 67542956952),(47, 37524042956952),(31, -10382618063388)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6276521478476,0,39434593852722,[(15, 56285797460)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,22514318984,0,1910550895770,[(79, 37524042956952),(31, 67542956952)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,8006957822374,0,57801655419500,[(79, -10382618063388),(47, 67542956952)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1752950662882,0,14023605303056,[(111, 43778050116444),(95, -12113054407286),(63, 78800116444)],[127,255]⟩])) (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨23,6276521478476,0,43935650349332,[(43, 8764753314410)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6265264318984,0,43868107392380,[(171, 67542956952),(47, 10517703977292)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,11257159492,0,90057275936,[(175, 43778050116444),(63, 12270654640174)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,6254007159492,0,50032057275936,[(175, 78800116444),(111, 12270654640174)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 50032057275936),(191, 90057275936),(127, 14023605303056)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(27, 207, 1813677743740637),(26, 54, -1735676705880440),(25, 66, 366087991935960),(24, 26, -841104970479584),(23, 6, -192767620552516),(22, 87, -744462076793075),(21, 28, -1240198868353272),(20, 19, -81190056400601),(19, 8, -299392095770588),(18, 40, -421862526218960),(17, 9, -116912509246579),(16, 20, -859096687214620),(15, 6, -245356140438976),(14, 6, -245356140438976),(13, 3, -116457865878307),(12, 1, -36734630019550),(11, 11, -82733276812101),(10, 3, -33220038433893),(9, 8, -299842382150268),(8, 2, -60691136571978),(7, 3, -108268124347797),(6, 1, -30379339764465),(5, 3, -108268124347797),(4, 1, -30379339764465),(3, 2, -69374389273845),(2, 1, -33273757331754),(1, 1, -30401854083449),(0, 1, -30413111242941)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,16,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03798

namespace NOTTKernel.R03798
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03798
