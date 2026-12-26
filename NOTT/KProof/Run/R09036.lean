import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015793240851,[],[[32373983636320000,7,5,6],[338130081818400000,4,6,7],[90174284450000000000,5,4,7],[32928813382730000000,1,8],[17548045390000000,1,0],[17548045390000000,1,1],[17548045390000000,1,2],[17548045390000000,1,3],[17548045390000000,1,4],[17548045390000000,1,5],[17548045390000000,1,6],[17548045390000000,1,7]]⟩
def wire : List Int := (([9,7,-31802988758277,29,0,0,0,3306919774582,0,0,1,1,0,3305164970043,0,1,0,1754804539,2,1,0,3305164970043,0,1,0,1754804539,3,2,1,3303410165504,0,2,2,3509609078,1,3509609078,5,2,1,4444398512799,0,1,1,-2278467085512,7,3,1,4442643708260] ++ ([0,2,5,5264413617,3,-3417700628268,11,3,1,3301655360965,0,1,3,5264413617,15,4,1,4440888903721,0,2,11,-4556934171024,7,7019218156,21,3,1,4262295139360,0,1,5,546310120317,23,4,1,4506699034385,0,2,21,-977615580100,7,-256221304500,31,5,1,4504944229846,0,2] ++ [23,8774022695,15,-320276630625,47,5,1,397080372270,0,1,15,20219042657255,63,6,1,461135698395,0,2,47,-384331956750,31,24262851188706,69,3,1,4052582554145,0,1,5,1175447875962,71,4,1,4050827749606,0,2,69,7019218156,7,1567263834616,79,5,1,4049072945067,0,2,71,8774022695])) ++ ([15,1959079793270,85,4,1,3870479180706,0,2,69,728413493756,21,1567263834616,87,5,1,4114883075731,0,3,85,-1222019475125,71,-320276630625,23,1959079793270,95,6,1,4113128271192,0,3,87,10528827234,79,-384331956750,31,2350895751924,111,6,1,5264413616,0,2,79,24262851188706,47,2350895751924,127,7] ++ ([1,69319739741,0,3,111,-448387282875,95,28306659720157,63,2742711710578,151,5,1,7730260632917,0,1,23,-16117807992660,159,6,1,7728505828378,0,2,151,10528827234,31,-19341369591192,191,7,1,3684697296927,0,2,159,28306659720157,63,-22564931189724,215,6,1,7338444674263,0,2,151,2350895751924,87,-19341369591192] ++ [223,7,1,7336689869724,0,3,215,12283631773,159,2742711710578,95,-22564931189724,255,8,1,3292881338273,0,3,223,32350468251608,191,3134527669232,127,-25788492788256,447,8,1,391815958654,0,1,191,26343050706184,511,9,1,0,0,2,447,3526343627886,255,29635932044457])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,447,511],29,511,-31802988758277,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3306919774582,0,21422585038715,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,447,511]⟩] (HAppend.hAppend [⟨1,3305164970043,0,21420830234176,[(0, 1754804539)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,447,511]⟩] [⟨2,3305164970043,0,21420830234176,[(0, 1754804539)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩])) (HAppend.hAppend [⟨3,3303410165504,0,21417320625098,[(2, 3509609078),(1, 3509609078)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4444398512799,0,25981274014278,[(1, -2278467085512)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4442643708260,0,25976009600661,[(5, 5264413617),(3, -3417700628268)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3301655360965,0,21412056211481,[(3, 5264413617)],[11,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4440888903721,0,25968990382505,[(11, -4556934171024),(7, 7019218156)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4262295139360,0,29884160598080,[(5, 546310120317)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4506699034385,0,30861776178180,[(21, -977615580100),(7, -256221304500)],[23,31,63,87,95,127,151,159,191,215,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4504944229846,0,30853002155485,[(23, 8774022695),(15, -320276630625)],[31,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,397080372270,0,5749947725250,[(15, 20219042657255)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,461135698395,0,6590150966779,[(47, -384331956750),(31, 24262851188706)],[63,127,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4052582554145,0,27677696402883,[(5, 1175447875962)],[69,71,79,85,87,95,111,127,215,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,4050827749606,0,27670677184727,[(69, 7019218156),(7, 1567263834616)],[71,79,87,95,111,127,215,223,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4049072945067,0,27661903162032,[(71, 8774022695),(15, 1959079793270)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3870479180706,0,30942608328467,[(69, 728413493756),(21, 1567263834616)],[85,87,95,127,215,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4114883075731,0,32164627803592,[(85, -1222019475125),(71, -320276630625),(23, 1959079793270)],[87,95,127,215,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4113128271192,0,32154098976358,[(87, 10528827234),(79, -384331956750),(31, 2350895751924)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5264413616,0,3399051973326,[(79, 24262851188706),(47, 2350895751924)],[111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,69319739741,0,3847439256201,[(111, -448387282875),(95, 28306659720157),(63, 2742711710578)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,7730260632917,0,58186582881461,[(23, -16117807992660)],[151,159,191,215,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,7728505828378,0,58176054054227,[(151, 10528827234),(31, -19341369591192)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3684697296927,0,29869394334070,[(159, 28306659720157),(63, -22564931189724)],[191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨24,7338444674263,0,61998683927838,[(151, 2350895751924),(87, -19341369591192)],[215,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,7336689869724,0,61986400296065,[(215, 12283631773),(159, 2742711710578),(95, -22564931189724)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3292881338273,0,29635932044457,[(223, 32350468251608),(191, 3134527669232),(127, -25788492788256)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨27,391815958654,0,3526343627886,[(191, 26343050706184)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 3526343627886),(255, 29635932044457)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,447]⟩
def initial : Sparse.Cells := [(28, 165, 290456787494754),(27, 27, -111658816448901),(26, 138, -3782854296144333),(25, 55, -2946893921138840),(24, 14, -720782780909200),(23, 27, -822921185515869),(22, 13, -696820661133976),(21, 4, -204256188954662),(20, 56, -432791594254992),(19, 14, -146020915453704),(18, 28, -933299628865728),(17, 10, -332516479050314),(16, 2, -64141966753849),(15, 9, -300053251076798),(14, 4, -132700729012773),(13, 1, -32904253163288),(12, 14, -178178064087798),(11, 5, -76087803834880),(10, 9, -318534261167522),(9, 4, -139784956984022),(8, 1, -33533390918933),(7, 5, -177183017121155),(6, 2, -63584919862086),(5, 3, -104505286571489),(4, 1, -34079701039250),(3, 2, -63595448689320),(2, 1, -31801233953738),(1, 1, -31801233953738),(0, 1, -31802988758277)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩]
def batchB001 : List Choice := [⟨5,32,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,42,[]⟩,⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨47,23,[22]⟩,⟨63,4,[]⟩,⟨69,10,[]⟩,⟨71,8,[]⟩,⟨79,6,[]⟩,⟨85,4,[]⟩,⟨87,3,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨447,1,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R09036

namespace NOTTKernel.R09036
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09036
