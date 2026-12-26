import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨420000000000,4200206090559360,[1,1,1,2,1,3,3,1,4,7,3,6,7,20],[[70129228451856000000,0,0,1],[133137895582608000000,0,1,2],[59718402410772000000,0,3,4],[86432653411776000000,0,4,5],[848192204076000000000,1,5],[15525833236221000000000,11,1],[343484265600000000,1,0],[343484265600000000,1,1],[343484265600000000,1,2],[343484265600000000,1,3],[343484265600000000,1,4],[1,33,1,1,15525833236221000000000],[1,34,1,1,605507496212619000000000],[1,33,3,1,15525833236221000000000],[1,34,3,0,7762916618110500000000],[1,33,5,1,15525833236221000000000],[1,34,5,0,15525833236221000000000],[1,33,7,1,31051666472442000000000],[1,34,7,0,10350555490814000000000],[1,33,15,1,31051666472442000000000],[1,34,15,0,10350555490814000000000],[1,33,21,1,15525833236221000000000],[1,34,21,0,15525833236221000000000],[1,33,23,1,46577499708663000000000],[1,34,23,0,11644374927165750000000],[1,33,31,1,77629166181105000000000],[1,34,31,0,11089880883015000000000],[1,33,39,1,31051666472442000000000],[1,34,39,0,10350555490814000000000],[1,33,47,1,62103332944884000000000],[1,34,47,0,10350555490814000000000],[1,33,55,1,77629166181105000000000],[1,34,55,0,11089880883015000000000],[1,33,63,1,217361665307094000000000],[1,34,63,0,10868083265354700000000]]⟩
def wire : List Int := ([6,1,-4264349353053,14,0,0,0,202359434620,0,0,1,1,1,202277652652,-1441684514792,1,0,81781968,2,1,1,202277652652,0,1,0,1669825316536,3,2,1,202195870684,18483134805,2,2,163563936,1,163563936,5,2,1,202195870684,36966269610,1,1,3170113458760,7,3,1,202114088716] ++ ([24644179740,2,5,245345904,3,245345904,15,4,1,202032306748,24644179740,1,7,327127872,21,3,1,202114088716,36966269610,1,5,1422112069970,23,4,1,202032306748,27724702207,2,21,327127872,7,1422193851938,31,5,1,201950524780,26404478292,2,23,408909840,15,408909840,39,4,1,163563936,24644179740,1] ++ [7,2865722418448,47,5,1,81781968,24644179740,2,39,408909840,15,3067672943228,55,5,1,81781968,26404478292,2,39,1422275633906,23,1009752623900,63,6,1,0,25876388727,3,55,490691808,47,490691808,31,1211703148680]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,39,47,55,63],14,63,-4264349353053,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,202359434620,0,1212929878200,[],[0,1,2,3,5,7,15,21,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,202277652652,-1441684514792,1212848096232,[(0, 81781968)],[1,3,5,7,15,21,23,31,39,47,55,63]⟩] [⟨2,202277652652,0,1212848096232,[(0, 1669825316536)],[2,3,7,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,202195870684,18483134805,1212684532296,[(2, 163563936),(1, 163563936)],[3,7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,202195870684,36966269610,1212684532296,[(1, 3170113458760)],[5,7,15,21,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,202114088716,24644179740,1212439186392,[(5, 245345904),(3, 245345904)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,202032306748,24644179740,1212112058520,[(7, 327127872)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,202114088716,36966269610,1010570443580,[(5, 1422112069970)],[21,23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,202032306748,27724702207,1010243315708,[(21, 327127872),(7, 1422193851938)],[23,31,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,201950524780,26404478292,1211703148680,[(23, 408909840),(15, 408909840)],[31,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,163563936,24644179740,899601648,[(7, 2865722418448)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,81781968,24644179740,490691808,[(39, 408909840),(15, 3067672943228)],[47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,81781968,26404478292,490691808,[(39, 1422275633906),(23, 1009752623900)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,0,25876388727,0,[(55, 490691808),(47, 490691808),(31, 1211703148680)],[63]⟩])))))).toArray,[1,2,3,5,7,15,21,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(13, 20, 5193509368730),(12, 7, 5778937533351),(11, 6, 2046494167918),(10, 3, 719217240221),(9, 7, -11120223366815),(8, 4, -3246117104184),(7, 1, 364924227255),(6, 3, -7876968631507),(5, 3, -7877950015123),(4, 1, -1057187842715),(3, 2, -6821498210120),(2, 1, -2594524036517),(1, 1, -5705952085877),(0, 1, -4264349353053)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,26,27,43,50,52,55,66,70,74,76,77,78,90,92,95]
def hB000P00000_2 : List Nat := [102,104,107,109,115,117,120,122,123,125,127,128,131,132,141,147,149,152,154,155,157,158,160,161,165]
def batchB000 : List Choice := [⟨1,166,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,67,[1,20,22,25,27,39,41,44,46,50,52,55,57,61,62,65,66]⟩]
def batchB002 : List Choice := [⟨3,53,[1,2,16,23,25,28,30,36,38,41,43,47,48,51,52]⟩,⟨5,10,[]⟩,⟨7,10,[4,6,9]⟩,⟨15,8,[1,3,4,6,7]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 12, 1552628206192419518875729520775250664428341281498381943702928801436499934540852429648726278388193366401608188293350019706535213971383959745426146832856197399240570562249534903899092173693209250495165253627106925846828089378342959824965849325408553194092898679218070668817222081675860342370419866324825255503485242270260381079272383493540758817771838397145445775964921666958991373)] 8 4686285408330149670164481)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 9, 777448606932161739564040129576809616177833672995047202156573546411166926225811606576342536247180941403748083591773082038202493225010453942819265150265031371477935477725926679682570561040172840903368028385601615191014389453364039099701759077821429296914702273624512586248755230131926521902948365)] 4 266384472071),(Sparse.frame 126 [(281474976710656, 9, 6267485583411588627334352340513697437783518238163398270377908870668387962010002707732171083564473398744053629680636346167849851426712156889801596745174085596975634428361535511781394410982489550343331442070892018571046786069397406850078162387700302170313394412439462491812565501274255376397)] 4 266384472071),(Sparse.frame 127 [(140737488355328, 12, 1552628206192419518875729520775250664428341281498381943702928801436499934540852429648726278388193366401608188293350019706535213971383959745426146832856197399240570562249534903899092173693209250495165253627106925846828089378342959824965849325408553194092898679218070668817222081675860342370419866324825255503485242270260381079272383493540758817771838397145445775964921666958991373)] 6 1117297508318459909)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 166 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 70 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R07594

namespace NOTTKernel.R07594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07594
