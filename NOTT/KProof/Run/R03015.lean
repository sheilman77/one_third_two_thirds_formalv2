import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,9],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011903590937,[],[[740050143152700000,0,2,3],[64511057726800000,0,5,6],[46215445598600000,4,1,2],[5603636581330000,7,2,3],[5620641711240000000,1,6],[3715062189530000,7,5,6],[17005129910000000,1,0],[17005129910000000,1,1],[17005129910000000,1,2],[17005129910000000,1,3],[17005129910000000,1,4],[17005129910000000,1,5]]⟩
def wire : List Int := (([7,2,-6943079849277,24,0,0,0,605912093463,0,0,1,1,0,777134812097,0,1,0,-171222718634,2,1,1,108412280091,0,1,0,497499813372,3,2,1,279634998725,0,2,2,-342445437268,1,994999626744,5,2,1,504301865335,0,1,1,545665893524,7,3,1,6802051963] ++ [0,2,5,1492499440116,3,818498840286,9,2,1,1428135827960,0,1,1,6098499399801,11,3,1,930636014588,0,2,9,1492499440116,3,5447498383938,13,3,1,1155302881198,0,2,9,818498840286,5,-1953003047589,15,4,1,657803067826,0,3,13,1989999253488,11,1091331787048,7,-2604004063452,19,3]) ++ ([1,277934485734,0,1,3,5101538973,23,4,1,5101538972,0,2,19,1091331787048,7,6802051964,27,4,1,928935501597,0,2,19,4796497368075,11,6802051964,31,5,1,656102554835,0,3,27,1364164733810,23,-3255005079315,15,8502564955,47,5,1,192258465162,0,1,15,2327723013320,63,6] ++ ([1,190557952171,0,2,47,10203077946,31,2793267615984,73,3,1,1237577875789,0,1,9,1216784433781,75,4,1,740078062417,0,2,73,1989999253488,11,1407342385952,77,4,1,964744929027,0,2,73,1091331787048,13,1407342385952,79,5,1,467245115655,0,3,77,2487499066860,75,1364164733810,15,1597900338123] ++ [91,5,1,738377549426,0,2,75,8502564955,27,1597900338123,95,6,1,465544602664,0,3,91,1636997680572,79,10203077946,31,1788458290294,111,6,1,1700512991,0,2,79,2793267615984,47,1143347713026,127,7,1,0,0,3,111,11903590937,95,3258812218648,63,1333905665197])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127],24,127,-6943079849277,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,605912093463,0,1852523470220,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩] [⟨1,777134812097,0,2692468720860,[(0, -171222718634)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,108412280091,0,1355023656848,[(0, 497499813372)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,279634998725,0,1697469094116,[(2, -342445437268),(1, 994999626744)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,504301865335,0,2371469693946,[(1, 545665893524)],[5,7,13,15,23,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6802051963,0,878970253830,[(5, 1492499440116),(3, 818498840286)],[7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1428135827960,0,6066805544447,[(1, 6098499399801)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,930636014588,0,4574306104331,[(9, 1492499440116),(3, 5447498383938)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1155302881198,0,5472973570771,[(9, 818498840286),(5, -1953003047589)],[13,15,31,47,63,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,657803067826,0,3482974317283,[(13, 1989999253488),(11, 1091331787048),(7, -2604004063452)],[15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,277934485734,0,1963499988914,[(3, 5101538973)],[19,23,27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,5101538972,0,872168201866,[(19, 1091331787048),(7, 6802051964)],[23,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,928935501597,0,5491338014991,[(19, 4796497368075),(11, 6802051964)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,656102554835,0,4127173281181,[(27, 1364164733810),(23, -3255005079315),(15, 8502564955)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,192258465162,0,1155251303963,[(15, 2327723013320)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,190557952171,0,1333905665197,[(47, 10203077946),(31, 2793267615984)],[63,127]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨16,1237577875789,0,6159335194219,[(9, 1216784433781)],[73,75,77,79,91,95,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,740078062417,0,4169335940731,[(73, 1989999253488),(11, 1407342385952)],[75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,964744929027,0,5292670273781,[(73, 1091331787048),(13, 1407342385952)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,467245115655,0,2805171206921,[(77, 2487499066860),(75, 1364164733810),(15, 1597900338123)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,738377549426,0,4895809899220,[(75, 8502564955),(27, 1597900338123)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,465544602664,0,3258812218648,[(91, 1636997680572),(79, 10203077946),(31, 1788458290294)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,1700512991,0,11903590937,[(79, 2793267615984),(47, 1143347713026)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 11903590937),(95, 3258812218648),(63, 1333905665197)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,73,75,77,79,91,95,111]⟩
def initial : Sparse.Cells := [(23, 91, 172124094238959),(22, 23, 41317233539646),(21, 42, -14436612158210),(20, 9, 8081524434182),(19, 15, -1191280796349),(18, 3, -4611946225177),(17, 4, 4877372302557),(16, 1, 200981265671),(15, 26, -26581970212366),(14, 8, -8537281607973),(13, 18, -68405130315673),(12, 5, -4819359818810),(11, 5, -27040523574445),(10, 2, -12897125336394),(9, 8, -27159065714533),(8, 2, -8718944049800),(7, 3, -1535635374458),(6, 1, -1015803168110),(5, 3, -16346467968039),(4, 1, -6568636674387),(3, 2, -12907328414340),(2, 1, -6445580035905),(1, 1, -7114302567911),(0, 1, -6943079849277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,90,[61,62,63]⟩]
def batchB001 : List Choice := [⟨3,30,[14]⟩]
def hB002P00000_1 : List Nat := [1,2,23,26,28,29,36,39,47,48,51,55,61,64,65,68,70,71,72,83,84,87,95,96]
def hB002P00000_2 : List Nat := [99,102,108,111,112,115,119,120,126,129,132]
def batchB002 : List Choice := [⟨5,134,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,72,[1,2,3,4,13,14,17,22,23,26,29,32,35,36,39,42,48,51,52,55,58,59,65,70]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,5,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩]
def batchB016 : List Choice := [⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB016)))⟩
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 13, 2621785311861186661585426678969133353698757536442756527801336547229484859344411059159703765246582537009322618275540447938154521285913721551128210003032242791869260910318317576537848372239527380387378183684483659128291980374897494864232652897690737232627803747175619437014478370974282583852012717494354237037640302898941790624826320177389732328206083640739230645428217139822430845157917853043368145666814724902495085320151737275252759)] 8 9523759934648518916978693)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(9007199254740992, 4, 14118523697003567641834541483888302643943475196256959934879173941778577701014401850329903305249647001776718504925308056332558459033548775447)] 1 47),(Sparse.frame 124 [(4503599627370496, 4, 126823135155793354242931450817555927625497177729377786582739097253858507548636284536041506686627260830456883351015672304565352556230598679)] 1 63),(Sparse.frame 125 [(4503599627370496, 10, 141558346319434292866540021749288725590981344671433203993278400115217456567823555947340484320479316339828034200058498116786320518715033212785138549463676830217334247633335587665545838042338077574025501877203539918871791386964950936047028547058355640240084384013820637209822983919078542007441638984185778052345495974690196018512818008654275379223)] 1 63),(Sparse.frame 126 [(2251799813685248, 10, 270353566480544091448479557730897715395005580476829329846638845790824648851025614003677081176646394192755435491002939163298427984514479434886393083699826106097200706589858167568712392377194057702733544864304706047953842444190287053336991228431181528064762516321832000927237040084006807146524090735794171230344045500944998302102602007949335)] 5 1108711577794575),(Sparse.frame 127 [(1125899906842624, 13, 2621785311861186661585426678969133353698757536442756527801336547229484859344411059159703765246582537009322618275540447938154521285913721551128210003032242791869260910318317576537848372239527380387378183684483659128291980374897494864232652897690737232627803747175619437014478370974282583852012717494354237037640302898941790624826320177389732328206083640739230645428217139822430845157917853043368145666814724902495085320151737275252759)] 6 2270641311323289613)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 134 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 38 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB016)))
end NOTTKernel.R03015

namespace NOTTKernel.R03015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,9],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03015
