import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000634636808,[],[[144701225576900000,0,3,4],[508048760239300000,0,4,5],[330437750513900000,0,5,6],[1682019663000000000,1,7],[793296010000000,1,0],[793296010000000,1,1],[793296010000000,1,2],[793296010000000,1,3],[793296010000000,1,4],[793296010000000,1,5],[793296010000000,1,6]]⟩
def wire : List Int := (([8,2,-4858244337332,22,0,0,0,168757273507,0,0,1,1,0,168677943906,0,1,0,79329601,2,1,1,168677943906,0,1,0,79329601,3,2,1,168598614305,0,2,2,158659202,1,158659202,5,2,1,168598614305,0,1,1,158659202,7,3,1,168519284704] ++ [0,2,5,237988803,3,237988803,9,2,1,168598614305,0,1,1,158659202,11,3,1,168519284704,0,2,9,237988803,3,237988803,13,3,1,168519284704,0,2,9,237988803,5,237988803,15,4,1,168439955103,0,3,13,317318404,11,317318404,7,317318404,23,4]) ++ ([1,168439955103,0,1,7,1447329574173,31,5,1,168360625502,0,2,23,396648005,15,396648005,35,3,1,168519284704,0,1,3,5080725591196,39,4,1,168439955103,0,2,35,317318404,7,5080804920797,43,4,1,168439955103,0,2,35,317318404,11,5080804920797,47,5,1,168360625502] ++ ([0,3,43,396648005,39,396648005,15,5080884250398,55,5,1,168360625502,0,2,39,1447408903774,23,396648005,63,6,1,168281295901,0,3,55,475977606,47,475977606,31,475977606,95,6,1,168281295901,0,1,31,3304853482745,127,7,1,168201966300,0,2,95,555307207,63,555307207] ++ [223,7,1,79329601,0,1,95,1177413764100,255,8,1,0,0,2,223,634636808,127,1345615730400])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,223,255],22,255,-4858244337332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,168757273507,0,1347836959228,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩] [⟨1,168677943906,0,1347757629627,[(0, 79329601)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,168677943906,0,1347757629627,[(0, 79329601)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,168598614305,0,1347598970425,[(2, 158659202),(1, 158659202)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,168598614305,0,1347598970425,[(1, 158659202)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,168519284704,0,1347360981622,[(5, 237988803),(3, 237988803)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,168598614305,0,1347598970425,[(1, 158659202)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,168519284704,0,1347360981622,[(9, 237988803),(3, 237988803)],[11,15,31,43,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,168519284704,0,1347360981622,[(9, 237988803),(5, 237988803)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,168439955103,0,1347043663218,[(13, 317318404),(11, 317318404),(7, 317318404)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,168439955103,0,1347043663218,[(7, 1447329574173)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,168360625502,0,1346647015213,[(23, 396648005),(15, 396648005)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,168519284704,0,1347360981622,[(3, 5080725591196)],[35,39,43,47,55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,168439955103,0,1347043663218,[(35, 317318404),(7, 5080804920797)],[39,47,55,63,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,168439955103,0,1347043663218,[(35, 317318404),(11, 5080804920797)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,168360625502,0,1346647015213,[(43, 396648005),(39, 396648005),(15, 5080884250398)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,168360625502,0,1346647015213,[(39, 1447408903774),(23, 396648005)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,168281295901,0,1346171037607,[(55, 475977606),(47, 475977606),(31, 475977606)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,168281295901,0,1178048400908,[(31, 3304853482745)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,168201966300,0,1345615730400,[(95, 555307207),(63, 555307207)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,79329601,0,634636808,[(95, 1177413764100)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 634636808),(127, 1345615730400)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(21, 59, 5183344004345),(20, 11, 218378156115),(19, 48, -59631570215858),(18, 11, -12733173248985),(17, 37, -46925051712809),(16, 8, -1877899088419),(15, 18, 4021797763368),(14, 5, 1115182805355),(13, 5, 1115182805355),(12, 2, 445438485334),(11, 11, -49086561559180),(10, 3, -10231316356659),(9, 8, -38859608330576),(8, 2, -9715536719452),(7, 3, -14573305079178),(6, 1, -4858006348529),(5, 3, -14573305079178),(4, 1, -4858006348529),(3, 2, -9716012697058),(2, 1, -4858165007731),(1, 1, -4858165007731),(0, 1, -4858244337332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [189]
def batchB000 : List Choice := [⟨2,193,(HAppend.hAppend [] (HAppend.hAppend hB000P00000_2 []))⟩]
def batchB001 : List Choice := [⟨3,94,[90]⟩]
def batchB002 : List Choice := [⟨5,88,[84]⟩]
def batchB003 : List Choice := [⟨7,32,[28]⟩]
def batchB004 : List Choice := [⟨9,83,[74,75]⟩]
def batchB005 : List Choice := [⟨11,23,[17]⟩,⟨13,29,[21,22]⟩,⟨15,16,[8]⟩,⟨23,18,[1,12]⟩]
def batchB009 : List Choice := [⟨31,12,[1,5]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB009)))⟩
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 17, 92099521231145319151476010054421591400632029235145096643355355516927400602823476212218431324046107520912985942087123656418611332111868287292705782216061131668047316056207918418466201225050905963590103208870116649279394821588994480305645049639645241822687028773307011553032049701500724825468740926432089207066918508034059966415685945807950187688211359387208119940316650081468081496040087218118267110336317627117320469324519498532833999913248085840940685653822209249492000166494420519663985538303514010900615532753938915797769341017544097168303608568625664618382557205)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 16, 5674515526139357564159951847213247295796718356207222100781484270287035276032449028823962951595118672338986815228922380910915935613575797892523703897276420805046563725305864662330820946935748030438394528446498877965746543720379121790611204934253049069177100899010025076118965692798825325729523530176882082833909460955885796848288449932352634972098433099434186696328481803236422984292389809692477718766183710348555771830576715226023434279713413690287386150009560396624487408626555879375394340503058624813046488672054501397)] 6 1117297456762075139),(Sparse.frame 126 [(2251799813685248, 16, 8216893023302872346037796765701381091517831147797921949926864584533924073797821394180481687938865668899459035465910764634902291859820438928285264925723781521468720020463521787298161137853809851995930072984578884957173095989105385175339636011902095078042745307800775414451262311647748545566958566821526843352369384953807124072225871030467386889813272282376865679713245239640073959532039276338725953974004735463246156680255250433933790539403567186558703007518638041757837419033497714158909619571556042131096310057272872788045664468356592898069)] 5 545555398809607),(Sparse.frame 127 [(1125899906842624, 17, 92099521231145319151476010054421591400632029235145096643355355516927400602823476212218431324046107520912985942087123656418611332111868287292705782216061131668047316056207918418466201225050905963590103208870116649279394821588994480305645049639645241822687028773307011553032049701500724825468740926432089207066918508034059966415685945807950187688211359387208119940316650081468081496040087218118267110336317627117320469324519498532833999913248085840940685653822209249492000166494420519663985538303514010900615532753938915797769341017544097168303608568625664618382557205)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 6, 182057084279506208907344573072986776958167965941731083439735595302624225168554713895853687930924460477063250066932442210930923098398428058592292435376984957263060580496083450660014137513806810714642804757)] 1 63)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 193 :=
  Sparse.segment view sB000P00000_2 192 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB009)))
end NOTTKernel.R05449

namespace NOTTKernel.R05449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05449
