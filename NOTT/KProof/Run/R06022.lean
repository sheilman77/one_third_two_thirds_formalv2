import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002003092312,[],[[449287485681600000,0,1,2],[137678146131800000,0,3,4],[379496100841300000,0,4,5],[335382673453000000,27,8688],[2503865390000000,1,0],[2503865390000000,1,1],[2503865390000000,1,2],[2503865390000000,1,3],[2503865390000000,1,4],[2503865390000000,1,5],[2503865390000000,1,6],[2503865390000000,1,7]]⟩
def wire : List Int := (([8,6,-6150625599779,23,0,0,0,337385765765,-2012296040718,0,1,1,0,337135379226,-2012296040718,1,0,250386539,2,1,1,337135379226,0,1,0,250386539,3,2,1,336884992687,0,2,2,500773078,1,500773078,5,2,1,336884992687,-2012296040718,1,1,4493375629894,7,3,1,336634606148] ++ [0,2,5,751159617,3,751159617,9,2,1,336884992687,-2012296040718,1,1,500773078,11,3,1,336634606148,0,2,9,751159617,3,751159617,13,3,1,336634606148,-2012296040718,2,9,4493626016433,5,751159617,15,4,1,336384219609,0,3,13,1001546156,11,1001546156,7,1001546156,23,4]) ++ ([1,336384219609,0,1,7,1377783007474,31,5,1,336133833070,0,2,23,1251932695,15,1251932695,39,4,1,336384219609,0,1,7,3795962554569,47,5,1,336133833070,0,2,39,1251932695,15,3796212941108,55,5,1,336133833070,0,2,39,1378033394013,23,1251932695,63,6,1,335883446531] ++ ([0,3,55,1502319234,47,1502319234,31,1502319234,87,5,1,336133833070,0,1,23,1251932695,95,6,1,335883446531,0,2,87,1502319234,31,1502319234,119,6,1,335883446531,0,2,87,1502319234,55,1502319234,127,7,1,335633059992,0,3,119,1752705773,95,1752705773,63,1752705773] ++ [175,6,1,500773078,0,1,47,2013798359952,191,7,1,250386539,0,2,175,1752705773,63,2349431419944,255,8,1,0,0,2,191,2003092312,127,2685064479936])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255],23,255,-6150625599779,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,337385765765,-2012296040718,2356692629575,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,337135379226,-2012296040718,2356442243036,[(0, 250386539)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,337135379226,0,2356442243036,[(0, 250386539)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,336884992687,0,2355941469958,[(2, 500773078),(1, 500773078)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,336884992687,-2012296040718,2355941469958,[(1, 4493375629894)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,336634606148,0,2355190310341,[(5, 751159617),(3, 751159617)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,336884992687,-2012296040718,2355941469958,[(1, 500773078)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,336634606148,0,2355190310341,[(9, 751159617),(3, 751159617)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,336634606148,-2012296040718,2355190310341,[(9, 4493626016433),(5, 751159617)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,336384219609,0,2354188764185,[(13, 1001546156),(11, 1001546156),(7, 1001546156)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,336384219609,0,2354188764185,[(7, 1377783007474)],[23,31,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,336133833070,0,2352936831490,[(23, 1251932695),(15, 1251932695)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,336384219609,0,2018806090732,[(7, 3795962554569)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,336133833070,0,2017554158037,[(39, 1251932695),(15, 3796212941108)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,336133833070,0,2352936831490,[(39, 1378033394013),(23, 1251932695)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,335883446531,0,2351434512256,[(55, 1502319234),(47, 1502319234),(31, 1502319234)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,336133833070,0,2688319504943,[(23, 1251932695)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,335883446531,0,2686817185709,[(87, 1502319234),(31, 1502319234)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,335883446531,0,2686817185709,[(87, 1502319234),(55, 1502319234)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,335633059992,0,2685064479936,[(119, 1752705773),(95, 1752705773),(63, 1752705773)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,500773078,0,3755798085,[(47, 2013798359952)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,250386539,0,2003092312,[(175, 1752705773),(63, 2349431419944)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2003092312),(127, 2685064479936)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(22, 90, 20555485614712),(21, 39, 18434590511504),(20, 11, 14252284660645),(19, 51, -134895513973696),(18, 9, -18053766594591),(17, 14, -55310081702452),(16, 3, -9817390164312),(15, 28, -61621053671076),(14, 6, -8249897303385),(13, 11, -7899497298827),(12, 3, -2566607321112),(11, 11, -45513724007416),(10, 3, -9821145962397),(9, 8, -35706349304664),(8, 2, -7337088928894),(7, 3, -18447369841635),(6, 1, -8162170480880),(5, 3, -13954494984819),(4, 1, -3669295624064),(3, 2, -12299748880324),(2, 1, -6150375213240),(1, 1, -8162671253958),(0, 1, -8162921640497)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [116]
def batchB000 : List Choice := [⟨2,123,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,71,[67]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,21,[]⟩]
def batchB004 : List Choice := [⟨9,56,[50]⟩,⟨11,22,[19]⟩,⟨13,14,[]⟩]
def batchB007 : List Choice := [⟨15,9,[]⟩,⟨23,4,[]⟩,⟨31,6,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 18, 10184263751864489317796671588670506610088852542587989175407399568731523109919863055639991179277124456963709180219538634000939223909277097773583154791932503934866216822956898857288439811776353024782436158578264027250824658679022071130373279618439645498671633602147303384491646523002255929009655645199164050682857169267007053152059466159730197910128260381541819308757754515223094507860512841798809613572863742984237916023423594650829201509702694320396447198146205016704822368659065186912094989765513630676010728762486866045579378423492894445974806932527952919729609816063918550903532944571940907453198763823587350)] 9 29414225289541282069859014658)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 10, 26164071485020508320585194883488429497289290496516672510307746915411564199330343695411474423818510675371096170964574825060566738009277925220391165232543833368686087996555582034538964525044295219792387642401898166437130523010734758596119424790922910994131446448847310411474455034469849423560874876528735372610534960536754011356609394036758)] 3 398522383),(Sparse.frame 127 [(2251799813685248, 18, 10184263751864489317796671588670506610088852542587989175407399568731523109919863055639991179277124456963709180219538634000939223909277097773583154791932503934866216822956898857288439811776353024782436158578264027250824658679022071130373279618439645498671633602147303384491646523002255929009655645199164050682857169267007053152059466159730197910128260381541819308757754515223094507860512841798809613572863742984237916023423594650829201509702694320396447198146205016704822368659065186912094989765513630676010728762486866045579378423492894445974806932527952919729609816063918550903532944571940907453198763823587350)] 5 1672005128599567)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 123 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 27 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB007)))
end NOTTKernel.R06022

namespace NOTTKernel.R06022
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06022
