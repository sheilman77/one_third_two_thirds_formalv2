import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015548265969,[],[[266120501473400000,4,1,2],[36693974926330000,7,4,5],[1008192477900000000000,5,5,7],[133060250736700000000,25,7,20,173],[19435332460000000,1,0],[19435332460000000,1,1],[19435332460000000,1,2],[19435332460000000,1,3],[19435332460000000,1,4],[19435332460000000,1,5],[19435332460000000,1,6],[19435332460000000,1,7]]⟩
def wire : List Int := (([8,4,-20853133821137,21,0,0,0,2870489005772,0,0,1,1,1,3062281197599,0,1,0,-191792191827,2,1,1,13604732720,0,1,0,2856884273052,3,2,1,205396924547,0,2,2,-383584383654,1,5713768546104,5,2,1,7448028178709,0,1,1,-8771493962220,7,3,1,4591143905657] ++ [0,2,5,8570652819156,3,-13157240943330,9,2,1,3060337664353,0,1,1,3887066492,11,3,1,203453391301,0,2,9,8570652819156,3,5830599738,13,3,1,7446084645463,0,2,9,-13157240943330,5,5830599738,15,4,1,4589200372411,0,3,13,11427537092208,11,-17542987924440,7,7774132984,23,4]) ++ ([1,7774132985,0,1,7,18333479090688,31,5,1,5830599739,0,2,23,9717666230,15,22916848863360,37,3,1,9099097182296,0,1,5,-4953207010761,39,4,1,6242212909244,0,2,37,11427537092208,7,-6604276014348,45,4,1,9097153649050,0,2,37,7774132984,13,-6604276014348,47,5,1,6240269375998] ++ ([0,3,45,14284421365260,39,9717666230,15,-8255345017935,55,5,1,1658843136572,0,2,39,22916848863360,23,-8255345017935,63,6,1,1656899603326,0,3,55,11661199476,47,27500218636032,31,-9906414021522,95,6,1,3887066493,0,1,31,11661199476,127,7,1,1654956070080,0,2,95,-11557483025109,63,13604732722] ++ [255,8,1,0,0,1,127,13239648560640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255],21,255,-20853133821137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2870489005772,0,9353082437993,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩] [⟨1,3062281197599,0,12593551094699,[(0, -191792191827)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,13604732720,0,6496198164941,[(0, 2856884273052)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,205396924547,0,6879782548595,[(2, -383584383654),(1, 5713768546104)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7448028178709,0,28607676311081,[(1, -8771493962220)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4591143905657,0,20037023491925,[(5, 8570652819156),(3, -13157240943330)],[7,15,23,31,39,47,55,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3060337664353,0,15638340493083,[(1, 3887066492)],[9,11,13,15,31,45,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,203453391301,0,7067687673927,[(9, 8570652819156),(3, 5830599738)],[11,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7446084645463,0,36038212690575,[(9, -13157240943330),(5, 5830599738)],[13,15,31,45,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4589200372411,0,24610675598367,[(13, 11427537092208),(11, -17542987924440),(7, 7774132984)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,7774132985,0,1703544401237,[(7, 18333479090688)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5830599739,0,1693826735007,[(23, 9717666230),(15, 22916848863360)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,9099097182296,0,47609300448406,[(5, -4953207010761)],[37,39,45,47,55,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6242212909244,0,36181763356198,[(37, 11427537092208),(7, -6604276014348)],[39,47,55,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,9097153649050,0,55037893294654,[(37, 7774132984),(13, -6604276014348)],[45,47,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6240269375998,0,40753471929394,[(45, 14284421365260),(39, 9717666230),(15, -8255345017935)],[47,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1658843136572,0,13264914492838,[(39, 22916848863360),(23, -8255345017935)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1656899603326,0,13253253293362,[(55, 11661199476),(47, 27500218636032),(31, -9906414021522)],[63,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3887066493,0,1682165535531,[(31, 11661199476)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1654956070080,0,13239648560640,[(95, -11557483025109),(63, 13604732722)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 13239648560640)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(20, 44, 66837249214600),(19, 44, -515707287453560),(18, 11, -63978979292343),(17, 33, -325044951064844),(16, 7, -83795601147656),(15, 15, -480756451130679),(14, 3, -111979274146905),(13, 4, -124426158378068),(12, 1, -34769626985945),(11, 11, -64107252486579),(10, 3, -26270803169223),(9, 8, -221200393222926),(8, 2, -64008869265248),(7, 3, -46169716326439),(6, 1, -21041038946472),(5, 3, -81271240441287),(4, 1, -29816419975184),(3, 2, -33710991398599),(2, 1, -17996249548085),(1, 1, -21044926012964),(0, 1, -20853133821137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩]
def batchB001 : List Choice := [⟨2,143,[]⟩]
def batchB002 : List Choice := [⟨3,53,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 14, 48800771676049337070277391719789414942738648072206771254629926835986538234083200062049765956052895933679800802915194229007976056633596507686853754651784975677573294244927099713812822655883154606850525153461784579989917878139003792098003116803726719101957482779027850389219276547776859387194595268313203207959269895710946907395467571966754724051096796773837186786288094696646785080776796831055196794466426774078720386561671436311545068707785223533718808992755669180443878899938836461672050708)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(9007199254740992, 5, 1475514314788897150528548932410077772312322146949688062833762735546023657425589124039889232239926115236172084766838243741134378237717640511297287433933170329882208001421332)] 2 194591),(Sparse.frame 125 [(18014398509481984, 7, 444929388545957653891617447826691886428209134261024496381420613573688778890399247358947474622434885246356222546766573420039338068063356228254795971547971004296712402291224414339331702973505666726496585132349731354852684038018594227936015392428052)] 1 95),(Sparse.frame 126 [(18014398509481984, 13, 337698174703515939284387721540651069391927101766628303894591492190445576029506734233729233738238953434977204996863098111143614793003288610805816568776763424244599768289567286352066118612908521726354216419003589045618622565532062261657976733792395453832581627861048482882176166684901501743538939057899534200245469813419447097615280516838754886396648724862156994919627851505484774077506633852749566143345012213342160758132427391213424660027026742150658236232069140)] 2 194591),(Sparse.frame 127 [(9007199254740992, 14, 48800771676049337070277391719789414942738648072206771254629926835986538234083200062049765956052895933679800802915194229007976056633596507686853754651784975677573294244927099713812822655883154606850525153461784579989917878139003792098003116803726719101957482779027850389219276547776859387194595268313203207959269895710946907395467571966754724051096796773837186786288094696646785080776796831055196794466426774078720386561671436311545068707785223533718808992755669180443878899938836461672050708)] 6 3423281272200386567)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 143 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01005

namespace NOTTKernel.R01005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01005
