import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,13,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002685394776,[],[[312473562699000000,0,1,2],[533026653582100000,0,2,3],[45061732977400000,0,4,5],[72531779460800000,0,5,6],[3693983871540000000,1,7],[3356743470000000,1,0],[3356743470000000,1,1],[3356743470000000,1,2],[3356743470000000,1,3],[3356743470000000,1,4],[3356743470000000,1,5],[3356743470000000,1,6]]⟩
def wire : List Int := (([8,2,-6684007188000,28,0,0,0,371748107583,0,0,1,1,0,371412433236,0,1,0,335674347,2,1,1,371412433236,0,1,0,335674347,3,2,1,371076758889,0,2,2,671348694,1,671348694,5,2,1,371076758889,0,1,1,3125406975684,7,3,1,370741084542] ++ ([0,2,5,1007023041,3,1007023041,9,2,1,371076758889,0,1,1,5330937884515,11,3,1,370741084542,0,2,9,1007023041,3,5331273558862,13,3,1,370741084542,0,2,9,3125742650031,5,1007023041,15,4,1,370405410195,0,3,13,1342697388,11,1342697388,7,1342697388,19,3] ++ [1,370741084542,0,1,3,1007023041,23,4,1,370405410195,0,2,19,1342697388,7,1342697388,27,4,1,370405410195,0,2,19,5331609233209,11,1342697388,31,5,1,370069735848,0,3,27,1678371735,23,1678371735,15,1678371735,37,3,1,370741084542,0,1,5,451624352815,39,4])) ++ ([1,370405410195,0,2,37,1342697388,7,451960027162,45,4,1,370405410195,0,2,37,1342697388,13,451960027162,47,5,1,370069735848,0,3,45,1678371735,39,1678371735,15,452295701509,55,5,1,370069735848,0,2,39,1678371735,23,1678371735,63,6,1,369734061501,0,3,55,2014046082] ++ ([47,2014046082,31,2014046082,77,4,1,370405410195,0,1,13,726660491996,79,5,1,370069735848,0,2,77,1678371735,15,726996166343,95,6,1,369734061501,0,2,79,2014046082,31,727331840690,109,5,1,370069735848,0,2,77,452295701509,45,1678371735,111,6,1,369734061501,0,3] ++ [109,2014046082,79,452631375856,47,2014046082,127,7,1,369398387154,0,3,111,2349720429,95,2349720429,63,2349720429,223,7,1,335674347,0,1,95,2585788710078,255,8,1,0,0,2,223,2685394776,127,2955187097232])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255],28,255,-6684007188000,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,371748107583,0,2964585978948,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend [⟨1,371412433236,0,2964250304601,[(0, 335674347)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩] [⟨2,371412433236,0,2964250304601,[(0, 335674347)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,371076758889,0,2963578955907,[(2, 671348694),(1, 671348694)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,371076758889,0,2963578955907,[(1, 3125406975684)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,370741084542,0,2962571932866,[(5, 1007023041),(3, 1007023041)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,371076758889,0,2963578955907,[(1, 5330937884515)],[9,11,13,15,27,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,370741084542,0,2962571932866,[(9, 1007023041),(3, 5331273558862)],[11,15,27,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,370741084542,0,2962571932866,[(9, 3125742650031),(5, 1007023041)],[13,15,31,45,47,63,77,79,95,109,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,370405410195,0,2961229235478,[(13, 1342697388),(11, 1342697388),(7, 1342697388)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,370741084542,0,2962571932866,[(3, 1007023041)],[19,23,27,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,370405410195,0,2961229235478,[(19, 1342697388),(7, 1342697388)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,370405410195,0,2961229235478,[(19, 5331609233209),(11, 1342697388)],[27,31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,370069735848,0,2959550863743,[(27, 1678371735),(23, 1678371735),(15, 1678371735)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,370741084542,0,2962571932866,[(5, 451624352815)],[37,39,45,47,55,63,109,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,370405410195,0,2961229235478,[(37, 1342697388),(7, 451960027162)],[39,47,55,63,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,370405410195,0,2961229235478,[(37, 1342697388),(13, 451960027162)],[45,47,63,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,370069735848,0,2959550863743,[(45, 1678371735),(39, 1678371735),(15, 452295701509)],[47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,370069735848,0,2959550863743,[(39, 1678371735),(23, 1678371735)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,369734061501,0,2957536817661,[(55, 2014046082),(47, 2014046082),(31, 2014046082)],[63,127,255]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨20,370405410195,0,2592166522671,[(13, 726660491996)],[77,79,95,109,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,370069735848,0,2590488150936,[(77, 1678371735),(15, 726996166343)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,369734061501,0,2588474104854,[(79, 2014046082),(31, 727331840690)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨23,370069735848,0,2959550863743,[(77, 452295701509),(45, 1678371735)],[109,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,369734061501,0,2957536817661,[(109, 2014046082),(79, 452631375856),(47, 2014046082)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,369398387154,0,2955187097232,[(111, 2349720429),(95, 2349720429),(63, 2349720429)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,335674347,0,2685394776,[(95, 2585788710078)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 2685394776),(127, 2955187097232)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,77,79,95,109,111,127,223]⟩
def initial : Sparse.Cells := [(27, 128, 32178098385842),(26, 28, 8502509527648),(25, 100, -271918311918734),(24, 30, -57877967657202),(23, 5, -3406926919297),(22, 28, -63899574354536),(21, 10, -17261531967815),(20, 2, -330927510043),(19, 42, -150375741949896),(18, 9, -48934072455089),(17, 15, -41776103450290),(16, 3, -3985625927477),(15, 4, -18670661205044),(14, 1, -3106640185154),(13, 18, -59750155979961),(12, 5, -6751919543545),(11, 5, -30278516595660),(10, 2, -13363986283836),(9, 8, -22749930531986),(8, 2, -1784248494035),(7, 3, -4055179818291),(6, 1, -1352733629138),(5, 3, -16921243798764),(4, 1, -3558264537969),(3, 2, -13366000329918),(2, 1, -6683671513653),(1, 1, -6683671513653),(0, 1, -6684007188000)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,103,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩,⟨5,33,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,18,[]⟩,⟨23,8,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨37,6,[]⟩,⟨39,4,[]⟩,⟨45,0,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 19, 15783218276039525624514232647325728176351097328698452114186439097093979825608047456267179016287168501743455575188617212050333795858749083802617318381409791897487935755194620186863535341443611017909321581746064284929574640634596345547579966438293645916950367839252061621272512901082023125643029462555934091028824901897019182954543501507624371018630757733254100961674526966656148495708084140204403556620001230573210919374743758691822333519433351581609162009347699698661192221274294933195951471163018070449226040710509998799110575512326080353958575522189234672354959626695703096833389529559542680503365886814355496361435667740550921597936664025408525065949211)] 13 343150901970059184522903019792776657115138)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 7, 350989441414674660896703735876294482377006430155748324353473161370303924399627011129936715566140424200319211509335799695831195479305683747262127348354046295887691842238058517632973140176611607228514415729571849026908016563770091648096997403)] 2 129079),(Sparse.frame 127 [(4503599627370496, 19, 15783218276039525624514232647325728176351097328698452114186439097093979825608047456267179016287168501743455575188617212050333795858749083802617318381409791897487935755194620186863535341443611017909321581746064284929574640634596345547579966438293645916950367839252061621272512901082023125643029462555934091028824901897019182954543501507624371018630757733254100961674526966656148495708084140204403556620001230573210919374743758691822333519433351581609162009347699698661192221274294933195951471163018070449226040710509998799110575512326080353958575522189234672354959626695703096833389529559542680503365886814355496361435667740550921597936664025408525065949211)] 3 264353839)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 103 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R02331

namespace NOTTKernel.R02331
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,13,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02331
