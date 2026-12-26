import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,109],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30078947094264,[],[[218557152880500000,3,1,2,1],[432537424887000000,4,1,2],[105384030225600000,7,5,6],[65208141644580000000,1,7],[4345804789602000000000,5,6,7],[59185102925700000,16],[318347544717000,28,4,6,3],[98683867830000000,1,0],[98683867830000000,1,1],[98683867830000000,1,2],[98683867830000000,1,3],[98683867830000000,1,4],[98683867830000000,1,5],[98683867830000000,1,6]]⟩
def wire : List Int := (([8,7,-19654426553633,23,0,0,0,2961197119066,0,0,1,1,0,3062870071911,0,1,0,-101672952845,2,1,0,23026235825,0,1,0,2938170883241,3,2,1,124699188670,0,2,2,-203345905690,1,5876341766482,5,2,1,5124933453770,0,1,1,-4124126763718,7,3,1,2186762570529] ++ [0,2,5,8814512649723,3,-6186190145577,13,3,1,7443352278463,0,1,5,-6955256474079,15,4,1,4505181395222,0,2,13,11752683532964,7,-9273675298772,19,3,1,15293878170,0,1,3,328215931500,23,4,1,2077357260029,0,2,19,-8248253527436,7,437621242000,31,5,1,4395776084722,0,2]) ++ ([23,-11592094123465,15,547026552500,45,4,1,3054155118263,0,1,13,17556788640800,47,5,1,115984235022,0,2,45,14690854416205,15,21945985801000,63,6,1,6578924522,0,2,47,656431863000,31,26335182961200,77,4,1,8161776478893,0,1,13,-2873696801720,79,5,1,5223605595652,0,2,77,14690854416205] ++ ([15,-3592121002150,95,6,1,5114200285152,0,2,79,656431863000,31,-4310545202580,109,5,1,3772579318693,0,2,77,21945985801000,45,-3592121002150,111,6,1,834408435452,0,3,109,17629025299446,79,26335182961200,47,-4310545202580,127,7,1,725003124952,0,3,111,765837173500,95,30724380121400,63,-5028969403010,237,6] ++ [1,3047576193741,0,1,109,4350018749712,239,7,1,109405310500,0,2,237,20567196182687,111,5075021874664,255,8,1,0,0,2,239,875242484000,127,5800024999616])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,237,239,255],23,255,-19654426553633,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2961197119066,0,10328931815956,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] [⟨1,3062870071911,0,13470448604887,[(0, -101672952845)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩]) (HAppend.hAppend [⟨2,23026235825,0,7390760932715,[(0, 2938170883241)],[2,3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,124699188670,0,7594106838405,[(2, -203345905690),(1, 5876341766482)],[3,7,15,19,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5124933453770,0,22914310611557,[(1, -4124126763718)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2186762570529,0,14099797961834,[(5, 8814512649723),(3, -6186190145577)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,7443352278463,0,33675130516611,[(5, -6955256474079)],[13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4505181395222,0,23373473260606,[(13, 11752683532964),(7, -9273675298772)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,15293878170,0,7265890906905,[(3, 328215931500)],[19,23,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2077357260029,0,15514144434341,[(19, -8248253527436),(7, 437621242000)],[23,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4395776084722,0,27106238557806,[(23, -11592094123465),(15, 547026552500)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨11,3054155118263,0,16118341875811,[(13, 17556788640800)],[45,47,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,115984235022,0,1427487459606,[(45, 14690854416205),(15, 21945985801000)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6578924522,0,771055596606,[(47, 656431863000),(31, 26335182961200)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,8161776478893,0,45525275459110,[(13, -2873696801720)],[77,79,95,109,111,127,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5223605595652,0,32285447319864,[(77, 14690854416205),(15, -3592121002150)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5114200285152,0,36524405121016,[(79, 656431863000),(31, -4310545202580)],[95,127,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3772579318693,0,23579289658110,[(77, 21945985801000),(45, -3592121002150)],[109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,834408435452,0,5950264358664,[(109, 17629025299446),(79, 26335182961200),(47, -4310545202580)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,725003124952,0,5800024999616,[(111, 765837173500),(95, 30724380121400),(63, -5028969403010)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 109 (default : Site)) (HAppend.hAppend [⟨20,3047576193741,0,21442438666687,[(109, 4350018749712)],[237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,109405310500,0,875242484000,[(237, 20567196182687),(111, 5075021874664)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 875242484000),(127, 5800024999616)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,237,239]⟩
def initial : Sparse.Cells := [(22, 54, 141186273568974),(21, 14, 44374651759194),(20, 2, -19933971351196),(19, 40, -147442772950860),(18, 12, -37726031750952),(17, 2, -28634008850620),(16, 14, -438518501734254),(15, 5, -138528087473722),(14, 1, -33709179545995),(13, 14, -40124035605114),(12, 5, -15945174818602),(11, 1, -13278694103475),(10, 9, -264477666752312),(9, 5, -103564024009655),(8, 2, -30142927453078),(7, 4, -105141278335332),(6, 1, -30835482744275),(5, 3, -58237453227705),(4, 1, -23880226270196),(3, 2, -30799359316078),(2, 1, -16716255670392),(1, 1, -19756099506478),(0, 1, -19654426553633)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,20,[]⟩,⟨5,3,[]⟩,⟨7,8,[]⟩,⟨13,0,[]⟩,⟨15,4,[]⟩,⟨19,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,5,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09831

namespace NOTTKernel.R09831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,109],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09831
