import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,21],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008327246507,[],[[87125705746000000,3,6,7,6],[43037772390540000,7,7,8],[241248285174250000000,26,8,20,177],[9252496120000000,1,0],[9252496120000000,1,1],[9252496120000000,1,2],[9252496120000000,1,3],[9252496120000000,1,4],[9252496120000000,1,5],[9252496120000000,1,6],[9252496120000000,1,7],[9252496120000000,1,8]]⟩
def wire : List Int := (([9,1,-40935357269877,27,0,0,0,4833292949991,0,0,1,1,1,4832367700379,0,1,0,925249612,2,1,1,4832367700379,0,1,0,925249612,3,2,1,4831442450767,0,2,2,1850499224,1,1850499224,5,2,1,4831442450767,0,1,1,1850499224,7,3,1,4830517201155] ++ ([0,2,5,2775748836,3,2775748836,11,3,1,4830517201155,0,1,3,2775748836,15,4,1,4910618857887,0,2,11,-320406626928,7,-320406626928,21,3,1,5900221033922,0,1,5,-3206335749465,23,4,1,5899295784310,0,2,21,3700998448,7,-4275114332620,31,5,1,5979397441042,0,2] ++ [23,-400508283660,15,-5343892915775,47,5,1,4909693608275,0,1,15,4626248060,63,6,1,5978472191430,0,2,47,-6412671498930,31,5551497672,79,5,1,3957409644472,0,1,15,4766046067075,95,6,1,5026188227627,0,2,79,-6412671498930,31,5719255280490,111,6,1,3956484394860,0,2,79,5551497672])) ++ ([47,5719255280490,127,7,1,5025262978015,0,3,111,-7481450082085,95,6476747284,63,6672464493905,191,7,1,1475322927458,0,1,63,31522044847804,255,8,1,522113714043,0,2,191,7625673707320,127,36025194111776,277,4,1,5378107319879,0,1,21,2088454856172,279,5,1,5377182070267,0,2,277,4626248060] ++ ([23,2610568570215,287,6,1,5457283726999,0,2,279,-480609940392,31,3132682284258,319,7,1,5456358477387,0,2,287,6476747284,63,3654795998301,351,7,1,4504074513584,0,2,287,6672464493905,95,3654795998301,383,8,1,4503149263972,0,3,351,7401996896,319,7625673707320,127,4176909712344,447,8,1,953209213415] ++ [0,2,319,36025194111776,191,4176909712344,511,9,1,0,0,3,447,8578882920735,383,40528343375748,255,4699023426387])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,277,279,287,319,351,383,447,511],27,511,-40935357269877,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4833292949991,0,37123841601385,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,277,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4832367700379,0,37122916351773,[(0, 925249612)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,277,279,287,319,351,383,447,511]⟩] [⟨2,4832367700379,0,37122916351773,[(0, 925249612)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4831442450767,0,37121065852549,[(2, 1850499224),(1, 1850499224)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4831442450767,0,37121065852549,[(1, 1850499224)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,277,279,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4830517201155,0,37118290103713,[(5, 2775748836),(3, 2775748836)],[7,15,23,31,47,63,79,95,111,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,4830517201155,0,37118290103713,[(3, 2775748836)],[11,15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4910618857887,0,37438696730641,[(11, -320406626928),(7, -320406626928)],[15,31,47,63,79,95,111,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5900221033922,0,43455486193971,[(5, -3206335749465)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5899295784310,0,43451785195523,[(21, 3700998448),(7, -4275114332620)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5979397441042,0,43852293479183,[(23, -400508283660),(15, -5343892915775)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4909693608275,0,37434070482581,[(15, 4626248060)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5978472191430,0,43846741981511,[(47, -6412671498930),(31, 5551497672)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3957409644472,0,33248318953750,[(15, 4766046067075)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5026188227627,0,40730694285447,[(79, -6412671498930),(31, 5719255280490)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3956484394860,0,33242767456078,[(79, 5551497672),(47, 5719255280490)],[111,127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5025262978015,0,40724217538163,[(111, -7481450082085),(95, 6476747284),(63, 6672464493905)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1475322927458,0,12324697133707,[(63, 31522044847804)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,522113714043,0,4699023426387,[(191, 7625673707320),(127, 36025194111776)],[255,511]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨19,5378107319879,0,44134570087463,[(21, 2088454856172)],[277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,5377182070267,0,44129943839403,[(277, 4626248060),(23, 2610568570215)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5457283726999,0,44610553779795,[(279, -480609940392),(31, 3132682284258)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5456358477387,0,44604077032511,[(287, 6476747284),(63, 3654795998301)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4504074513584,0,40535745372644,[(287, 6672464493905),(95, 3654795998301)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,4503149263972,0,40528343375748,[(351, 7401996896),(319, 7625673707320),(127, 4176909712344)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,953209213415,0,8578882920735,[(319, 36025194111776),(191, 4176909712344)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 8578882920735),(383, 40528343375748),(255, 4699023426387)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,277,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(26, 188, 329682279857913),(25, 42, -345264088634668),(24, 94, -3432610443661297),(23, 28, -1032636764946657),(22, 28, -1201191026539788),(21, 14, -599884983911298),(20, 5, -211353538471947),(19, 1, -42050462414334),(18, 52, -306769766009428),(17, 14, -211255233197424),(16, 38, -1571231340961972),(15, 10, -360024728524845),(14, 14, -577333427926243),(13, 5, -182420831660290),(12, 14, -652563861066680),(11, 5, -206227930755365),(10, 9, -414322536295713),(9, 4, -179749976586533),(8, 1, -44138917270506),(7, 5, -206251061995665),(6, 2, -81859611544410),(5, 3, -122789417316615),(4, 1, -40932581521041),(3, 2, -81865163042082),(2, 1, -40934432020265),(1, 1, -40934432020265),(0, 1, -40935357269877)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[2]⟩,⟨255,2,[1]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07156

namespace NOTTKernel.R07156
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,21],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07156
