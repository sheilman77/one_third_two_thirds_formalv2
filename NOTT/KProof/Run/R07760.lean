import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061494786909,[],[[22054481292100000,3,6,7,6],[47615986942870000,7,7,8],[50178564927920000000,25,8,100,943],[68327541010000000,1,0],[68327541010000000,1,1],[68327541010000000,1,2],[68327541010000000,1,3],[68327541010000000,1,4],[68327541010000000,1,5],[68327541010000000,1,6],[68327541010000000,1,7],[68327541010000000,1,8]]⟩
def wire : List Int := (([9,1,-43050251363384,30,0,0,0,5079351279699,0,0,1,1,1,5072518525598,0,1,0,6832754101,2,1,1,5072518525598,0,1,0,6832754101,3,2,1,6249181126963,0,2,2,-2353325202730,1,-2353325202730,5,2,1,5065685771497,0,1,1,13665508202,7,3,1,6242348372862] ++ ([0,2,5,-3529987804095,3,20498262303,15,4,1,6256026286363,0,1,7,-54711654004,23,4,1,6235515618761,0,1,7,27331016404,31,5,1,6249193532262,0,2,23,-68389567505,15,34163770505,47,5,1,6249193532262,0,1,15,34163770505,63,6,1,6242360778161,0,2,47,40996524606] ++ [31,40996524606,79,5,1,6008138051740,0,1,15,1239441173115,95,6,1,6001305297639,0,2,79,40996524606,31,1487329407738,111,6,1,6001305297639,0,2,79,40996524606,47,1487329407738,127,7,1,5994472543538,0,3,111,47829278707,95,47829278707,63,1735217642361,191,7,1,510978787229,0,1])) ++ (([63,40119673936524,255,8,1,263090552606,0,2,191,1983105876984,127,45851055927456,259,3,1,5986090574357,0,1,3,789271657818,263,4,1,5979257820256,0,2,259,27331016404,7,1052362210424,271,5,1,5992935733757,0,2,263,-68389567505,15,1315452763030,279,5,1,5972425066155,0,2,263,34163770505] ++ [23,1315452763030,287,6,1,5986102979656,0,3,279,-82067481006,271,40996524606,31,1578543315636,303,6,1,5986102979656,0,2,271,40996524606,47,1578543315636,319,7,1,5979270225555,0,3,303,47829278707,287,47829278707,63,1841633868242,335,6,1,5745047499134,0,2,271,1487329407738,79,1578543315636,351,7]) ++ ([1,5738214745033,0,3,335,47829278707,287,1735217642361,95,1841633868242,367,7,1,5738214745033,0,3,335,47829278707,303,1735217642361,111,1841633868242,383,8,1,5731381990932,0,4,367,54662032808,351,54662032808,319,1983105876984,127,2104724420848,447,8,1,247888234623,0,2,319,45851055927456,191,2104724420848,511,9] ++ [1,0,0,3,447,2230994111607,383,51582437918388,255,2367814973454])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511],30,511,-43050251363384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5079351279699,0,40945840900692,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5072518525598,0,40939008146591,[(0, 6832754101)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5072518525598,0,42122503502057,[(0, 6832754101)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6249181126963,0,44475828704787,[(2, -2353325202730),(1, -2353325202730)],[3,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5065685771497,0,40925342638389,[(1, 13665508202)],[5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6242348372862,0,44455330442484,[(5, -3529987804095),(3, 20498262303)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6256026286363,0,44530552764090,[(7, -54711654004)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6235515618761,0,44427999426080,[(7, 27331016404)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6249193532262,0,44496388993585,[(23, -68389567505),(15, 34163770505)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6249193532262,0,44496388993585,[(15, 34163770505)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6242360778161,0,44455392468979,[(47, 40996524606),(31, 40996524606)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,6008138051740,0,48307696704223,[(15, 1239441173115)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6001305297639,0,48266700179617,[(79, 40996524606),(31, 1487329407738)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6001305297639,0,48266700179617,[(79, 40996524606),(47, 1487329407738)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5994472543538,0,48218870900910,[(111, 47829278707),(95, 47829278707),(63, 1735217642361)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,510978787229,0,4335718532455,[(63, 40119673936524)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,263090552606,0,2367814973454,[(191, 1983105876984),(127, 45851055927456)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5986090574357,0,48109306623673,[(3, 789271657818)],[259,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,5979257820256,0,48081975607269,[(259, 27331016404),(7, 1052362210424)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5992935733757,0,48170875842376,[(263, -68389567505),(15, 1315452763030)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5972425066155,0,48047811836764,[(263, 34163770505),(23, 1315452763030)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5986102979656,0,48129879317770,[(279, -82067481006),(271, 40996524606),(31, 1578543315636)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5986102979656,0,48129879317770,[(271, 40996524606),(47, 1578543315636)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5979270225555,0,48082050039063,[(303, 47829278707),(287, 47829278707),(63, 1841633868242)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5745047499134,0,51684929229903,[(271, 1487329407738),(79, 1578543315636)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,5738214745033,0,51637099951196,[(335, 47829278707),(287, 1735217642361),(95, 1841633868242)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5738214745033,0,51637099951196,[(335, 47829278707),(303, 1735217642361),(111, 1841633868242)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5731381990932,0,51582437918388,[(367, 54662032808),(351, 54662032808),(319, 1983105876984),(127, 2104724420848)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,247888234623,0,2230994111607,[(319, 45851055927456),(191, 2104724420848)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 2230994111607),(383, 51582437918388),(255, 2367814973454)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,259,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 220, 1460738753459343),(28, 51, 31508502315461),(27, 136, -5783888975576600),(26, 28, -1199692442041810),(25, 42, -1797838372827512),(24, 11, -474311162402400),(23, 42, -1862441241607408),(22, 11, -489497657675286),(21, 22, -979282464697000),(20, 8, -356428489462675),(19, 8, -357187384163949),(18, 5, -223315427648906),(17, 2, -89214944308390),(16, 33, 5989076003775),(15, 9, -50737124817915),(14, 24, -1061547094330110),(13, 6, -266546941305324),(12, 9, -399520360740009),(11, 3, -133758043447263),(10, 9, -411814190246631),(9, 3, -137373875655093),(8, 6, -274809283312992),(7, 3, -137230238955384),(6, 3, -137476366966608),(5, 3, -137312232004596),(4, 1, -43029753101081),(3, 2, -90793487624026),(2, 1, -43043418609283),(1, 1, -43043418609283),(0, 1, -43050251363384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07760

namespace NOTTKernel.R07760
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07760
