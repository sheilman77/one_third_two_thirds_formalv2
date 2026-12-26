import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026855634160,[],[[3295483647700000,4,3,4],[43465793471920000,7,4,5],[12772434234090000000,1,6],[35096976045810000000,1,7],[840238696881000000000,5,5,7],[33569542700000000,1,0],[33569542700000000,1,1],[33569542700000000,1,2],[33569542700000000,1,3],[33569542700000000,1,4],[33569542700000000,1,5]]⟩
def wire : List Int := (([8,2,-42165534349695,28,0,0,0,4807082753608,0,0,1,1,0,4806124911434,0,1,0,957842174,2,1,1,4803725799338,0,1,0,3356954270,3,2,1,6723348950790,0,2,2,-3839246302904,1,-3834448078712,5,2,1,4802767957164,0,1,1,6713908540,7,3,1,6722391108616] ++ ([0,2,5,-5758869454356,3,2873526522,9,2,1,4767414008592,0,1,1,77421805684,11,3,1,6684638047948,0,2,9,-5751672118068,3,116132708526,13,3,1,4764057054322,0,2,9,10070862810,5,116132708526,15,4,1,6683680205774,0,3,13,-7678492605808,11,3831368696,7,154843611368,23,4] ++ [1,1322668234791,0,1,7,21598891495300,31,5,1,1283957331949,0,2,23,193554514210,15,26998614369125,35,3,1,9386093949950,0,1,3,-7988234997480,39,4,1,9385136107776,0,2,35,3831368696,7,-10650979996640,43,4,1,9347383047108,0,2,35,154843611368,11,-10650979996640,47,5,1,9346425204934])) ++ ([0,3,43,4789210870,39,193554514210,15,-13313724995800,55,5,1,3985413233951,0,2,39,26998614369125,23,-13313724995800,63,6,1,3946702331109,0,3,55,232265417052,47,32398337242950,31,-15976469994960,79,5,1,5406436782365,0,1,15,6386217117045,95,6,1,6713908540,0,2,79,32398337242950,31,7663460540454] ++ ([111,6,1,8069181781525,0,2,79,-15976469994960,47,7663460540454,127,7,1,2669458907700,0,3,111,37798060116775,95,-18639214994120,63,8940703963863,167,5,1,6715677200076,0,1,39,13347294538500,175,6,1,6676966297234,0,2,167,232265417052,47,16016753446200,183,6,1,1315954326251,0,2,167,32398337242950] ++ [55,16016753446200,191,7,1,1277243423409,0,3,183,270976319894,175,37798060116775,63,18686212353900,239,7,1,5399722873825,0,2,175,8940703963863,111,18686212353900,255,8,1,0,0,3,239,43197782990600,191,10217947387272,127,21355671261600])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255],28,255,-42165534349695,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4807082753608,0,26421165113802,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,4806124911434,0,26420207271628,[(0, 957842174)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,4803725799338,0,28335990041062,[(0, 3356954270)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,6723348950790,0,32175236343966,[(2, -3839246302904),(1, -3834448078712)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4802767957164,0,26413493363088,[(1, 6713908540)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6722391108616,0,32172362817444,[(5, -5758869454356),(3, 2873526522)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4767414008592,0,29710109434061,[(1, 77421805684)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6684638047948,0,37382362545755,[(9, -5751672118068),(3, 116132708526)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4764057054322,0,29700038571251,[(9, 10070862810),(5, 116132708526)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6683680205774,0,37378531177059,[(13, -7678492605808),(11, 3831368696),(7, 154843611368)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1322668234791,0,10573471322144,[(7, 21598891495300)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1283957331949,0,10379916807934,[(23, 193554514210),(15, 26998614369125)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,9386093949950,0,53508122891187,[(3, -7988234997480)],[35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,9385136107776,0,53504291522491,[(35, 3831368696),(7, -10650979996640)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,9347383047108,0,61307286194992,[(35, 154843611368),(11, -10650979996640)],[43,47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,9346425204934,0,61302496984122,[(43, 4789210870),(39, 193554514210),(15, -13313724995800)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3985413233951,0,26505677153366,[(39, 26998614369125),(23, -13313724995800)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3946702331109,0,28904159741172,[(55, 232265417052),(47, 32398337242950),(31, -15976469994960)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5406436782365,0,35114793510430,[(15, 6386217117045)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6713908540,0,2716456267480,[(79, 32398337242950),(31, 7663460540454)],[95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8069181781525,0,59153731378375,[(79, -15976469994960),(47, 7663460540454)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2669458907700,0,21355671261600,[(111, 37798060116775),(95, -18639214994120),(63, 8940703963863)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨22,6715677200076,0,42887260950116,[(39, 13347294538500)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6676966297234,0,48016007504047,[(167, 232265417052),(47, 16016753446200)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1315954326251,0,10488923707166,[(167, 32398337242950),(55, 16016753446200)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1277243423409,0,10217947387272,[(183, 270976319894),(175, 37798060116775),(63, 18686212353900)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,5399722873825,0,43197782990600,[(175, 8940703963863),(111, 18686212353900)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 43197782990600),(191, 10217947387272),(127, 21355671261600)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(27, 204, 509254881577530),(26, 49, -1635648720636024),(25, 73, -716101348166072),(24, 13, -182867933097690),(23, 23, -966731374872747),(22, 5, -213097156124405),(21, 82, -1752761618881830),(20, 26, -1360395058133526),(19, 19, -221007113424723),(18, 8, -327428480036816),(17, 37, -1130769972134382),(16, 8, -259896490757635),(15, 18, -1043097107865202),(14, 5, -279227180734121),(13, 5, -279833628816905),(12, 2, -107976918279522),(11, 11, -237063397276501),(10, 3, -75114758798955),(9, 8, -378518216973176),(8, 2, -84118813729482),(7, 3, -139607009687415),(6, 1, -42087154701837),(5, 3, -139911433284855),(4, 1, -42157862598981),(3, 2, -92000448284562),(2, 1, -42162177395425),(1, 1, -42164576507521),(0, 1, -42165534349695)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,15,[]⟩,⟨5,23,[]⟩,⟨7,18,[]⟩,⟨9,9,[]⟩]
def batchB005 : List Choice := [⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R04433

namespace NOTTKernel.R04433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04433
