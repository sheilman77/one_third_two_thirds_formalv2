import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032723362644,[],[[31867837435800000,7,2,3],[72052112531400000,4,4,5],[31260939826340000,7,5,6],[296660114847200000,6,6],[46747660920000000,1,0],[46747660920000000,1,1],[46747660920000000,1,2],[46747660920000000,1,3],[46747660920000000,1,4],[46747660920000000,1,5],[46747660920000000,1,6]]⟩
def wire : List Int := (([7,3,-22947056283050,30,0,0,0,2999324511112,0,0,1,1,1,4839609410679,0,1,0,-1840284899567,2,1,1,2994649745020,0,1,0,4674766092,3,2,1,4887388582510,0,2,2,-3785477674980,1,-95558343662,5,2,1,856075801541,0,1,1,7967067218276,7,3,1,903854973372] ++ ([0,2,5,-143337515493,3,11950600827414,9,2,1,8021718388167,0,1,1,-6364217954976,11,3,1,8069497559998,0,2,9,-143337515493,3,-9546326932464,13,3,1,4038184779029,0,2,9,11950600827414,5,-9546326932464,15,4,1,4138417888783,0,3,13,-400932439016,11,15724318684860,7,-12938251661644,19,3] ++ [1,4109738753182,0,1,3,2332949487984,23,4,1,126205144044,0,2,19,15934134436552,7,3110599317312,27,4,1,7291847730670,0,2,19,-12728435909952,11,3110599317312,31,5,1,3360768059455,0,3,27,19655398356075,23,-16172814577055,15,3888249146640,47,5,1,898725668065,0,1,15,16198461103590,63,6])) ++ (([1,121075838737,0,2,47,4665898975968,31,19438153324308,65,2,1,4718533571942,0,1,1,242151677474,67,3,1,4766312743773,0,2,65,-143337515493,3,363227516211,69,3,1,734999962804,0,2,65,11950600827414,5,363227516211,71,4,1,782779134635,0,3,69,-191116687324,67,15934134436552,7,484303354948] ++ [73,3,1,7900642549430,0,2,65,-9546326932464,9,363227516211,75,4,1,7948421721261,0,3,73,-191116687324,67,-12728435909952,11,484303354948,77,4,1,3917108940292,0,3,73,15934134436552,69,-12728435909952,13,484303354948,79,5,1,4017342050046,0,4,77,-501165548770,75,19655398356075,71,-16172814577055,15,605379193685]) ++ ([83,4,1,3988662914445,0,2,67,3110599317312,19,484303354948,87,5,1,5129305307,0,3,83,19917668045690,71,3888249146640,23,605379193685,91,5,1,7170771891933,0,3,83,-15910544887440,75,3888249146640,27,605379193685,95,6,1,3239692220718,0,4,91,23586478027290,87,-19407377492466,79,4665898975968,31,726455032422] ++ [111,6,1,777649829328,0,2,79,19438153324308,47,726455032422,127,7,1,0,0,3,111,5443548805296,95,22677845545026,63,847530871159])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127],30,127,-22947056283050,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2999324511112,0,12969891366773,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩] (HAppend.hAppend [⟨1,4839609410679,0,14810176266340,[(0, -1840284899567)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩] [⟨2,2994649745020,0,15151569715991,[(0, 4674766092)],[2,3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4887388582510,0,18937047390971,[(2, -3785477674980),(1, -95558343662)],[3,7,11,15,19,23,27,31,47,63,67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,856075801541,0,6843109048064,[(1, 7967067218276)],[5,7,13,15,23,31,47,63,69,71,77,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,903854973372,0,6986446563557,[(5, -143337515493),(3, 11950600827414)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,8021718388167,0,33261559339115,[(1, -6364217954976)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,8069497559998,0,37436209635577,[(9, -143337515493),(3, -9546326932464)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4038184779029,0,21310958511701,[(9, 11950600827414),(5, -9546326932464)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4138417888783,0,21711890950717,[(13, -400932439016),(11, 15724318684860),(7, -12938251661644)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4109738753182,0,19809981682797,[(3, 2332949487984)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,126205144044,0,3875847246245,[(19, 15934134436552),(7, 3110599317312)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7291847730670,0,39941082551542,[(19, -12728435909952),(11, 3110599317312)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3360768059455,0,20285684195467,[(27, 19655398356075),(23, -16172814577055),(15, 3888249146640)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,898725668065,0,5513429847127,[(15, 16198461103590)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,121075838737,0,847530871159,[(47, 4665898975968),(31, 19438153324308)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4718533571942,0,18918201339290,[(1, 242151677474)],[65,67,69,71,73,75,77,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4766312743773,0,23092851635752,[(65, -143337515493),(3, 363227516211)],[67,71,75,79,83,87,91,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,734999962804,0,6967600511876,[(65, 11950600827414),(5, 363227516211)],[69,71,77,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,782779134635,0,7158717199200,[(69, -191116687324),(67, 15934134436552),(7, 484303354948)],[71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,7900642549430,0,40314671017386,[(65, -9546326932464),(9, 363227516211)],[73,75,77,79,91,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,7948421721261,0,44537100485679,[(73, -191116687324),(67, -12728435909952),(11, 484303354948)],[75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3917108940292,0,24380536580834,[(73, 15934134436552),(69, -12728435909952),(13, 484303354948)],[77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,4017342050046,0,24881702129604,[(77, -501165548770),(75, 19655398356075),(71, -16172814577055),(15, 605379193685)],[79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3988662914445,0,23188136098250,[(67, 3110599317312),(19, 484303354948)],[83,87,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,5129305307,0,3270468052560,[(83, 19917668045690),(71, 3888249146640),(23, 605379193685)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,7170771891933,0,46264323572316,[(83, -15910544887440),(75, 3888249146640),(27, 605379193685)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3239692220718,0,22677845545026,[(91, 23586478027290),(87, -19407377492466),(79, 4665898975968),(31, 726455032422)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,777649829328,0,5443548805296,[(79, 19438153324308),(47, 726455032422)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(111, 5443548805296),(95, 22677845545026),(63, 847530871159)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,65,67,69,71,73,75,77,79,83,87,91,95,111]⟩
def initial : Sparse.Cells := [(29, 148, 458986874231542),(28, 38, -133233974328996),(27, 84, -1522077781118732),(26, 18, -602270982970262),(25, 18, -129338572252946),(24, 5, -112217285786848),(23, 30, -667095202351510),(22, 6, -132119038628736),(21, 8, -279565619041311),(20, 2, -64879848058989),(19, 8, -100424554375661),(18, 2, -29051635125859),(17, 3, -75572830706431),(16, 1, -24545189505143),(15, 26, -19531053354296),(14, 8, -55095011966102),(13, 18, -351649993033482),(12, 5, -165068242846448),(11, 5, -50417961460432),(10, 2, -46944859742249),(9, 8, -184682700794822),(8, 2, -45567559206984),(7, 3, -101998309236231),(6, 1, -31151559137593),(5, 3, -44673168543223),(4, 1, -16820273964341),(3, 2, -51610758718217),(2, 1, -22942381516958),(1, 1, -24787341182617),(0, 1, -22947056283050)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,56,[]⟩,⟨2,23,[]⟩]
def batchB002 : List Choice := [⟨3,22,[]⟩,⟨5,60,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨65,11,[]⟩,⟨67,6,[]⟩,⟨69,13,[]⟩,⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨83,2,[]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R00710

namespace NOTTKernel.R00710
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00710
