import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035983068020,[],[[177618914751300000,4,6,7],[41119054262430000,7,7,8],[205595271312150000000,26,8,20,177],[39981186690000000,1,0],[39981186690000000,1,1],[39981186690000000,1,2],[39981186690000000,1,3],[39981186690000000,1,4],[39981186690000000,1,5],[39981186690000000,1,6],[39981186690000000,1,7],[39981186690000000,1,8]]⟩
def wire : List Int := (([9,1,-33702064192394,30,0,0,0,4147888494262,0,0,1,1,1,4143890375593,0,1,0,3998118669,2,1,1,4143890375593,0,1,0,3998118669,3,2,1,4139892256924,0,2,2,7996237338,1,7996237338,5,2,1,4139892256924,0,1,1,7996237338,7,3,1,4135894138255] ++ ([0,2,5,11994356007,3,11994356007,11,3,1,5157908231948,0,1,3,-3054047925072,15,4,1,5153910113279,0,2,11,15992474676,7,-4072063900096,21,3,1,4265200708194,0,1,5,-375925353810,23,4,1,4261202589525,0,2,21,15992474676,7,-501233805080,31,5,1,5279218564549,0,2] ++ [23,-5090079875120,15,-626542256350,47,5,1,5279218564549,0,1,15,-626542256350,63,6,1,5404527015819,0,2,47,-751850707620,31,-751850707620,85,4,1,2355706872074,0,1,21,7637975344480,87,5,1,2351708753405,0,2,85,19990593345,23,9547469180600,95,6,1,3369724728429,0,2,87,-6108095850144])) ++ (([31,11456963016720,127,7,1,3495033179699,0,2,95,-877159158890,63,13366456852840,175,6,1,1788183503519,0,1,47,20946210366180,191,7,1,1913491954789,0,2,175,-877159158890,63,24437245427210,255,8,1,3998118669,0,2,191,15275950688960,127,27928280488240,267,4,1,5153910113279,0,1,11,15992474676] ++ [271,5,1,5149911994610,0,2,267,19990593345,15,19990593345,287,6,1,5275220445880,0,2,271,-751850707620,31,23988712014,303,6,1,5275220445880,0,2,271,-751850707620,47,23988712014,319,7,1,5400528897150,0,3,303,-877159158890,287,-877159158890,63,27986830683,351,7,1,3365726609760,0,2]) ++ ([287,13366456852840,95,27986830683,383,8,1,3491035061030,0,3,351,-1002467610160,319,15275950688960,127,31984949352,431,7,1,1784185384850,0,2,303,24437245427210,175,27986830683,447,8,1,1909493836120,0,3,431,-1002467610160,319,27928280488240,191,31984949352,511,9,1,0,0,3,447,17185444525080,383,31419315549270] ++ [255,35983068021])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511],30,511,-33702064192394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4147888494262,0,28273043487249,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4143890375593,0,28269045368580,[(0, 3998118669)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] [⟨2,4143890375593,0,30045234516092,[(0, 3998118669)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4139892256924,0,30037238278754,[(2, 7996237338),(1, 7996237338)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4139892256924,0,28261049131242,[(1, 7996237338)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4135894138255,0,30025243922747,[(5, 11994356007),(3, 11994356007)],[7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5157908231948,0,34770435182597,[(3, -3054047925072)],[11,15,31,47,63,95,127,175,191,255,267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5153910113279,0,34754442707921,[(11, 15992474676),(7, -4072063900096)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4265200708194,0,28636974485052,[(5, -375925353810)],[21,23,31,63,85,87,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4261202589525,0,30526477727827,[(21, 15992474676),(7, -501233805080)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5279218564549,0,38544067414091,[(23, -5090079875120),(15, -626542256350)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5279218564549,0,35380984964271,[(15, -626542256350)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5404527015819,0,39749179184191,[(47, -751850707620),(31, -751850707620)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,2355706872074,0,20998999140572,[(21, 7637975344480)],[85,87,95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,2351708753405,0,20979008547227,[(85, 19990593345),(23, 9547469180600)],[87,95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3369724728429,0,27087104397371,[(87, -6108095850144),(31, 11456963016720)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,3495033179699,0,27964263556261,[(95, -877159158890),(63, 13366456852840)],[127,255,383,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1788183503519,0,14434774598091,[(47, 20946210366180)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1913491954789,0,15311933756981,[(175, -877159158890),(63, 24437245427210)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3998118669,0,35983068021,[(191, 15275950688960),(127, 27928280488240)],[255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,5153910113279,0,39888362227855,[(11, 15992474676)],[267,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5149911994610,0,39868371634510,[(267, 19990593345),(15, 19990593345)],[271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,5275220445880,0,43783304791950,[(271, -751850707620),(31, 23988712014)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5275220445880,0,40620222342130,[(271, -751850707620),(47, 23988712014)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5400528897150,0,45113725013320,[(303, -877159158890),(287, -877159158890),(63, 27986830683)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,3365726609760,0,30416847939110,[(287, 13366456852840),(95, 27986830683)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3491035061030,0,31419315549270,[(351, -1002467610160),(319, 15275950688960),(127, 31984949352)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,1784185384850,0,16182976914920,[(303, 24437245427210),(175, 27986830683)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1909493836120,0,17185444525080,[(431, -1002467610160),(319, 27928280488240),(191, 31984949352)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 17185444525080),(383, 31419315549270),(255, 35983068021)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,267,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(29, 225, 873867486974943),(28, 78, -1022883497258473),(27, 17, -246726825411068),(26, 100, -2593721479127381),(25, 30, -796624071745720),(24, 42, -1638184609066550),(23, 12, -455005376525159),(22, 16, -611857671749484),(21, 7, -260022985135145),(20, 2, -73456250573566),(19, 47, 6385031280570),(18, 19, -294525607951903),(17, 5, -85108328165844),(16, 28, -771324277528487),(15, 14, -399021525271238),(14, 5, -124806083101873),(13, 1, -26428019845717),(12, 14, -547152919972549),(11, 5, -189839379996744),(10, 9, -346787630069125),(9, 4, -136587930571901),(8, 1, -34065995190197),(7, 5, -186706668714994),(6, 2, -73488235522918),(5, 3, -101034226441140),(4, 1, -33690069836387),(3, 2, -67380139672774),(2, 1, -33698066073725),(1, 1, -33698066073725),(0, 1, -33702064192394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07186

namespace NOTTKernel.R07186
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07186
