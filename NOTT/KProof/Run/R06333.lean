import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,13],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003222061583,[],[[242336014233800000,0,1,2],[512295035603400000,0,2,3],[2013868357200000,0,4,5],[217066525167300000,0,5,6],[2633458608940000000,1,6],[4602945120000000,1,0],[4602945120000000,1,1],[4602945120000000,1,2],[4602945120000000,1,3],[4602945120000000,1,4],[4602945120000000,1,5]]⟩
def wire : List Int := (([7,6,-5464268681545,19,0,0,0,266107627966,0,0,1,1,0,265647333454,0,1,0,460294512,2,1,1,265647333454,0,1,0,460294512,3,2,1,265187038942,0,2,2,920589024,1,920589024,5,2,1,265187038942,0,1,1,2424280731362,7,3,1,264726744430] ++ [0,2,5,1380883536,3,1380883536,9,2,1,265187038942,0,1,1,5123870945058,11,3,1,264726744430,0,2,9,1380883536,3,5124331239570,13,3,1,264726744430,0,2,9,2424741025874,5,1380883536,15,4,1,264266449918,0,3,13,1841178048,11,1841178048,7,1841178048,23,4]) ++ ([1,264266449918,0,1,7,1841178048,31,5,1,263806155406,0,2,23,2301472560,15,2301472560,47,5,1,263806155406,0,1,15,22440156132,63,6,1,263345860894,0,2,47,2761767072,31,2761767072,77,4,1,1380883536,0,1,13,3224048695249,79,5,1,920589024,0,2] ++ [77,2301472560,15,3487394556143,95,6,1,460294512,0,2,79,2761767072,31,3750740417037,111,6,1,460294512,0,2,79,22900450644,47,1580075165364,127,7,1,0,0,3,111,3222061584,95,3222061584,63,1843421026258]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,77,79,95,111,127],19,127,-5464268681545,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,266107627966,0,1610340328200,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,77,79,95,111,127]⟩] [⟨1,265647333454,0,1609880033688,[(0, 460294512)],[1,3,5,7,9,11,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,265647333454,0,1609880033688,[(0, 460294512)],[2,3,7,11,15,23,31,47,63,79,95,111,127]⟩] [⟨3,265187038942,0,1608959444664,[(2, 920589024),(1, 920589024)],[3,7,11,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,265187038942,0,1608959444664,[(1, 2424280731362)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,264726744430,0,1607578561128,[(5, 1380883536),(3, 1380883536)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,265187038942,0,1608959444664,[(1, 5123870945058)],[9,11,13,15,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,264726744430,0,1607578561128,[(9, 1380883536),(3, 5124331239570)],[11,15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,264726744430,0,1607578561128,[(9, 2424741025874),(5, 1380883536)],[13,15,31,47,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,264266449918,0,1605737383080,[(13, 1841178048),(11, 1841178048),(7, 1841178048)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,264266449918,0,1848484265890,[(7, 1841178048)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,263806155406,0,1846182793330,[(23, 2301472560),(15, 2301472560)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,263806155406,0,1583297226948,[(15, 22440156132)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,263345860894,0,1843421026258,[(47, 2761767072),(31, 2761767072)],[63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1380883536,0,8285301216,[(13, 3224048695249)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,920589024,0,5983828656,[(77, 2301472560),(15, 3487394556143)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,460294512,0,3222061584,[(79, 2761767072),(31, 3750740417037)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,460294512,0,3222061584,[(79, 22900450644),(47, 1580075165364)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 3222061584),(95, 3222061584),(63, 1843421026258)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,47,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(18, 58, 33161265274635),(17, 18, 14616752594434),(16, 21, 28923066905376),(15, 10, 17483069556276),(14, 2, 5494754202262),(13, 19, -45529214125853),(12, 8, -15735922791194),(11, 11, -29845764909027),(10, 3, -13955637066937),(9, 8, -15915444040250),(8, 2, -953343188236),(7, 3, -1015669675317),(6, 1, -339937441975),(5, 3, -13961160601081),(4, 1, -3039527655671),(3, 2, -10925775596018),(2, 1, -5463808387033),(1, 1, -5463808387033),(0, 1, -5464268681545)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,43,44,57,60,68,71,75,81,84,87,89]
def hB000P00000_2 : List Nat := [104,118,121,125,131,134,137,139,140,141,152,155,167,170,177,183,188,191,192]
def hB000P00000_3 : List Nat := [200,201,207,212,213,218,221,222]
def batchB000 : List Choice := [⟨2,223,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def hB001P00000_1 : List Nat := [1,31,33,34,35,45,48,56,59,66,72,75,78,82,83,89,92]
def hB001P00000_2 : List Nat := [97,100]
def batchB001 : List Choice := [⟨3,101,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨5,63,[1,24,27,29,43,46,50,56,59,62]⟩]
def batchB003 : List Choice := [⟨7,70,[1,2,16,17,20,27,33,36,37,40,41,48,49,55,58,59,64,65,68,69]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,19,[1,2,8,11,12,17,18]⟩,⟨31,3,[2]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 66975165433801692215741910509793550223415955505938665419701186077934182960027756284007525930068121688630937892803352362449051768403764507233179855311838410452894826875794800311574463305044366244483390573228736401132987165373700666676420242792313738950682669847174410484349543721961029602192894752103843338880616408570412900777842537822065394256880530657424726641970258952318379944794624108799777278807819804758475635237814290)] 9 19504660346160166724792489986)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(4503599627370496, 10, 5393669213389525478551558676440227629882674817307764919191075905672824472827623120909622822487766055885840008706200072117266309113297730379717313301747349286836589498466810276285432984885740985122358998320927757931951308679755582465652391049107824647871339526269454856440974113744469786800981077039143803179997468594644652402313753295843147794)] 1 23),(Sparse.frame 125 [(2251799813685248, 12, 1111342405188552798450968164229648694075637751781708579128071743254603342649573868790095997282679494474276097757857589252146661686733434783297086051733415076273215476273916651891058936963324100945883452993413526684441212686892688551093673687430166448001130330253505885237795472372099883737076841853562779250754963149476995641377442415437986977824058193065690523646077654210214965124557545845027381946114066)] 6 2270641311323289611),(Sparse.frame 126 [(2251799813685248, 12, 20670471559551855532474662554976890041888390312966696835103191890261026442250663163235742870315140062319729833792172422815304009806933215627474244076473792033947623485672627143990423825309322121957518958445755728751129000124425255949403932739450274271838559288587246042222163215264481586677920418657126245588369002799999574558258757491287296512811992971573280536434244816592522581424833145904937450650738706)] 7 4650273405590097123335),(Sparse.frame 127 [(562949953421312, 13, 66975165433801692215741910509793550223415955505938665419701186077934182960027756284007525930068121688630937892803352362449051768403764507233179855311838410452894826875794800311574463305044366244483390573228736401132987165373700666676420242792313738950682669847174410484349543721961029602192894752103843338880616408570412900777842537822065394256880530657424726641970258952318379944794624108799777278807819804758475635237814290)] 7 4650273405590097123335)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 2, 4953257432077945697864725017244820842747629301423702816266095362066)] 1 63),(Sparse.frame 127 [(562949953421312, 13, 66975165433801692215741910509793550223415955505938665419701186077934182960027756284007525930068121688630937892803352362449051768403764507233179855311838410452894826875794800311574463305044366244483390573228736401132987165373700666676420242792313738950682669847174410484349543721961029602192894752103843338880616408570412900777842537822065394256880530657424726641970258952318379944794624108799777278807819804758475635237814290)] 6 2270641311323289611)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 223 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 206364887498941087083418172790570780507750533342101968723343367345442013206366322604399137141819467571379083989230358367479547181784112857542758596618901310736745004154494039716077794850997173339917768034086020819127270948527079003564674139328723710926351668049209469032036778546723291671511896490821777000712985880523379377263809339265156606364491692849571066668728205762692577864717796810770)] 8 9523759934648518908590083)]
theorem rootB001 : Sparse.beginGate view 3 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 12, 206364887498941087083418172790570780507750533342101968723343367345442013206366322604399137141819467571379083989230358367479547181784112857542758596618901310736745004154494039716077794850997173339917768034086020819127270948527079003564674139328723710926351668049209469032036778546723291671511896490821777000712985880523379377263809339265156606364491692849571066668728205762692577864717796810770)] 2 129071)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 101 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R06333

namespace NOTTKernel.R06333
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,13],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06333
