import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041519559584,[],[[333839987526700000,4,3,4],[16204291898500000,3,5,6,5],[31611573304810000,7,6,7],[166919993763350000000,25,7,20,173],[51899449480000000,1,0],[51899449480000000,1,1],[51899449480000000,1,2],[51899449480000000,1,3],[51899449480000000,1,4],[51899449480000000,1,5],[51899449480000000,1,6],[51899449480000000,1,7]]⟩
def wire : List Int := ((([8,1,-26038993049160,33,0,0,0,3379919434847,0,0,1,1,1,3374729489899,0,1,0,5189944948,2,1,1,3374729489899,0,1,0,5189944948,3,2,1,3612575055871,0,2,2,-475691131944,1,-475691131944,5,2,1,4413350701829,0,1,1,-2077242423860,7,3,1,4651196267801] ++ [0,2,5,-713536697916,3,-3115863635790,11,3,1,25949724737,0,1,3,10759875993402,15,4,1,1064570936667,0,2,11,-4154484847720,7,14346501324536,21,3,1,7503525121229,0,1,5,-9270523258200,23,4,1,7741370687201,0,2,21,-951382263888,7,-12360697677600,31,5,1,4154745356067,0,2]) ++ ([23,17933126655670,15,-15450872097000,37,3,1,4231047846431,0,1,5,546908566194,39,4,1,4468893412403,0,2,37,-951382263888,7,729211421592,47,5,1,882268081269,0,2,39,17933126655670,15,911514276990,53,4,1,7321222265831,0,2,37,-12360697677600,21,729211421592,55,5,1,7559067831803,0,3] ++ [53,-1189227829860,39,-15450872097000,23,911514276990,63,6,1,3972442500669,0,3,55,21519751986804,47,-18541046516400,31,1093817132388,95,6,1,364735345132,0,1,31,22740060065610,127,7,1,182432489734,0,2,95,1276119987786,63,26530070076545,133,3,1,4230918212095,0,1,5,547297469202,135,4,1,4468763778067])) ++ (([0,2,133,-951382263888,7,729729958936,143,5,1,882138446933,0,2,135,17933126655670,15,912162448670,149,4,1,7321092631495,0,2,133,-12360697677600,21,729729958936,151,5,1,7558938197467,0,3,149,-1189227829860,135,-15450872097000,23,912162448670,159,6,1,3972312866333,0,3,151,21519751986804,143,-18541046516400] ++ [31,1094594938404,165,4,1,4048615356697,0,2,133,729211421592,37,729729958936,167,5,1,4286460922669,0,3,165,-1189227829860,135,911514276990,39,912162448670,175,6,1,699835591535,0,3,167,21519751986804,143,1093817132388,47,1094594938404,181,5,1,7138789776097,0,3,165,-15450872097000,149,911514276990,53,912162448670]) ++ ([183,6,1,7376635342069,0,4,181,-1427073395832,167,-18541046516400,151,1093817132388,55,1094594938404,191,7,1,3790010010935,0,4,183,25106377317938,175,-21631220935800,159,1276119987786,63,1277027428138,223,7,1,182302855398,0,2,159,26530070076545,95,1277027428138,255,8,1,0,0,3,223,1458422843184,191,30320080087480] ++ [127,1459459917872])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,133,135,143,149,151,159,165,167,175,181,183,191,223,255],33,255,-26038993049160,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3379919434847,0,16159528198618,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,133,135,143,149,151,159,165,167,175,181,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3374729489899,0,16154338253670,[(0, 5189944948)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,133,135,143,149,151,159,165,167,175,181,183,191,223,255]⟩] [⟨2,3374729489899,0,16154338253670,[(0, 5189944948)],[2,3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3612575055871,0,16630029385614,[(2, -475691131944),(1, -475691131944)],[3,7,11,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4413350701829,0,23657602866552,[(1, -2077242423860)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,133,135,143,149,151,159,165,167,175,181,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4651196267801,0,24371139564468,[(5, -713536697916),(3, -3115863635790)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,25949724737,0,5870153392212,[(3, 10759875993402)],[11,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1064570936667,0,10024638239932,[(11, -4154484847720),(7, 14346501324536)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,7503525121229,0,42457254728714,[(5, -9270523258200)],[21,23,31,53,55,63,95,127,149,151,159,181,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,7741370687201,0,43408636992602,[(21, -951382263888),(7, -12360697677600)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4154745356067,0,25475510336932,[(23, 17933126655670),(15, -15450872097000)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,4231047846431,0,26430227869799,[(5, 546908566194)],[37,39,47,53,55,63,127,165,167,175,181,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,4468893412403,0,27381610133687,[(37, -951382263888),(7, 729211421592)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,882268081269,0,9448483478017,[(39, 17933126655670),(15, 911514276990)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,7321222265831,0,48320054151361,[(37, -12360697677600),(21, 729211421592)],[53,55,63,127,181,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,7559067831803,0,49509281981221,[(53, -1189227829860),(39, -15450872097000),(23, 911514276990)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3972442500669,0,27989529994417,[(55, 21519751986804),(47, -18541046516400),(31, 1093817132388)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,364735345132,0,2735450271322,[(31, 22740060065610)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,182432489734,0,1459459917872,[(95, 1276119987786),(63, 26530070076545)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,4230918212095,0,26429190795111,[(5, 547297469202)],[133,135,143,149,151,159,165,167,175,181,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,4468763778067,0,27380573058999,[(133, -951382263888),(7, 729729958936)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,882138446933,0,9447446403329,[(135, 17933126655670),(15, 912162448670)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,7321092631495,0,48319017076673,[(133, -12360697677600),(21, 729729958936)],[149,151,159,181,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,7558938197467,0,49508244906533,[(149, -1189227829860),(135, -15450872097000),(23, 912162448670)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3972312866333,0,27988492919729,[(151, 21519751986804),(143, -18541046516400),(31, 1094594938404)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨25,4048615356697,0,29019383308624,[(133, 729211421592),(37, 729729958936)],[165,167,175,181,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,4286460922669,0,30208611138484,[(165, -1189227829860),(135, 911514276990),(39, 912162448670)],[167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,699835591535,0,8688859151680,[(167, 21519751986804),(143, 1093817132388),(47, 1094594938404)],[175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,7138789776097,0,53999384009586,[(165, -15450872097000),(149, 911514276990),(53, 912162448670)],[181,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,7376635342069,0,55426457405418,[(181, -1427073395832),(167, -18541046516400),(151, 1093817132388),(55, 1094594938404)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,3790010010935,0,30320080087480,[(183, 25106377317938),(175, -21631220935800),(159, 1276119987786),(63, 1277027428138)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,182302855398,0,1458422843184,[(159, 26530070076545),(95, 1277027428138)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(223, 1458422843184),(191, 30320080087480),(127, 1459459917872)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,133,135,143,149,151,159,165,167,175,181,183,191,223]⟩
def initial : Sparse.Cells := [(32, 194, 789427816471824),(31, 37, -28490265944228),(30, 120, -2899937127063528),(29, 36, -1513730472739080),(28, 6, -234076810950864),(27, 28, -288572910066312),(26, 10, -277557113744000),(25, 2, -53668943640220),(24, 28, -733629819438840),(23, 10, -415001159285516),(22, 2, -76576284563806),(21, 9, -122951919727020),(20, 4, -114401238415830),(19, 1, -27563748058870),(18, 37, -28516063177092),(17, 9, -49195655501890),(16, 28, -733647449708536),(15, 10, -415006603927628),(14, 2, -76577192004158),(13, 9, -122957105100460),(12, 4, -114403182930870),(11, 1, -27564136961878),(10, 9, -253856196092380),(9, 4, -163490342052840),(8, 1, -37381568786272),(7, 5, -84844000177220),(6, 2, -31499236485508),(5, 3, -88075297969880),(4, 1, -28111045528072),(3, 2, -53018988472312),(2, 1, -26033803104212),(1, 1, -26033803104212),(0, 1, -26038993049160)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,39,[]⟩]
def batchB002 : List Choice := [⟨3,31,[]⟩,⟨5,9,[]⟩,⟨7,6,[]⟩,⟨11,35,[29,30]⟩]
def batchB006 : List Choice := [⟨15,15,[10]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[1,2,3]⟩,⟨127,0,[]⟩,⟨133,3,[]⟩,⟨135,2,[]⟩,⟨143,2,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨165,0,[]⟩,⟨167,0,[]⟩,⟨175,1,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB006))
end NOTTKernel.R06885

namespace NOTTKernel.R06885
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06885
