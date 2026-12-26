import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004133637840,[],[[752326901950300000,0,3,4],[96526995532900000,0,5,6],[6169992162820000,7,6,7],[44723090444300000000,25,7,20,173],[5167047300000000,1,0],[5167047300000000,1,1],[5167047300000000,1,2],[5167047300000000,1,3],[5167047300000000,1,4],[5167047300000000,1,5],[5167047300000000,1,6],[5167047300000000,1,7]]⟩
def wire : List Int := (([8,1,-10388389941608,25,0,0,0,898595446725,0,0,1,1,1,898078741995,0,1,0,516704730,2,1,1,898078741995,0,1,0,516704730,3,2,1,897562037265,0,2,2,1033409460,1,1033409460,5,2,1,897562037265,0,1,1,1033409460,7,3,1,897045332535] ++ [0,2,5,1550114190,3,1550114190,11,3,1,897045332535,0,1,3,1550114190,15,4,1,896528627805,0,2,11,2066818920,7,2066818920,21,3,1,1050400487742,0,1,5,7064753668072,23,4,1,1049883783012,0,2,21,2066818920,7,6911915217595,31,5,1,1049367078282,0,2]) ++ ([23,2583523650,15,-764192252385,47,5,1,896011923075,0,1,15,2583523650,63,6,1,1048850373552,0,2,47,-917030702862,31,3100228380,85,4,1,279529411524,0,1,21,4048754260201,87,5,1,279012706794,0,2,85,2583523650,23,4819625336419,95,6,1,278496002064,0,2,87,3100228380] ++ ([31,5590496412637,127,7,1,277979297334,0,2,95,3616933110,63,5396097533526,149,4,1,772421190408,0,1,21,1111917189336,151,5,1,771904485678,0,2,149,2583523650,23,1389896486670,159,6,1,771387780948,0,2,151,3100228380,31,1667875784004,191,7,1,770871076218,0,2,159,3616933110] ++ [63,1945855081338,213,5,1,1550114190,0,2,149,4819625336419,85,1389896486670,215,6,1,1033409460,0,3,213,3100228380,151,5590496412637,87,1667875784004,223,7,1,516704730,0,3,215,3616933110,159,6361367488855,95,1945855081338,255,8,1,0,0,3,223,4133637840,191,6166968609744,127,2223834378672])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,149,151,159,191,213,215,223,255],25,255,-10388389941608,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,898595446725,0,6710651780286,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,149,151,159,191,213,215,223,255]⟩] [⟨1,898078741995,0,6710135075556,[(0, 516704730)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,149,151,159,191,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,898078741995,0,6710135075556,[(0, 516704730)],[2,3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,897562037265,0,6709101666096,[(2, 1033409460),(1, 1033409460)],[3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,897562037265,0,6709101666096,[(1, 1033409460)],[5,7,15,21,23,31,47,63,85,87,95,127,149,151,159,191,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,897045332535,0,6707551551906,[(5, 1550114190),(3, 1550114190)],[7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,897045332535,0,6707551551906,[(3, 1550114190)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,896528627805,0,6705484732986,[(11, 2066818920),(7, 2066818920)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1050400487742,0,5449501546201,[(5, 7064753668072)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1049883783012,0,6495251691373,[(21, 2066818920),(7, 6911915217595)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1049367078282,0,7540485131815,[(23, 2583523650),(15, -764192252385)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,896011923075,0,6702901209336,[(15, 2583523650)],[47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1048850373552,0,7619931912198,[(47, -917030702862),(31, 3100228380)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,279529411524,0,1400747286000,[(21, 4048754260201)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,279012706794,0,1675626354954,[(85, 2583523650),(23, 4819625336419)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,278496002064,0,1949988719178,[(87, 3100228380),(31, 5590496412637)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,277979297334,0,2223834378672,[(95, 3616933110),(63, 5396097533526)],[127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,772421190408,0,4830476135749,[(21, 1111917189336)],[149,151,159,191,213,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,771904485678,0,5598246983587,[(149, 2583523650),(23, 1389896486670)],[151,159,191,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,771387780948,0,6170585542854,[(151, 3100228380),(31, 1667875784004)],[159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,770871076218,0,6166968609744,[(159, 3616933110),(63, 1945855081338)],[191,255]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,1550114190,0,10850799330,[(149, 4819625336419),(85, 1389896486670)],[213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,1033409460,0,7750570950,[(213, 3100228380),(151, 5590496412637),(87, 1667875784004)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,516704730,0,4133637840,[(215, 3616933110),(159, 6361367488855),(95, 1945855081338)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 4133637840),(191, 6166968609744),(127, 2223834378672)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,149,151,159,191,213,215,223]⟩
def initial : Sparse.Cells := [(24, 96, 83993945631536),(23, 40, 75550120326812),(22, 12, 36903550209750),(21, 2, 4726020953934),(20, 28, -163463368171357),(19, 14, -64828643595259),(18, 5, -10388142327005),(17, 1, -2210168970010),(16, 28, -63200635713167),(15, 14, -12869305467701),(14, 5, 6267610142856),(13, 1, 726668100855),(12, 14, -125927332778370),(11, 5, -51903196853290),(10, 9, -69466884466190),(9, 4, -13740142827325),(8, 1, -3322086159346),(7, 5, -51916114471540),(6, 2, -20770579426456),(5, 3, -31155869139684),(4, 1, -10386839827418),(3, 2, -20773679654836),(2, 1, -10387873236878),(1, 1, -10387873236878),(0, 1, -10388389941608)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,35,[]⟩,⟨2,29,[]⟩,⟨3,21,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,16,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07178

namespace NOTTKernel.R07178
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07178
