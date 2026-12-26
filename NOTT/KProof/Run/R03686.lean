import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000001,[],[[21642645260500000,3,1,2,1],[48917867736980000,7,4,5],[30734456194960000000,1,7],[1830841154202000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-27511178323455,27,0,0,0,3181073279587,0,0,1,1,0,3168573279587,0,1,0,12500000000,2,1,1,5978713923695,0,1,0,-2797640644108,3,2,1,5966213923695,0,2,2,25000000000,1,-5595281288216,5,2,1,3372499732192,0,1,1,-407852905210,7,3,1,6170140376300] ++ ([0,2,5,-8392921932324,3,-611779357815,9,2,1,3156073279587,0,1,1,25000000000,11,3,1,5953713923695,0,2,9,-8392921932324,3,37500000000,13,3,1,3359999732192,0,2,9,-611779357815,5,37500000000,15,4,1,6157640376300,0,3,13,-11190562576432,11,-815705810420,7,50000000000,23,4] ++ [1,50000000000,0,1,7,24480561505200,31,5,1,37500000000,0,2,23,62500000000,15,30600701881500,34,2,1,7196318388989,0,1,2,-2435208930588,35,3,1,7183818388989,0,2,34,37500000000,3,-3652813395882,39,4,1,7387744841594,0,2,35,-815705810420,7,-4870417861176,43,4,1,7171318388989])) ++ ([0,2,35,50000000000,11,-4870417861176,47,5,1,7375244841594,0,3,43,-1019632263025,39,62500000000,15,-6088022326470,55,5,1,1267604465294,0,2,39,30600701881500,23,-6088022326470,63,6,1,1255104465294,0,3,55,75000000000,47,36720842257800,31,-7305626791764,75,4,1,5941213923695,0,1,11,50000000000] ++ ([79,5,1,6145140376300,0,2,75,-1019632263025,15,62500000000,95,6,1,25000000000,0,2,79,36720842257800,31,75000000000,107,5,1,7158818388989,0,2,75,-6088022326470,43,62500000000,111,6,1,7362744841594,0,3,107,-1223558715630,79,-7305626791764,47,75000000000,127,7,1,1242604465294,0,3] ++ [111,42840982634100,95,-8523231257058,63,87500000000,239,7,1,6120140376300,0,1,111,8698231257058,255,8,1,0,0,2,239,48961123010400,127,9940835722352])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,239,255],27,255,-27511178323455,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3181073279587,0,17247391132960,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend [⟨1,3168573279587,0,17234891132960,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] [⟨2,5978713923695,0,25448886612679,[(0, -2797640644108)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,5966213923695,0,25423886612679,[(2, 25000000000),(1, -5595281288216)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3372499732192,0,17642744038170,[(1, -407852905210)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6170140376300,0,26035665970494,[(5, -8392921932324),(3, -611779357815)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3156073279587,0,20290964412547,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5953713923695,0,31277600536374,[(9, -8392921932324),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3359999732192,0,20902743770362,[(9, -611779357815),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6157640376300,0,32093306346794,[(13, -11190562576432),(11, -815705810420),(7, 50000000000)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,50000000000,0,1555104465294,[(7, 24480561505200)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,37500000000,0,1492604465294,[(23, 62500000000),(15, 30600701881500)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,7196318388989,0,39925831793432,[(2, -2435208930588)],[34,35,39,43,47,55,63,107,111,127,239,255]⟩] (HAppend.hAppend [⟨13,7183818388989,0,39888331793432,[(34, 37500000000),(3, -3652813395882)],[35,39,43,47,55,63,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7387744841594,0,40704037603852,[(35, -815705810420),(7, -4870417861176)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,7171318388989,0,45729545717127,[(35, 50000000000),(11, -4870417861176)],[43,47,63,107,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,7375244841594,0,46749177980152,[(43, -1019632263025),(39, 62500000000),(15, -6088022326470)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1267604465294,0,10103335722352,[(39, 30600701881500),(23, -6088022326470)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1255104465294,0,10028335722352,[(55, 75000000000),(47, 36720842257800),(31, -7305626791764)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨19,5941213923695,0,37118814460069,[(11, 50000000000)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6145140376300,0,38138446723094,[(75, -1019632263025),(15, 62500000000)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,25000000000,0,1417604465294,[(79, 36720842257800),(31, 75000000000)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,7158818388989,0,51558259640822,[(75, -6088022326470),(43, 62500000000)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,7362744841594,0,52781818356452,[(107, -1223558715630),(79, -7305626791764),(47, 75000000000)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1242604465294,0,9940835722352,[(111, 42840982634100),(95, -8523231257058),(63, 87500000000)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,6120140376300,0,48961123010400,[(111, 8698231257058)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 48961123010400),(127, 9940835722352)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,239]⟩
def initial : Sparse.Cells := [(26, 142, 1384638008914177),(25, 40, -1231674394181195),(24, 102, -356097761000532),(23, 40, -1579603644463515),(22, 9, -333929011502113),(21, 22, -40695803246391),(20, 11, -382281176409013),(19, 3, -99019378835013),(18, 40, -265426530999350),(17, 9, -83468056370453),(16, 20, -773519533402315),(15, 6, -217020565687690),(14, 6, -221349094739790),(13, 3, -103389933269149),(12, 1, -32744027898151),(11, 11, -63168891673178),(10, 3, -27459105940253),(9, 8, -280702900784925),(8, 2, -55954488909935),(7, 3, -99169378835013),(6, 1, -27473678323455),(5, 3, -100900790455853),(4, 1, -27906531228665),(3, 2, -63377778579234),(2, 1, -30308818967563),(1, 1, -27498678323455),(0, 1, -27511178323455)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,13,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R03686

namespace NOTTKernel.R03686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03686
