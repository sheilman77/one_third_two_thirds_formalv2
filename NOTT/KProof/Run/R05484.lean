import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,9,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053882708368,[],[[220765833832200000,4,1,2],[21753268681430000,7,4,5],[855333766858000000000,5,5,7],[1720843962696000,12,4,6],[3040837063981000000,27,8688],[67353385460000000,1,0],[67353385460000000,1,1],[67353385460000000,1,2],[67353385460000000,1,3],[67353385460000000,1,4],[67353385460000000,1,5],[67353385460000000,1,6],[67353385460000000,1,7]]⟩
def wire : List Int := (([8,6,-22803012947568,27,0,0,0,3255437299376,-18245022383886,0,1,1,0,3409419487860,-18245022383886,1,0,-153982188484,2,1,1,880326095479,0,1,0,2375111203897,3,2,1,1034308283963,0,2,2,-307964376968,1,4750222407794,5,2,1,6845636220542,-18245022383886,1,1,-6872433465364,7,3,1,4470525016645] ++ ([0,2,5,7125333611691,3,-10308650198046,9,2,1,3402684149314,-18245022383886,1,1,13470677092,11,3,1,1027572945417,0,2,9,7125333611691,3,20206015638,13,3,1,6838900881996,-18245022383886,2,9,-10308650198046,5,20206015638,15,4,1,4463789678099,0,3,13,9500444815588,11,-13744866930728,7,26941354184,23,4] ++ [1,26941354184,0,1,7,17774334649844,31,5,1,20206015638,0,2,23,33676692730,15,22217918312305,37,3,1,7303560216423,-18245022383886,1,5,-1373771987643,39,4,1,4928449012526,0,2,37,9500444815588,7,-1831695983524,45,4,1,7296824877877,-18245022383886,2,37,26941354184,13,-1831695983524,47,5,1,4921713673980])) ++ ([0,3,45,11875556019485,39,33676692730,15,-2289619979405,55,5,1,484865350065,0,2,39,22217918312305,23,-2289619979405,63,6,1,478130011519,0,3,55,40412031276,47,26661501974766,31,-2747543975286,73,3,1,5116792773464,-18245022383886,1,9,-5142325872450,75,4,1,2741681569567,0,2,73,9500444815588,11,-6856434496600] ++ ([77,4,1,8553009506146,-18245022383886,2,73,-13744866930728,13,-6856434496600,79,5,1,6177898302249,0,3,77,11875556019485,75,-17181083663410,15,-8570543120750,95,6,1,1734314639788,0,2,79,26661501974766,31,-10284651744900,109,5,1,9010933502027,-18245022383886,2,77,-2289619979405,45,-8570543120750,111,6,1,6635822298130,0,3] ++ [109,14250667223382,79,-2747543975286,47,-10284651744900,127,7,1,2192238635669,0,3,111,31105085637227,95,-3205467971167,63,-11998760369050,255,8,1,0,0,1,127,17537909085352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,255],27,255,-22803012947568,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3255437299376,-18245022383886,12358112712473,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,255]⟩] (HAppend.hAppend [⟨1,3409419487860,-18245022383886,15041188293338,[(0, -153982188484)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127,255]⟩] [⟨2,880326095479,0,9983001508576,[(0, 2375111203897)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,1034308283963,0,10290965885544,[(2, -307964376968),(1, 4750222407794)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6845636220542,-18245022383886,27724949695281,[(1, -6872433465364)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4470525016645,0,20599616083590,[(5, 7125333611691),(3, -10308650198046)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3402684149314,-18245022383886,18389989734284,[(1, 13470677092)],[9,11,13,15,31,45,47,63,73,75,77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1027572945417,0,11264656122593,[(9, 7125333611691),(3, 20206015638)],[11,15,31,47,63,75,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6838900881996,-18245022383886,34509967868909,[(9, -10308650198046),(5, 20206015638)],[13,15,31,45,47,63,77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4463789678099,0,25009523053321,[(13, 9500444815588),(11, -13744866930728),(7, 26941354184)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,26941354184,0,2825281433746,[(7, 17774334649844)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,20206015638,0,2791604741016,[(23, 33676692730),(15, 22217918312305)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7303560216423,-18245022383886,37297923875471,[(5, -1373771987643)],[37,39,45,47,55,63,109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,4928449012526,0,27797479059883,[(37, 9500444815588),(7, -1831695983524)],[39,47,55,63,111,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7296824877877,-18245022383886,44076206710553,[(37, 26941354184),(13, -1831695983524)],[45,47,63,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4921713673980,0,32200650691068,[(45, 11875556019485),(39, 33676692730),(15, -2289619979405)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,484865350065,0,5579560747578,[(39, 22217918312305),(23, -2289619979405)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,478130011519,0,5539148716302,[(55, 40412031276),(47, 26661501974766),(31, -2747543975286)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,5116792773464,-18245022383886,33313304241129,[(9, -5142325872450)],[73,75,77,79,95,109,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,2741681569567,0,23812859425541,[(73, 9500444815588),(11, -6856434496600)],[75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,8553009506146,-18245022383886,52869499108436,[(73, -13744866930728),(13, -6856434496600)],[77,79,95,109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,6177898302249,0,40993943088951,[(77, 11875556019485),(75, -17181083663410),(15, -8570543120750)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1734314639788,0,14332441114185,[(79, 26661501974766),(31, -10284651744900)],[95,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,9010933502027,-18245022383886,62893661945961,[(77, -2289619979405),(45, -8570543120750)],[109,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,6635822298130,0,48642994722579,[(109, 14250667223382),(79, -2747543975286),(47, -10284651744900)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2192238635669,0,17537909085352,[(111, 31105085637227),(95, -3205467971167),(63, -11998760369050)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 17537909085352)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,73,75,77,79,95,109,111,127]⟩
def initial : Sparse.Cells := [(26, 95, 504384437380296),(25, 95, -1161716925728144),(24, 36, -1307523559326628),(23, 6, -358556655546610),(22, 26, -322844887492469),(21, 15, -536340857970663),(20, 3, -173340050649780),(19, 4, -93875126670512),(18, 1, -46330872715296),(17, 33, -171830302420227),(16, 7, -56400094932934),(15, 15, -412117247650173),(14, 3, -152636115596365),(13, 4, -109461877958757),(12, 1, -49448222972945),(11, 11, -73295389949396),(10, 3, -28941030285182),(9, 8, -222198736240844),(8, 2, -99551442010556),(7, 3, -54720417664890),(6, 1, -41188546842846),(5, 3, -82264034234714),(4, 1, -48074450985302),(3, 2, -38942638848897),(2, 1, -20427901743671),(1, 1, -41202017519938),(0, 1, -41048035331454)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,44,[]⟩,⟨3,30,[]⟩]
def batchB002 : List Choice := [⟨5,30,[]⟩,⟨7,14,[]⟩,⟨9,20,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨23,18,[]⟩,⟨31,4,[]⟩,⟨37,1,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R05484

namespace NOTTKernel.R05484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,9,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05484
