import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013035765696,[],[[356550655205800000,0,5,6],[20315797541520000,7,4,5],[220145684689500000,4,5,6],[80903539123000000000,5,3,6],[2120553307772000000,27,8688],[16294707120000000,1,0],[16294707120000000,1,1],[16294707120000000,1,2],[16294707120000000,1,3],[16294707120000000,1,4],[16294707120000000,1,5],[16294707120000000,1,6],[16294707120000000,1,7]]⟩
def wire : List Int := (([8,6,-18156598908484,22,0,0,0,2133589073465,-12723319846632,0,1,1,0,2212863141876,-12723319846632,1,0,-79274068411,2,1,1,2131959602753,0,1,0,1629470712,3,2,1,2211233671164,0,2,2,-158548136822,1,3258941424,5,2,1,2211233671164,-12723319846632,1,1,3258941424,7,3,1,2874819406801] ++ [0,2,5,-1990757206911,3,-1990757206911,9,2,1,2049426592918,-12723319846632,1,1,326873097916,11,3,1,2047797122206,0,2,9,4888412136,3,490309646874,13,3,1,2047797122206,-12723319846632,2,9,4888412136,5,490309646874,15,4,1,2871648916297,0,3,13,-3295407176364,11,-3295407176364,7,12681962016,23,4]) ++ ([1,336661034043,0,1,7,10152633491032,31,5,1,333490543539,0,2,23,15852452520,15,12690791863790,39,4,1,2543046784893,0,1,7,1327090487632,47,5,1,2539876294389,0,2,39,15852452520,15,1658863109540,55,5,1,4888412135,0,2,39,12690791863790,23,1658863109540,63,6,1,1717921631] ++ ([0,3,55,19022943024,47,15228950236548,31,1990635731448,79,5,1,4992113773150,0,1,15,-7036817732207,95,6,1,2453955400392,0,2,79,15228950236548,31,-9157282589060,111,6,1,4660341151242,0,2,79,1990635731448,47,-12722789141118,127,7,1,2122182778484,0,3,111,17767108609306,95,2322408353356,63,-14843253997971] ++ [223,7,1,331772621908,0,1,95,14855279449388,255,8,1,0,0,2,223,2654180975264,127,16977462227872])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255],22,255,-18156598908484,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2133589073465,-12723319846632,11817051900476,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] [⟨1,2212863141876,-12723319846632,11977229508010,[(0, -79274068411)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2131959602753,0,11815422429764,[(0, 1629470712)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2211233671164,0,11973970566586,[(2, -158548136822),(1, 3258941424)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2211233671164,-12723319846632,11973970566586,[(1, 3258941424)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2874819406801,0,13964727773497,[(5, -1990757206911),(3, -1990757206911)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2049426592918,-12723319846632,13525117060911,[(1, 326873097916)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2047797122206,0,13520228648775,[(9, 4888412136),(3, 490309646874)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2047797122206,-12723319846632,13520228648775,[(9, 4888412136),(5, 490309646874)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2871648916297,0,16815635825139,[(13, -3295407176364),(11, -3295407176364),(7, 12681962016)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,336661034043,0,3812094282465,[(7, 10152633491032)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,333490543539,0,4124843961349,[(23, 15852452520),(15, 12690791863790)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2543046784893,0,14844023036715,[(7, 1327090487632)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,2539876294389,0,17363158466449,[(39, 15852452520),(15, 1658863109540)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4888412135,0,2153231172925,[(39, 12690791863790),(23, 1658863109540)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,1717921631,0,2134208229901,[(55, 19022943024),(47, 15228950236548),(31, 1990635731448)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4992113773150,0,32738410661200,[(15, -7036817732207)],[79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,2453955400392,0,17509460424652,[(79, 15228950236548),(31, -9157282589060)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4660341151242,0,34744570837178,[(79, 1990635731448),(47, -12722789141118)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2122182778484,0,16977462227872,[(111, 17767108609306),(95, 2322408353356),(63, -14843253997971)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,331772621908,0,2654180975264,[(95, 14855279449388)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2654180975264),(127, 16977462227872)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(21, 85, 110582801716647),(20, 19, -14274057233135),(19, 66, -1046085086619786),(18, 19, -556383513929145),(17, 19, -296524366771507),(16, 8, -222600588758297),(15, 28, -159266916266524),(14, 6, -44013897676556),(13, 11, -209757330470134),(12, 3, -56769745803373),(11, 11, -95025271425934),(10, 3, -30293116793173),(9, 8, -166306046900641),(8, 2, -61093055548704),(7, 3, -53469623783160),(6, 1, -30632319725611),(5, 3, -60751017266269),(4, 1, -30955933882103),(3, 2, -36546131610065),(2, 1, -18154969437772),(1, 1, -30959192823527),(0, 1, -30879918755116)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,62,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩]
def batchB002 : List Choice := [⟨5,121,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩]
def batchB004 : List Choice := [⟨9,65,[]⟩,⟨11,7,[]⟩,⟨13,18,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 16, 4624659448713364675888371593546003101258814645946480922613748622937897738293581349834830868634308487310277575073489889616222586153799536161678172909189777625178837266961026876180061892907434064129816769020637871393797257518173136989062536071602169176790092372432626636495086585095344748904287194024152454679962498215449332740037470903419072763536199072957414554851254945301772057079964694384152614168470816589954641438489540192321413440246023422070246666803677814061225548418838619366907512999880810489102005808342551896724949394541711474625226328249510013571330629160981)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 8, 2134209134948644396774509460453943026339904055487623918607173056293071875225451841837608555932972357772305819730131892020370311115595396496010500044259010194618718677058848507851864470003944436457878016132179063229080665380700719738708918837269)] 3 264353823),(Sparse.frame 126 [(9007199254740992, 8, 303953437968692491864194170243535704441411417317741224754111852417257314229722531944746184820036318954437061341442357135181919697606298636070557499899382131944067132136593268207454411339441989800332927196166921996852572557329735379718647713223685689317899114844674538319417454613)] 3 264353823),(Sparse.frame 127 [(18014398509481984, 16, 4624659448713364675888371593546003101258814645946480922613748622937897738293581349834830868634308487310277575073489889616222586153799536161678172909189777625178837266961026876180061892907434064129816769020637871393797257518173136989062536071602169176790092372432626636495086585095344748904287194024152454679962498215449332740037470903419072763536199072957414554851254945301772057079964694384152614168470816589954641438489540192321413440246023422070246666803677814061225548418838619366907512999880810489102005808342551896724949394541711474625226328249510013571330629160981)] 5 1108780364412959)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 121 :=
  Sparse.segment view sB002P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB007)))
end NOTTKernel.R05787

namespace NOTTKernel.R05787
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05787
