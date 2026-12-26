import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,35],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10095073847831,[],[[48901996902860000,7,4,5],[2314848504060000000,1,6],[28289771281610000000,1,7],[2073106793104000000000,5,5,7],[118842309790000000,1,0],[118842309790000000,1,1],[118842309790000000,1,2],[118842309790000000,1,3],[118842309790000000,1,4],[118842309790000000,1,5]]⟩
def wire : List Int := (([8,2,-27131813427606,32,0,0,0,3131767364440,0,0,1,1,0,3119883133461,0,1,0,11884230979,2,1,1,6408449059586,0,1,0,-3276681695146,3,2,1,6396564828607,0,2,2,23768461958,1,-6553363390292,5,2,1,3107998902482,0,1,1,23768461958,7,3,1,6384680597628] ++ ([0,2,5,-9830045085438,3,35652692937,9,2,1,3107998902482,0,1,1,23768461958,11,3,1,6384680597628,0,2,9,-9830045085438,3,35652692937,13,3,1,3096114671503,0,2,9,35652692937,5,35652692937,15,4,1,6372796366649,0,3,13,-13106726780584,11,47536923916,7,47536923916,23,4] ++ [1,267137543343,0,1,7,24470172217140,31,5,1,255253312364,0,2,23,59421154895,15,30587715271425,34,2,1,7140550932685,0,1,2,-1464203746198,35,3,1,7128666701706,0,2,34,35652692937,3,-2196305619297,39,4,1,7116782470727,0,2,35,47536923916,7,-2928407492396,43,4,1,7116782470727])) ++ (([0,2,35,47536923916,11,-2928407492396,47,5,1,7104898239748,0,3,43,59421154895,39,59421154895,15,-3660509365495,55,5,1,999239416442,0,2,39,30587715271425,23,-3660509365495,63,6,1,987355185463,0,3,55,71305385874,47,36705258325710,31,-4392611238594,77,4,1,2864629821097,0,1,13,925939401624] ++ [79,5,1,6141311516243,0,2,77,-16383408475730,15,1157424252030,95,6,1,23768461958,0,2,79,36705258325710,31,1388909102436,111,6,1,6873413389342,0,2,79,-4392611238594,47,1388909102436,127,7,1,755870335057,0,3,111,42822801379995,95,-5124713111693,63,1620393952842,163,4,1,6372796366649,0,1]) ++ ([35,3023481340228,167,5,1,6360912135670,0,2,163,59421154895,39,3779351675285,171,5,1,6360912135670,0,2,163,59421154895,43,3779351675285,175,6,1,6349027904691,0,3,171,71305385874,167,71305385874,47,4535222010342,183,6,1,243369081385,0,2,167,36705258325710,55,4535222010342,191,7,1,231484850406] ++ [0,3,183,83189616853,175,42822801379995,63,5291092345399,239,7,1,6117543054285,0,2,175,1620393952842,111,5291092345399,255,8,1,0,0,3,239,48940344434280,191,1851878803248,127,6046962680456])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255],32,255,-27131813427606,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3131767364440,0,17046359650733,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3119883133461,0,17034475419754,[(0, 11884230979)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239,255]⟩] [⟨2,6408449059586,0,26900173198129,[(0, -3276681695146)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6396564828607,0,26876404736171,[(2, 23768461958),(1, -6553363390292)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,163,167,171,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3107998902482,0,17010706957796,[(1, 23768461958)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6384680597628,0,26840752043234,[(5, -9830045085438),(3, 35652692937)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3107998902482,0,19827799854977,[(1, 23768461958)],[9,11,13,15,31,43,47,63,77,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6384680597628,0,32946410866540,[(9, -9830045085438),(3, 35652692937)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3096114671503,0,19792147162040,[(9, 35652692937),(5, 35652692937)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6372796366649,0,32898873942624,[(13, -13106726780584),(11, 47536923916),(7, 47536923916)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,267137543343,0,2370579826094,[(7, 24470172217140)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,255253312364,0,2311158671199,[(23, 59421154895),(15, 30587715271425)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7140550932685,0,37141195318721,[(2, -1464203746198)],[34,35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩] [⟨13,7128666701706,0,37105542625784,[(34, 35652692937),(3, -2196305619297)],[35,39,43,47,55,63,111,127,163,167,171,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7116782470727,0,37058005701868,[(35, 47536923916),(7, -2928407492396)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7116782470727,0,43907650629252,[(35, 47536923916),(11, -2928407492396)],[43,47,63,111,127,171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7104898239748,0,43848229474357,[(43, 59421154895),(39, 59421154895),(15, -3660509365495)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,999239416442,0,6470290430443,[(39, 30587715271425),(23, -3660509365495)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,987355185463,0,7142971148647,[(55, 71305385874),(47, 36705258325710),(31, -4392611238594)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨19,2864629821097,0,21244099418743,[(13, 925939401624)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6141311516243,0,37627507894473,[(77, -16383408475730),(15, 1157424252030)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,23768461958,0,922249568763,[(79, 36705258325710),(31, 1388909102436)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6873413389342,0,48869764060451,[(79, -4392611238594),(47, 1388909102436)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,755870335057,0,6046962680456,[(111, 42822801379995),(95, -5124713111693),(63, 1620393952842)],[127,255]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6372796366649,0,38699747900706,[(35, 3023481340228)],[163,167,171,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,6360912135670,0,38640326745811,[(163, 59421154895),(39, 3779351675285)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6360912135670,0,44745985569117,[(163, 59421154895),(43, 3779351675285)],[171,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,6349027904691,0,44674680183243,[(171, 71305385874),(167, 71305385874),(47, 4535222010342)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,243369081385,0,1935068420101,[(167, 36705258325710),(55, 4535222010342)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,231484850406,0,1851878803248,[(183, 83189616853),(175, 42822801379995),(63, 5291092345399)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨30,6117543054285,0,48940344434280,[(175, 1620393952842),(111, 5291092345399)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 48940344434280),(191, 1851878803248),(127, 6046962680456)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,163,167,171,175,183,191,239]⟩
def initial : Sparse.Cells := [(31, 255, 2403949333508548),(30, 68, -2078181083904360),(29, 96, 501005560158732),(28, 18, 28157408301354),(27, 38, -1194556721826982),(26, 9, -278206067174947),(25, 9, -278206067174947),(24, 3, -91217232641636),(23, 91, -74872533310168),(22, 30, -1103932102647344),(21, 21, -39818569156037),(20, 10, -357651647680464),(19, 2, -52269137280216),(18, 40, -173002685674764),(17, 9, -64800847548167),(16, 20, -730132524629660),(15, 6, -209843208049706),(14, 6, -209843208049706),(13, 3, -100287676662320),(12, 1, -31872698868950),(11, 11, -64497504859469),(10, 3, -27502403030526),(9, 8, -281875087465028),(8, 2, -54121016083464),(7, 3, -100912919681946),(6, 1, -27096160734669),(5, 3, -100912919681946),(4, 1, -27096160734669),(3, 2, -64058019247713),(2, 1, -30408495122752),(1, 1, -27119929196627),(0, 1, -27131813427606)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,6,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,12,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB016 : List Choice := [⟨63,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R03724

namespace NOTTKernel.R03724
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,35],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03724
