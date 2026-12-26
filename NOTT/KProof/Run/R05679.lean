import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005666387383,[],[[501132464756800000,0,6,7],[23084296116180000,7,4,5],[2680245740813000000,27,8688],[7082984230000000,1,0],[7082984230000000,1,1],[7082984230000000,1,2],[7082984230000000,1,3],[7082984230000000,1,4],[7082984230000000,1,5],[7082984230000000,1,6],[7082984230000000,1,7]]⟩
def wire : List Int := (([8,6,-24222405746043,27,0,0,0,2685912128196,-16081474444878,0,1,1,0,2685203829773,-16081474444878,1,0,708298423,2,1,1,2685203829773,0,1,0,708298423,3,2,1,2684495531350,0,2,2,1416596846,1,1416596846,5,2,1,2684495531350,-16081474444878,1,1,1416596846,7,3,1,3257547412895] ++ ([0,2,5,-1719155644635,3,-1719155644635,9,2,1,2684495531350,-16081474444878,1,1,1416596846,11,3,1,2683787232927,0,2,9,2124895269,3,2124895269,13,3,1,2683787232927,-16081474444878,2,9,2124895269,5,2124895269,15,4,1,3256839114472,0,3,13,-2292207526180,11,-2292207526180,7,2833193692,23,4] ++ [1,374649322887,0,1,7,11531592360032,31,5,1,373941024464,0,2,23,3541492115,15,14414490450040,39,4,1,5565268726090,0,1,7,-9230885252780,47,5,1,5564560427667,0,2,39,3541492115,15,-11538606565975,55,5,1,2682370636082,0,2,39,14414490450040,23,-11538606565975,63,6,1,2681662337659])) ++ ([0,3,55,4249790538,47,17297388540048,31,-13846327879170,73,3,1,2683787232927,-16081474444878,1,9,2124895269,75,4,1,2683078934504,0,2,73,2833193692,11,2833193692,77,4,1,2683078934504,-16081474444878,2,73,2833193692,13,2833193692,79,5,1,3256130816049,0,3,77,-2865259407725,75,-2865259407725,15,3541492115] ++ ([95,6,1,373232726041,0,2,79,17297388540048,31,4249790538,111,6,1,5563852129244,0,2,79,-13846327879170,47,4249790538,127,7,1,2680954039236,0,3,111,20180286630056,95,-16154049192365,63,4958088961,175,6,1,2883606388431,0,1,47,21097048882984,191,7,1,708298423,0,2,175,20180286630056] ++ [63,23778002922220,239,7,1,2882898090008,0,2,175,4958088961,111,18766678274652,255,8,1,0,0,3,239,23063184720064,191,5666387384,127,21447632313888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255],27,255,-24222405746043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2685912128196,-16081474444878,15115936014842,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,2685203829773,-16081474444878,15115227716419,[(0, 708298423)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239,255]⟩] [⟨2,2685203829773,0,15115227716419,[(0, 708298423)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,2684495531350,0,15113811119573,[(2, 1416596846),(1, 1416596846)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2684495531350,-16081474444878,15113811119573,[(1, 1416596846)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3257547412895,0,16832966764208,[(5, -1719155644635),(3, -1719155644635)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2684495531350,-16081474444878,17422240731190,[(1, 1416596846)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2683787232927,0,17420115835921,[(9, 2124895269),(3, 2124895269)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2683787232927,-16081474444878,17420115835921,[(9, 2124895269),(5, 2124895269)],[13,15,31,47,63,77,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3256839114472,0,19712323362101,[(13, -2292207526180),(11, -2292207526180),(7, 2833193692)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,374649322887,0,5301374404176,[(7, 11531592360032)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,373941024464,0,5297832912061,[(23, 3541492115),(15, 14414490450040)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5565268726090,0,35871330643427,[(7, -9230885252780)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5564560427667,0,38749978942897,[(39, 3541492115),(15, -11538606565975)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2682370636082,0,21456840193387,[(39, 14414490450040),(23, -11538606565975)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2681662337659,0,21452590402849,[(55, 4249790538),(47, 17297388540048),(31, -13846327879170)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,2683787232927,-16081474444878,19728545447538,[(9, 2124895269)],[73,75,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2683078934504,0,19725712253846,[(73, 2833193692),(11, 2833193692)],[75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,2683078934504,-16081474444878,19725712253846,[(73, 2833193692),(13, 2833193692)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,3256130816049,0,22590971661571,[(77, -2865259407725),(75, -2865259407725),(15, 3541492115)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,373232726041,0,5293583121523,[(79, 17297388540048),(31, 4249790538)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5563852129244,0,41627918943944,[(79, -13846327879170),(47, 4249790538)],[111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,2680954039236,0,21447632313888,[(111, 20180286630056),(95, -16154049192365),(63, 4958088961)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2883606388431,0,20185953017440,[(47, 21097048882984)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,708298423,0,5666387384,[(175, 20180286630056),(63, 23778002922220)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,2882898090008,0,23063184720064,[(175, 4958088961),(111, 18766678274652)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 23063184720064),(191, 5666387384),(127, 21447632313888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(26, 156, 90559897595365),(25, 37, -703831470441903),(24, 39, 63114839617745),(23, 11, -176103282896774),(22, 80, -1838092880441861),(21, 26, -1015716361664652),(20, 26, -278648406409826),(19, 15, -399897370563422),(18, 3, -120890391620073),(17, 4, -96861291047252),(16, 1, -40299630400383),(15, 28, -648549112238257),(14, 6, -140106845998503),(13, 11, -408170820609598),(12, 3, -105510965244567),(11, 11, -138258611643042),(10, 3, -43223532406131),(9, 8, -210361627313576),(8, 2, -80599260800766),(7, 3, -72654467866515),(6, 1, -40301755295652),(5, 3, -77818309486227),(4, 1, -40301755295652),(3, 2, -48440561701548),(2, 1, -24221697447620),(1, 1, -40303171892498),(0, 1, -40303880190921)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩]
def batchB002 : List Choice := [⟨5,122,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩]
def batchB004 : List Choice := [⟨9,112,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,25,[]⟩,⟨15,6,[]⟩,⟨23,16,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨73,18,[]⟩,⟨75,3,[]⟩]
def batchB016 : List Choice := [⟨77,6,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB016)))⟩
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 19, 1776714236080112689406089389634497153876157109272499575454442698463419583517398670842262262899812156277334232482181554246964319854368049638917777552344169192419516152577583119930185810108572938092894367465229602674898741635183460206816406565905287767017544154430478002848293144356451499533218897820073828052309155633561439810224850975224807887890918270476802048344861925323723459705036661220266616101720340215635818271235326258801263722296671009886536005313963704682540629114920958595399751558091124967548001219326667996013853430059995128197532333031865732115060391746494635597031676943347417224841556011889734043576486891381081553590176332385458514843662520433243849546488418330)] 15 2901405520376344662717822978012959859887512238085)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 19, 1776714236080112689406089389634497153876157109272499575454442698463419583517398670842262262899812156277334232482181554246964319854368049638917777552344169192419516152577583119930185810108572938092894367465229602674898741635183460206816406565905287767017544154430478002848293144356451499533218897820073828052309155633561439810224850975224807887890918270476802048344861925323723459705036661220266616101720340215635818271235326258801263722296671009886536005313963704682540629114920958595399751558091124967548001219326667996013853430059995128197532333031865732115060391746494635597031676943347417224841556011889734043576486891381081553590176332385458514843662520433243849546488418330)] 11 164925809279813203302059206294698007)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 122 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 26 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB004P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 18, 2673302460848266925208391994182164364458758279864414705352283970258439131140853320022173491332026687929170853068158439565275765468354479386676011031747165312652241256448168713643120674662507165505859941374792390193575649336640256472653682804203146351464552724369849846356667846268927794963441429629981088156160206273591470444385485230025208810305277298994927989127028539666932559781848775272687793713347069251306920124827040949635149519967096879434810134961272134625552873493778788902508657353473477707681345564060217010212268072416733702935042167439755697576245366903911039627577468840336804403748613326442670374458298192393480516487559307290)] 14 1416701914246262046059228382813015321761306633)]
theorem rootB004 : Sparse.beginGate view 9 = some sB004P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB004P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 9, 15076955887699997022286769467925529569215277718216528426726283406822645583189564954435910232397156881363666810096016799718816103656350856542143708004797573179787161294667523580299675246643909021812868828746921732183150223133564652464183129138777665941940440209832484923701268985351266117524425619697629813275749123178522)] 2 194639),(Sparse.frame 127 [(18014398509481984, 18, 2673302460848266925208391994182164364458758279864414705352283970258439131140853320022173491332026687929170853068158439565275765468354479386676011031747165312652241256448168713643120674662507165505859941374792390193575649336640256472653682804203146351464552724369849846356667846268927794963441429629981088156160206273591470444385485230025208810305277298994927989127028539666932559781848775272687793713347069251306920124827040949635149519967096879434810134961272134625552873493778788902508657353473477707681345564060217010212268072416733702935042167439755697576245366903911039627577468840336804403748613326442670374458298192393480516487559307290)] 6 4577610770434648139)]
theorem passB004P00000_1 : Sparse.Segment view sB004P00000_0 0 [] sB004P00000_1 96 :=
  FilterStep.segment view sB004P00000_0 0 [] sB004P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB004P00000_2 : Sparse.Segment view sB004P00000_1 96 [] [] 112 :=
  FilterStep.segment view sB004P00000_1 96 [] [] 16 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB004 (Sparse.join passB004P00000_1 passB004P00000_2)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB016)))
end NOTTKernel.R05679

namespace NOTTKernel.R05679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05679
