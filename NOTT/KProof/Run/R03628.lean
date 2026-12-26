import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008969039366,[],[[379347915887700000,0,1,2],[76601058938500000,0,5,6],[140449212749800000,4,1,2],[14044921274980000,7,2,3],[12270338692440000,7,5,6],[1404492127498000000,27,7958],[12812913380000000,1,0],[12812913380000000,1,1],[12812913380000000,1,2],[12812913380000000,1,3],[12812913380000000,1,4],[12812913380000000,1,5],[12812913380000000,1,6]]⟩
def wire : List Int := (([7,6,-11323624266437,19,0,0,0,1515708193743,-8426952764988,0,1,1,0,1965760447577,-8426952764988,1,0,-450052253834,2,1,1,7687748026,0,1,0,1508020445717,3,2,1,457740001860,0,2,2,-900104507668,1,3016040891434,5,2,1,1513145611068,-8426952764988,1,1,4698708831895,7,3,1,5125165351] ++ [0,2,5,4524061337151,3,1357844509527,9,2,1,3368971283737,-8426952764988,1,1,-2806421672320,11,3,1,2165930106221,0,2,9,3609123532548,3,-5124570313083,13,3,1,2916356447228,-8426952764988,2,9,5151323668404,5,-4209632508480,15,4,1,1713315269712,0,3,13,4812164710064,11,1810459346036,7,-6832760417444,21,3]) ++ ([1,1511864319730,-8426952764988,1,5,3843874014,23,4,1,3843874013,0,2,21,6032081782868,7,5125165352,29,4,1,2915075155890,-8426952764988,2,21,-5612843344640,13,5125165352,31,5,1,1712033978374,0,3,29,6015205887580,23,-8540950521805,15,6406456690,63,6,1,178739549592,0,1,31,9199766572692,75,4] ++ [1,1987190556629,0,1,11,1480968787753,79,5,1,1534575720120,0,2,75,2263074182545,15,1659708337345,95,6,1,1533294428782,0,2,79,7687748028,31,1838447886937,127,7,1,0,0,2,95,10733061001474,63,1251176847144]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127],19,127,-11323624266437,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1515708193743,-8426952764988,3880878510959,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127]⟩] [⟨1,1965760447577,-8426952764988,6289003464344,[(0, -450052253834)],[1,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95,127]⟩]) (HAppend.hAppend [⟨2,7687748026,0,2372858065242,[(0, 1508020445717)],[2,3,7,11,15,23,31,63,75,79,95,127]⟩] [⟨3,457740001860,0,3272962572910,[(2, -900104507668),(1, 3016040891434)],[3,7,11,15,23,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1513145611068,-8426952764988,6439179400534,[(1, 4698708831895)],[5,7,13,15,21,23,29,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5125165351,0,1915118063383,[(5, 4524061337151),(3, 1357844509527)],[7,15,23,31,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3368971283737,-8426952764988,15876932755110,[(1, -2806421672320)],[9,11,13,15,29,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2165930106221,0,12267809222562,[(9, 3609123532548),(3, -5124570313083)],[11,15,31,63,75,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2916356447228,-8426952764988,15269514586590,[(9, 5151323668404),(5, -4209632508480)],[13,15,29,31,63,79,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1713315269712,0,10457349876526,[(13, 4812164710064),(11, 1810459346036),(7, -6832760417444)],[15,31,63,79,95,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1511864319730,-8426952764988,7942074680899,[(5, 3843874014)],[21,23,29,31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,3843874013,0,1909992898031,[(21, 6032081782868),(7, 5125165352)],[23,31,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2915075155890,-8426952764988,16466149307416,[(21, -5612843344640),(13, 5125165352)],[29,31,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1712033978374,0,10450943419836,[(29, 6015205887580),(23, -8540950521805),(15, 6406456690)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,178739549592,0,1251176847144,[(31, 9199766572692)],[63,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨15,1987190556629,0,13003822932047,[(11, 1480968787753)],[75,79,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1534575720120,0,10740748749502,[(75, 2263074182545),(15, 1659708337345)],[79,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,1533294428782,0,10733061001474,[(79, 7687748028),(31, 1838447886937)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 10733061001474),(63, 1251176847144)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,63,75,79,95]⟩
def initial : Sparse.Cells := [(18, 41, 49254945800270),(17, 26, -230624570342490),(16, 11, -102341632681749),(15, 3, -36250552880175),(14, 15, -17947722602724),(13, 15, -155944221193104),(12, 3, -58667949844305),(11, 4, -20332227824834),(10, 1, -15498076579350),(9, 8, -86157969047969),(8, 2, -37567280251019),(7, 3, -40693459243434),(6, 1, -23007050957579),(5, 3, -19308561289396),(4, 1, -15501920453364),(3, 2, -19473343957225),(2, 1, -9815603820720),(1, 1, -20200629285259),(0, 1, -19750577031425)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,47,48,50,67,68,70,77,78,84,85,86,88]
def hB000P00000_2 : List Nat := [112,113,114,116,123,124,130,131,132]
def batchB000 : List Choice := [⟨2,133,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,22,[21]⟩,⟨5,33,[31,32]⟩,⟨7,4,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨21,5,[]⟩,⟨23,1,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 12, 13700962512599301176679260875523096132208053058870006729722922572838930821371800709941281655386800705821077771322612578424579740320406526393273387974879487105488182351806362494564946248982066276336493793839374730129786117417087870507058601650462535682003773131868941474363678744940879818818983196592662664839637831989033377523767428449187766792451425676043927130361389082003245238306546443893718790062293010)] 8 9522579054656653480695810)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 11, 812427783013919665422049854412682537705675739226756532341966674367656888760246342345359348020468953319426580230237891882564874018852095157741949467233615635274409204838565439151949832849548881462586149770194336605056184475916409234713248175404649767122282414816974140065451672293981836976341974149925884123155362330583170410405325578807035040925240979770721703088003719527519469277202)] 5 1108574105270283),(Sparse.frame 126 [(9007199254740992, 11, 16501926503390606496317517847238736191324601904650763627726064222855589941888523125050441534475535119469232949510366139222385555380179696770500111211909461311391298933706766024825140153792807084467440787074960068869489843751184646638440503962595417532661626429191145002661331308530430110114273013270147646341395234822315671481908061131492238293515886336450212712582695593590387683012626)] 6 2270359767593539591),(Sparse.frame 127 [(2251799813685248, 12, 13700962512599301176679260875523096132208053058870006729722922572838930821371800709941281655386800705821077771322612578424579740320406526393273387974879487105488182351806362494564946248982066276336493793839374730129786117417087870507058601650462535682003773131868941474363678744940879818818983196592662664839637831989033377523767428449187766792451425676043927130361389082003245238306546443893718790062293010)] 6 2270359767593539591)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 133 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R03628

namespace NOTTKernel.R03628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03628
