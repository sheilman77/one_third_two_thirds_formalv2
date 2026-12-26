import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029795062889,[],[[37531495744750000,7,5,6],[31659402966520000,7,6,7],[308091012887400000,6,7],[37243828610000000,1,0],[37243828610000000,1,1],[37243828610000000,1,2],[37243828610000000,1,3],[37243828610000000,1,4],[37243828610000000,1,5],[37243828610000000,1,6],[37243828610000000,1,7]]⟩
def wire : List Int := (([8,7,-26863641197486,21,0,0,0,3110705191759,0,0,1,1,0,3106980808898,0,1,0,3724382861,2,1,0,3106980808898,0,1,0,3724382861,3,2,1,3103256426037,0,2,2,7448765722,1,7448765722,5,2,1,3103256426037,0,1,1,7448765722,7,3,1,5105796472631] ++ [0,2,5,-6007620139782,3,-6007620139782,15,4,1,5102072089770,0,1,7,14897531444,31,5,1,5098347706909,0,1,15,18621914305,63,6,1,408628422838,0,1,31,28138315704426,71,4,1,4902386906861,0,1,7,813638263080,79,5,1,4898662524000,0,2,71,18621914305,15,1017047828850]) ++ ([95,6,1,4894938141139,0,2,79,22346297166,31,1220457394620,127,7,1,205218857068,0,2,95,32828034988497,63,1423866960390,135,4,1,4900577615563,0,1,7,820875428272,143,5,1,4896853232702,0,2,135,18621914305,15,1026094285340,159,6,1,4893128849841,0,2,143,22346297166,31,1231313142408] ++ ([191,7,1,203409565770,0,2,159,32828034988497,63,1436531999476,199,5,1,4697168049793,0,2,135,1017047828850,71,1026094285340,207,6,1,4693443666932,0,3,199,22346297166,143,1220457394620,79,1231313142408,223,7,1,4689719284071,0,3,207,26070680027,159,1423866960390,95,1436531999476,255,8,1,0] ++ [0,3,223,37517754272568,191,1627276526160,127,1641750856544])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255],21,255,-26863641197486,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3110705191759,0,25239196684612,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] [⟨1,3106980808898,0,25235472301751,[(0, 3724382861)],[1,3,5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩]) (HAppend.hAppend [⟨2,3106980808898,0,25235472301751,[(0, 3724382861)],[2,3,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] [⟨3,3103256426037,0,25228023536029,[(2, 7448765722),(1, 7448765722)],[3,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3103256426037,0,25228023536029,[(1, 7448765722)],[5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5105796472631,0,31235643675811,[(5, -6007620139782),(3, -6007620139782)],[7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5102072089770,0,31220746144367,[(7, 14897531444)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5098347706909,0,31202124230062,[(15, 18621914305)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,408628422838,0,3063808525636,[(31, 28138315704426)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,4902386906861,0,34510754056512,[(7, 813638263080)],[71,79,95,127,199,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4898662524000,0,34492132142207,[(71, 18621914305),(15, 1017047828850)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4894938141139,0,34469785845041,[(79, 22346297166),(31, 1220457394620)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,205218857068,0,1641750856544,[(95, 32828034988497),(63, 1423866960390)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4900577615563,0,34496279726128,[(7, 820875428272)],[135,143,159,191,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,4896853232702,0,34477657811823,[(135, 18621914305),(15, 1026094285340)],[143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4893128849841,0,34455311514657,[(143, 22346297166),(31, 1231313142408)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,203409565770,0,1627276526160,[(159, 32828034988497),(63, 1436531999476)],[191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4697168049793,0,37566171249761,[(135, 1017047828850),(71, 1026094285340)],[199,207,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4693443666932,0,37543824952595,[(199, 22346297166),(143, 1220457394620),(79, 1231313142408)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4689719284071,0,37517754272568,[(207, 26070680027),(159, 1423866960390),(95, 1436531999476)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 37517754272568),(191, 1627276526160),(127, 1641750856544)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223]⟩
def initial : Sparse.Cells := [(20, 60, 288220979934960),(19, 36, -1100579891457780),(18, 18, -554369834883420),(17, 6, -186127561715484),(16, 12, -473598893244),(15, 9, -286170750672615),(14, 6, -191519061654027),(13, 3, -96117638281239),(12, 12, -593012118912),(11, 9, -286252168781025),(10, 6, -191567912519073),(9, 3, -96139349776815),(8, 3, -14064759115530),(7, 3, -98479706228808),(6, 3, -98535571971723),(5, 3, -98580264566055),(4, 1, -26852468048903),(3, 2, -53704936097806),(2, 1, -26859916814625),(1, 1, -26859916814625),(0, 1, -26863641197486)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10684

namespace NOTTKernel.R10684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10684
