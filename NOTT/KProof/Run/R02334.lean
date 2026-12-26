import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,13,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002334474079,[],[[134897598408300000,0,1,2],[343078311723900000,0,2,3],[235065441771400000,0,3,4],[265554516714200000,0,4,5],[2143331230810000000,1,7],[2918092600000000,1,0],[2918092600000000,1,1],[2918092600000000,1,2],[2918092600000000,1,3],[2918092600000000,1,4],[2918092600000000,1,5],[2918092600000000,1,6]]⟩
def wire : List Int := (([8,2,-5282681139054,27,0,0,0,216375787901,0,0,1,1,0,216083978641,0,1,0,291809260,2,1,1,216083978641,0,1,0,291809260,3,2,1,215792169381,0,2,2,583618520,1,583618520,5,2,1,215792169381,0,1,1,1349559602603,7,3,1,215500360121] ++ ([0,2,5,875427780,3,875427780,9,2,1,215792169381,0,1,1,3431366735759,11,3,1,215500360121,0,2,9,875427780,3,3431658545019,13,3,1,215500360121,0,2,9,1349851411863,5,875427780,15,4,1,215208550861,0,3,13,1167237040,11,1167237040,7,1167237040,19,3] ++ [1,215500360121,0,1,3,2351529845494,23,4,1,215208550861,0,2,19,1167237040,7,2351821654754,27,4,1,215208550861,0,2,19,3431950354279,11,1167237040,31,5,1,214916741601,0,3,27,1459046300,23,1459046300,15,1459046300,37,3,1,215500360121,0,1,5,2656420594922,39,4])) ++ ([1,215208550861,0,2,37,1167237040,7,2656712404182,45,4,1,215208550861,0,2,37,1167237040,13,2656712404182,47,5,1,214916741601,0,3,45,1459046300,39,1459046300,15,2657004213442,55,5,1,214916741601,0,2,39,2352113464014,23,1459046300,63,6,1,214624932341,0,3,55,1750855560] ++ ([47,1750855560,31,1750855560,77,4,1,215208550861,0,1,13,1167237040,79,5,1,214916741601,0,2,77,1459046300,15,1459046300,95,6,1,214624932341,0,2,79,1750855560,31,1750855560,109,5,1,214916741601,0,2,77,2657004213442,45,1459046300,111,6,1,214624932341,0,3] ++ [109,1750855560,79,2657296022702,47,1750855560,127,7,1,214333123081,0,3,111,2042664820,95,2042664820,63,2042664820,255,8,1,0,0,1,127,1714664984648])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,255],27,255,-5282681139054,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,216375787901,0,1722835643928,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩] (HAppend.hAppend [⟨1,216083978641,0,1722543834668,[(0, 291809260)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩] [⟨2,216083978641,0,1722543834668,[(0, 291809260)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,215792169381,0,1721960216148,[(2, 583618520),(1, 583618520)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,215792169381,0,1721960216148,[(1, 1349559602603)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,215500360121,0,1721084788368,[(5, 875427780),(3, 875427780)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,215792169381,0,1721960216148,[(1, 3431366735759)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,215500360121,0,1721084788368,[(9, 875427780),(3, 3431658545019)],[11,15,27,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,215500360121,0,1721084788368,[(9, 1349851411863),(5, 875427780)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,215208550861,0,1719917551328,[(13, 1167237040),(11, 1167237040),(7, 1167237040)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,215500360121,0,1721084788368,[(3, 2351529845494)],[19,23,27,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,215208550861,0,1719917551328,[(19, 1167237040),(7, 2351821654754)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,215208550861,0,1719917551328,[(19, 3431950354279),(11, 1167237040)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,214916741601,0,1718458505028,[(27, 1459046300),(23, 1459046300),(15, 1459046300)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,215500360121,0,1721084788368,[(5, 2656420594922)],[37,39,45,47,55,63,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,215208550861,0,1719917551328,[(37, 1167237040),(7, 2656712404182)],[39,47,55,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,215208550861,0,1719917551328,[(37, 1167237040),(13, 2656712404182)],[45,47,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,214916741601,0,1718458505028,[(45, 1459046300),(39, 1459046300),(15, 2657004213442)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,214916741601,0,1718458505028,[(39, 2352113464014),(23, 1459046300)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,214624932341,0,1716707649468,[(55, 1750855560),(47, 1750855560),(31, 1750855560)],[63,127,255]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,215208550861,0,1719917551328,[(13, 1167237040)],[77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,214916741601,0,1718458505028,[(77, 1459046300),(15, 1459046300)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,214624932341,0,1716707649468,[(79, 1750855560),(31, 1750855560)],[95,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,214916741601,0,1718458505028,[(77, 2657004213442),(45, 1459046300)],[109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,214624932341,0,1716707649468,[(109, 1750855560),(79, 2657296022702),(47, 1750855560)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,214333123081,0,1714664984648,[(111, 2042664820),(95, 2042664820),(63, 2042664820)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 1714664984648)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127]⟩
def initial : Sparse.Cells := [(26, 100, 22090531305826),(25, 100, -149375967158974),(24, 30, -13179274203198),(23, 5, 492651989833),(22, 28, -71117159626541),(21, 10, -28884244494930),(20, 2, -4430791007503),(19, 42, -65283799811235),(18, 9, -11679737621143),(17, 15, -11395659036321),(16, 3, -394942568448),(15, 4, -7798919549082),(14, 1, -1276409132269),(13, 18, -42281939087291),(12, 5, -4543590810647),(11, 5, -13296567159617),(10, 2, -5860551731560),(9, 8, -24468043950427),(8, 2, -4433125481583),(7, 3, -5550441498765),(6, 1, -1851022594035),(5, 3, -14493814866399),(4, 1, -3932829727191),(3, 2, -10563611422548),(2, 1, -5282389329794),(1, 1, -5282389329794),(0, 1, -5282681139054)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,110,[]⟩]
def batchB001 : List Choice := [⟨3,71,[]⟩]
def batchB002 : List Choice := [⟨5,79,[]⟩]
def batchB003 : List Choice := [⟨7,34,[]⟩,⟨9,9,[]⟩,⟨11,16,[]⟩,⟨13,16,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨19,10,[]⟩,⟨23,3,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,0,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 8875702949967034972665536243396880943777000469562494044350609441973859553309360326097935198941818579713271070773234940697614377872904985723917346272354500770495810957117480149573939439391517605795252588691444029869810585108765570253314894191434039514783101419734865051406364584111465594037467242107101792963479680444836867661130685399959581660019387252038201657417216007750958465382334611621531737441137696448702024805826795264467482913910815018883326245542004040350269795424065305065960404735072515075103089409735767468882084382906511514036145756336738022431930952516938581659815292284554209630754883800338458)] 12 252655891790874900274748310347361294338)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 8875702949967034972665536243396880943777000469562494044350609441973859553309360326097935198941818579713271070773234940697614377872904985723917346272354500770495810957117480149573939439391517605795252588691444029869810585108765570253314894191434039514783101419734865051406364584111465594037467242107101792963479680444836867661130685399959581660019387252038201657417216007750958465382334611621531737441137696448702024805826795264467482913910815018883326245542004040350269795424065305065960404735072515075103089409735767468882084382906511514036145756336738022431930952516938581659815292284554209630754883800338458)] 7 7012609709335784765459)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R02334

namespace NOTTKernel.R02334
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,13,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02334
