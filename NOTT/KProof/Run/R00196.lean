import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1215574588637171388991778,[],[[2272599652396721042800630000,7,2,3],[29916627881822693868899700000,4,3,4],[3269423085696779976244260000,7,4,5],[297472392804200000,24,5,1214711769170000,7714446721778647],[1438032445285648319630000000,1,0],[1438032445285648319630000000,1,1],[1438032445285648319630000000,1,2],[1438032445285648319630000000,1,3],[1438032445285648319630000000,1,4],[1438032445285648319630000000,1,5]]⟩
def wire : List Int := (([6,0,-16448757859055,26,0,0,1,2981827007874,0,0,1,1,1,4293928207961,0,1,0,-1312101200087,2,1,1,2980643161235,0,1,0,1183846639,3,2,1,4472040435097,0,2,2,-2982794547724,1,-356224454272,5,2,1,1956836890912,0,1,1,4674182634098,7,3,1,2134949118048] ++ ([0,2,5,-534336681408,3,7011273951147,9,2,1,3521486347246,0,1,1,1544883721430,11,3,1,3699598574382,0,2,9,-534336681408,3,2317325582145,13,3,1,1184395030197,0,2,9,7011273951147,5,2317325582145,15,4,1,1362507257333,0,3,13,-712448908544,11,9348365268196,7,3089767442860,19,3] ++ [1,3393919252667,0,1,3,3234363547290,23,4,1,1056827935618,0,2,19,9348365268196,7,4312484729720,27,4,1,2621477391952,0,2,19,3089767442860,11,4312484729720,31,5,1,284386074903,0,3,27,11685456585245,23,3862209303575,15,5390605912150,33,2,1,4009542133058,0,1,1,568772149806,35,3])) ++ ([1,4187654360194,0,2,33,-534336681408,3,853158224709,37,3,1,1672450816009,0,2,33,7011273951147,5,853158224709,39,4,1,1850563043145,0,3,37,-712448908544,35,9348365268196,7,1137544299612,41,3,1,3237100272343,0,2,33,2317325582145,9,853158224709,43,4,1,3415212499479,0,3,41,-712448908544] ++ ([35,3089767442860,11,1137544299612,45,4,1,900008955294,0,3,41,9348365268196,37,3089767442860,13,1137544299612,47,5,1,1078121182430,0,4,45,-890561135680,43,11685456585245,39,3862209303575,15,1421930374515,51,4,1,3109533177764,0,2,35,4312484729720,19,1137544299612,55,5,1,772441860715,0,3,51,11685456585245] ++ [39,5390605912150,23,1421930374515,59,5,1,2337091317049,0,3,51,3862209303575,43,5390605912150,27,1421930374515,63,6,1,0,0,4,59,14022547902294,55,4634651164290,47,6468727094580,31,1706316449418])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63],26,63,-16448757859055,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2981827007874,0,12063880469180,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] (HAppend.hAppend [⟨1,4293928207961,0,13375981669267,[(0, -1312101200087)],[1,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59,63]⟩] [⟨2,2980643161235,0,13909489886136,[(0, 1183846639)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩])) (HAppend.hAppend [⟨3,4472040435097,0,16892284433860,[(2, -2982794547724),(1, -356224454272)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1956836890912,0,8701799035169,[(1, 4674182634098)],[5,7,13,15,23,31,37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2134949118048,0,9881010482713,[(5, -534336681408),(3, 7011273951147)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3521486347246,0,13395747404171,[(1, 1544883721430)],[9,11,13,15,27,31,41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3699598574382,0,16445287629764,[(9, -534336681408),(3, 2317325582145)],[11,15,27,31,43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1184395030197,0,6384473453024,[(9, 7011273951147),(5, 2317325582145)],[13,15,31,45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1362507257333,0,7096922361568,[(13, -712448908544),(11, 9348365268196),(7, 3089767442860)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3393919252667,0,14916891021189,[(3, 3234363547290)],[19,23,27,31,51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,1056827935618,0,5568525752993,[(19, 9348365268196),(7, 4312484729720)],[23,31,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,2621477391952,0,13391773034663,[(19, 3089767442860),(11, 4312484729720)],[27,31,59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,284386074903,0,1706316449418,[(27, 11685456585245),(23, 3862209303575),(15, 5390605912150)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4009542133058,0,15679207352907,[(1, 568772149806)],[33,35,37,39,41,43,45,47,51,55,59,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,4187654360194,0,19373622344636,[(33, -534336681408),(3, 853158224709)],[35,39,43,47,51,55,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1672450816009,0,8667933401760,[(33, 7011273951147),(5, 853158224709)],[37,39,45,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1850563043145,0,10025257076440,[(37, -712448908544),(35, 9348365268196),(7, 1137544299612)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,3237100272343,0,14926531227096,[(33, 2317325582145),(9, 853158224709)],[41,43,45,47,59,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,3415212499479,0,18154183679825,[(41, -712448908544),(35, 3089767442860),(11, 1137544299612)],[43,47,59,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,900008955294,0,5578165958900,[(41, 9348365268196),(37, 3089767442860),(13, 1137544299612)],[45,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,1078121182430,0,6468727094580,[(45, -890561135680),(43, 11685456585245),(39, 3862209303575),(15, 1421930374515)],[47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,3109533177764,0,16320107749535,[(35, 4312484729720),(19, 1137544299612)],[51,55,59,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,772441860715,0,4634651164290,[(51, 11685456585245),(39, 5390605912150),(23, 1421930374515)],[55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,2337091317049,0,14022547902294,[(51, 3862209303575),(43, 5390605912150),(27, 1421930374515)],[59,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,0,0,0,[(59, 14022547902294),(55, 4634651164290),(47, 6468727094580),(31, 1706316449418)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,19,23,27,31,33,35,37,39,41,43,45,47,51,55,59]⟩
def initial : Sparse.Cells := [(25, 84, 56916752483196),(24, 18, -183724257723428),(23, 18, -80457393605384),(22, 5, -69433741405470),(21, 30, -191260976571636),(20, 6, -45474607806846),(19, 8, -122211213173130),(18, 2, -30237578440194),(17, 8, -83094976764780),(16, 2, -22414331158524),(15, 3, -53567559214880),(14, 1, -17192086909336),(13, 18, -48245711741792),(12, 5, -61624848832478),(11, 5, -36590457531134),(10, 2, -31078724978974),(9, 8, -70893582119480),(8, 2, -19974052229464),(7, 3, -49663112928384),(6, 1, -16215975337712),(5, 3, -37145917277712),(4, 1, -13086676425044),(3, 2, -37547452073554),(2, 1, -16447574012416),(1, 1, -17760859059142),(0, 1, -16448757859055)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,5,[]⟩,⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[6,7]⟩,⟨7,5,[4]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,6,[3,4]⟩,⟨15,4,[2,3]⟩,⟨19,0,[]⟩,⟨23,4,[2,3]⟩,⟨27,0,[]⟩,⟨31,3,[1,2]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨41,2,[]⟩,⟨43,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00196

namespace NOTTKernel.R00196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00196
