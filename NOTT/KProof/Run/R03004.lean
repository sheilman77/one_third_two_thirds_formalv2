import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001608113844,[],[[130375028678700000,0,1,2],[610257126029700000,0,2,3],[29210441761300000,0,3,4],[192074032457200000,0,5,6],[925415603620000000,1,5],[2887516114680000000,1,6],[2297305490000000,1,0],[2297305490000000,1,1],[2297305490000000,1,2],[2297305490000000,1,3],[2297305490000000,1,4]]⟩
def wire : List Int := (([7,2,-6309993282836,22,0,0,0,382441824575,0,0,1,1,0,382212094026,0,1,0,229730549,2,1,1,382212094026,0,1,0,229730549,3,2,1,381982363477,0,2,2,459461098,1,459461098,5,2,1,381982363477,0,1,1,1304209747885,7,3,1,381752632928] ++ [0,2,5,689191647,3,689191647,9,2,1,381982363477,0,1,1,6103030721395,11,3,1,381752632928,0,2,9,689191647,3,6103260451944,13,3,1,381752632928,0,2,9,1304439478434,5,689191647,15,4,1,381522902379,0,3,13,918922196,11,918922196,7,918922196,19,3]) ++ ([1,381752632928,0,1,3,292793609260,23,4,1,381522902379,0,2,19,918922196,7,293023339809,27,4,1,381522902379,0,2,19,6103490182493,11,918922196,31,5,1,381293171830,0,3,27,1148652745,23,1148652745,15,1148652745,45,4,1,289211072566,0,1,13,370166241448,47,5] ++ ([1,288981342017,0,2,45,1148652745,15,462707801810,63,6,1,288751611468,0,2,47,1378383294,31,555249362172,83,4,1,93001021460,0,1,19,3075746770444,87,5,1,92771290911,0,2,83,1148652745,23,3364498381912,91,5,1,92771290911,0,2,83,6103719913042,27,3364498381912,95,6] ++ [1,92541560362,0,3,91,1378383294,87,1378383294,31,3653249993380,127,7,1,0,0,2,95,647790922534,63,2021261280276])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127],22,127,-6309993282836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,382441824575,0,2487644770870,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127]⟩] [⟨1,382212094026,0,2487415040321,[(0, 229730549)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,382212094026,0,2487415040321,[(0, 229730549)],[2,3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (HAppend.hAppend [⟨3,381982363477,0,2486955579223,[(2, 459461098),(1, 459461098)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,381982363477,0,2394643749410,[(1, 1304209747885)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,381752632928,0,2486266387576,[(5, 689191647),(3, 689191647)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,381982363477,0,2486955579223,[(1, 6103030721395)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,381752632928,0,2486266387576,[(9, 689191647),(3, 6103260451944)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,381752632928,0,2393954557763,[(9, 1304439478434),(5, 689191647)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,381522902379,0,2485347465380,[(13, 918922196),(11, 918922196),(7, 918922196)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,381752632928,0,2578578217389,[(3, 292793609260)],[19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,381522902379,0,2577659295193,[(19, 918922196),(7, 293023339809)],[23,31,63,87,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,381522902379,0,2577659295193,[(19, 6103490182493),(11, 918922196)],[27,31,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,381293171830,0,2576510642448,[(27, 1148652745),(23, 1148652745),(15, 1148652745)],[31,63,95,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,289211072566,0,2023788316315,[(13, 370166241448)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,288981342017,0,2022639663570,[(45, 1148652745),(15, 462707801810)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,288751611468,0,2021261280276,[(47, 1378383294),(31, 555249362172)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨17,93001021460,0,650317958573,[(19, 3075746770444)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,92771290911,0,649169305828,[(83, 1148652745),(23, 3364498381912)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,92771290911,0,649169305828,[(83, 6103719913042),(27, 3364498381912)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,92541560362,0,647790922534,[(91, 1378383294),(87, 1378383294),(31, 3653249993380)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(95, 647790922534),(63, 2021261280276)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(21, 60, 33713884271687),(20, 32, 19318862660107),(19, 7, 22706989562655),(18, 7, -17830945719798),(17, 2, -5881527422970),(16, 28, -62929603757236),(15, 10, -21602897679566),(14, 2, -3166825482317),(13, 18, -51334978429706),(12, 5, -441414750019),(11, 5, -28774207511878),(10, 2, -12033020963858),(9, 8, -22140031917219),(8, 2, -3907157965213),(7, 3, -618130917735),(6, 1, -206732830892),(5, 3, -17622094411839),(4, 1, -5005553804402),(3, 2, -12618608182378),(2, 1, -6309763552287),(1, 1, -6309763552287),(0, 1, -6309993282836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,60,61,62,63,65]
def hB000P00000_2 : List Nat := [99,100,101,102,104,120,121,122,123,127,144,145,146,147,158,164,165,166,167,168,172,173,174,175,176,177]
def batchB000 : List Choice := [⟨2,178,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,92,[1,31,32,33,34,47,60,61,62,63,72,78,79,80,81,82,86,87,88,89,90,91]⟩]
def batchB002 : List Choice := [⟨5,85,[1,27,31,34,36,37,39,53,56,58,59,71,75,78,80,81,82,83,84]⟩]
def batchB003 : List Choice := [⟨7,41,[1,15,18,20,21,22,31,34,36,37,38,39,40]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,45,[1,14,15,16,17,25,31,32,33,34,35,39,40,41,42,43,44]⟩]
def batchB009 : List Choice := [⟨23,15,[8,9,10,11,12]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨83,30,[1,2,6,7,8,9,10,14,15,16,17,18,19,23,24,25,26,27,28,29]⟩,⟨87,12,[1,2,3,4,5,6,7,8]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 16, 20880840643315462776140547722774178622843218015613349077043920062216420754625147919284952108188020249360985440897286504942471030092085243416749684934522525992470781736864778157155359064606242983447085254606252733926273922037352833041225803488424592627922130958782542656766337675408599686259074853406564663492544528125921095446645232687422250531550700711756573920162979256350567823383524231600426083805599956414640155866993182350031961187134970023987298278968982568919289537216132169142484863907739385330830997466360392835093)] 10 55168495469880126107659096037378)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 5, 76611983341003754460709948767285822276198743006748429857959533273345075839192017117282390032818841674625694005121120324977296608058905804987804079998539174034697412567061)] 2 178259),(Sparse.frame 126 [(4503599627370496, 15, 13971921219463696424262529696380358609714804297556939813158574011204537338674687244405293370413582748973269192792232522125594811829478287483779625915642407270516896254275212144147782088886392024248884200550011965440090942624722086456127075333622260599355173213486631539899126537022369282867001315978059158852354992268048732807593105352264384227965815729825197117004620523834991481064499774389783503829177512330589337582281845024955319413021694052933005709274734964843776002615873706209087056706360545045223158355574805)] 1 87),(Sparse.frame 127 [(562949953421312, 16, 20880840643315462776140547722774178622843218015613349077043920062216420754625147919284952108188020249360985440897286504942471030092085243416749684934522525992470781736864778157155359064606242983447085254606252733926273922037352833041225803488424592627922130958782542656766337675408599686259074853406564663492544528125921095446645232687422250531550700711756573920162979256350567823383524231600426083805599956414640155866993182350031961187134970023987298278968982568919289537216132169142484863907739385330830997466360392835093)] 8 13153194301099807288088583)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 178 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 82 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R03004

namespace NOTTKernel.R03004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03004
