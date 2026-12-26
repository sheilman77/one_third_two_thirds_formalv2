import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,11,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000718554661,[],[[821575052664600000,0,0,1],[146578588103200000,0,5,6],[261477877200000,4,5,6],[15792440677450000000,25,6,20,157],[1026506660000000,1,0],[1026506660000000,1,1],[1026506660000000,1,2],[1026506660000000,1,3],[1026506660000000,1,4],[1026506660000000,1,5],[1026506660000000,1,6]]⟩
def wire : List Int := (([7,1,-5712976461127,16,0,0,0,316567368209,0,0,1,1,1,316464717543,0,1,0,102650666,2,1,1,316464717543,0,1,0,8215853177312,3,2,1,316362066877,0,2,2,205301332,1,205301332,5,2,1,316362066877,0,1,1,205301332,7,3,1,316259416211] ++ [0,2,5,307951998,3,307951998,11,3,1,316449772106,0,1,3,-263115687,15,4,1,316347121440,0,2,11,410602664,7,-350820916,23,4,1,316347121440,0,1,7,-350820916,31,5,1,316434826669,0,2,23,-438526145,15,-438526145,43,4,1,313541986774,0,1]) ++ ([11,11631141328,47,5,1,313439336108,0,2,43,513253330,15,14538926660,63,6,1,313527041337,0,2,47,-526231374,31,17446711992,87,5,1,2820080103,0,1,23,3033421087717,95,6,1,2907785332,0,2,87,-526231374,31,3346948129054,127,7,1,0,0,2,95,20354497324] ++ [63,2194689289359]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,43,47,63,87,95,127],16,127,-5712976461127,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,316567368209,0,2206352288954,[],[0,1,2,3,5,7,11,15,23,31,43,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,316464717543,0,2206249638288,[(0, 102650666)],[1,3,5,7,11,15,23,31,43,47,63,87,95,127]⟩] [⟨2,316464717543,0,2206249638288,[(0, 8215853177312)],[2,3,7,11,15,23,31,43,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,316362066877,0,2206044336956,[(2, 205301332),(1, 205301332)],[3,7,11,15,23,31,43,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,316362066877,0,2208659115727,[(1, 205301332)],[5,7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,316259416211,0,2208351163729,[(5, 307951998),(3, 307951998)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,316449772106,0,2206307452643,[(3, -263115687)],[11,15,31,43,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,316347121440,0,2208701984645,[(11, 410602664),(7, -350820916)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,316347121440,0,2211697475206,[(7, -350820916)],[23,31,63,87,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,316434826669,0,2212136001351,[(23, -438526145),(15, -438526145)],[31,63,95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,313541986774,0,2194676311315,[(11, 11631141328)],[43,47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,313439336108,0,2194163057985,[(43, 513253330),(15, 14538926660)],[47,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,313527041337,0,2194689289359,[(47, -526231374),(31, 17446711992)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2820080103,0,19828265950,[(23, 3033421087717)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2907785332,0,20354497324,[(87, -526231374),(31, 3346948129054)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(95, 20354497324),(63, 2194689289359)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,43,47,63,87,95]⟩
def initial : Sparse.Cells := [(15, 26, 2872076572094),(14, 11, 5894319052158),(13, 3, 177879655656),(12, 15, -36166481291013),(11, 7, -15244804425523),(10, 2, -3186850440330),(9, 8, -21057566941808),(8, 3, -8922383607495),(7, 5, -12131675125153),(6, 2, -3210112722986),(5, 3, -8921331144747),(4, 1, -5712668509129),(3, 2, -3209586491612),(2, 1, 2502876716185),(1, 1, -5712873810461),(0, 1, -5712976461127)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,37,38,39,40,41,42,43,44,45,46,47,58,75,76,77,78,79,80,81,82,96]
def hB000P00000_2 : List Nat := [97,98,99,100,101,102,103,104,105,106,107,108,109,110,121,139,140,141,142,143,144,145,146,164,165,166,167,168,169,170,171]
def batchB000 : List Choice := [⟨1,174,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,3,[]⟩,⟨5,18,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 45127207170428075134825954368629080513928538982986601383673505926707977339938548638133557161935729701066155100366129678439362853346802642988779675717678764284434564787959687069972367635850711429239096440758064052214214748791035760545474712409827212735253827341651583297598216477876267867212435099758729086640869610557671709137825911916490811795627583922823142335749370828532369017111412218685875722851557094416927767006949980165037466642577550800262162726927)] 12 231367479745198932491312643932468287489)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(281474976710656, 3, 149443413447964493648126733727374425934836838077152245257243634112062849729857972009349777231887)] 1 87),(Sparse.frame 127 [(562949953421312, 14, 45127207170428075134825954368629080513928538982986601383673505926707977339938548638133557161935729701066155100366129678439362853346802642988779675717678764284434564787959687069972367635850711429239096440758064052214214748791035760545474712409827212735253827341651583297598216477876267867212435099758729086640869610557671709137825911916490811795627583922823142335749370828532369017111412218685875722851557094416927767006949980165037466642577550800262162726927)] 11 112972402219335416255523751920150531)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 174 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 78 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07359

namespace NOTTKernel.R07359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,11,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07359
