import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057922518213,[],[[49275648735960000,7,5,6],[1513060881660000000,1,7],[28141045444730000000,1,8],[2119896164479000000000,5,6,8],[64358353570000000,1,0],[64358353570000000,1,1],[64358353570000000,1,2],[64358353570000000,1,3],[64358353570000000,1,4],[64358353570000000,1,5],[64358353570000000,1,6]]⟩
def wire : List Int := (([9,7,-29170202380989,32,0,0,0,3010461480137,0,0,1,1,0,3004025644780,0,1,0,6435835357,2,1,0,3004025644780,0,1,0,6435835357,3,2,1,2997589809423,0,2,2,12871670714,1,12871670714,5,2,1,6342232223235,0,1,1,-6676413156910,7,3,1,6335796387878] ++ ([0,2,5,19307506071,3,-10014619735365,11,3,1,2991153974066,0,1,3,19307506071,15,4,1,6329360552521,0,2,11,-13352826313820,7,25743341428,21,3,1,6335796387878,0,1,5,19307506071,23,4,1,6329360552521,0,2,21,25743341428,7,25743341428,31,5,1,6322924717164,0,2] ++ [23,32179176785,15,32179176785,47,5,1,170613594236,0,1,15,30793734791425,63,6,1,164177758879,0,2,47,38615012142,31,36952481749710,69,3,1,7023568932516,0,1,5,-2044010127843,71,4,1,7017133097159,0,2,69,25743341428,7,-2725346837124,79,5,1,7010697261802,0,2,71,32179176785])) ++ (([15,-3406683546405,85,4,1,7017133097159,0,2,69,25743341428,21,-2725346837124,87,5,1,7010697261802,0,3,85,32179176785,71,32179176785,23,-3406683546405,95,6,1,7004261426445,0,3,87,38615012142,79,38615012142,31,-4088020255686,111,6,1,851950303517,0,2,79,36952481749710,47,-4088020255686,127,7] ++ [1,845514468160,0,3,111,45050847499,95,43111228707995,63,-4769356964967,191,7,1,12871670713,0,1,63,1059142617162,255,8,1,694208379994,0,2,191,-5450693674248,127,1210448705328,325,4,1,6329360552522,0,1,69,2776833519976,327,5,1,6322924717165,0,2,325,32179176785,71,3471041899970,335,6]) ++ ([1,6316488881808,0,2,327,38615012142,79,4165250279964,341,5,1,6322924717165,0,2,325,32179176785,85,3471041899970,343,6,1,6316488881808,0,3,341,38615012142,327,38615012142,87,4165250279964,351,7,1,6310053046451,0,3,343,45050847499,335,45050847499,95,4859458659958,367,7,1,157741923523,0,2] ++ [335,43111228707995,111,4859458659958,383,8,1,151306088166,0,3,367,51486682856,351,49269975666280,127,5553667039952,511,9,1,0,0,2,383,1361754793494,255,6247875419946])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,325,327,335,341,343,351,367,383,511],32,511,-29170202380989,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3010461480137,0,19374462864749,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,325,327,335,341,343,351,367,383,511]⟩] (HAppend.hAppend [⟨1,3004025644780,0,19368027029392,[(0, 6435835357)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,325,327,335,341,343,351,367,383,511]⟩] [⟨2,3004025644780,0,19368027029392,[(0, 6435835357)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2997589809423,0,19355155358678,[(2, 12871670714),(1, 12871670714)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6342232223235,0,32733725013926,[(1, -6676413156910)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,325,327,335,341,343,351,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6335796387878,0,32714417507855,[(5, 19307506071),(3, -10014619735365)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,327,335,343,351,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2991153974066,0,19335847852607,[(3, 19307506071)],[11,15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6329360552521,0,32688674166427,[(11, -13352826313820),(7, 25743341428)],[15,31,47,63,79,95,111,127,191,255,335,351,367,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6335796387878,0,38866728630783,[(5, 19307506071)],[21,23,31,63,85,87,95,127,191,255,341,343,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6329360552521,0,38840985289355,[(21, 25743341428),(7, 25743341428)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6322924717164,0,38808806112570,[(23, 32179176785),(15, 32179176785)],[31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,170613594236,0,1894939375002,[(15, 30793734791425)],[47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,164177758879,0,1856324362860,[(47, 38615012142),(31, 36952481749710)],[63,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7023568932516,0,43283104404231,[(5, -2044010127843)],[69,71,79,85,87,95,111,127,255,325,327,335,341,343,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,7017133097159,0,43257361062803,[(69, 25743341428),(7, -2725346837124)],[71,79,87,95,111,127,255,327,335,343,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,7010697261802,0,43225181886018,[(71, 32179176785),(15, -3406683546405)],[79,95,111,127,255,335,351,367,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7017133097159,0,50097444730368,[(69, 25743341428),(21, -2725346837124)],[85,87,95,127,255,341,343,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7010697261802,0,50065265553583,[(85, 32179176785),(71, 32179176785),(23, -3406683546405)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,7004261426445,0,50026650541441,[(87, 38615012142),(79, 38615012142),(31, -4088020255686)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,851950303517,0,6272700136308,[(79, 36952481749710),(47, -4088020255686)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,845514468160,0,6915421833446,[(111, 45050847499),(95, 43111228707995),(63, -4769356964967)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨21,12871670713,0,797181745698,[(63, 1059142617162)],[191,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,694208379994,0,6247875419946,[(191, -5450693674248),(127, 1210448705328)],[255,511]⟩] (List.replicate 69 (default : Site))) (HAppend.hAppend [⟨23,6329360552522,0,44595264373272,[(69, 2776833519976)],[325,327,335,341,343,351,367,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6322924717165,0,44563085196487,[(325, 32179176785),(71, 3471041899970)],[327,335,343,351,367,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6316488881808,0,44524470184345,[(327, 38615012142),(79, 4165250279964)],[335,351,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨26,6322924717165,0,50715396319415,[(325, 32179176785),(85, 3471041899970)],[341,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,6316488881808,0,50676781307273,[(341, 38615012142),(327, 38615012142),(87, 4165250279964)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6310053046451,0,50631730459774,[(343, 45050847499),(335, 45050847499),(95, 4859458659958)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,157741923523,0,1413241476350,[(335, 43111228707995),(111, 4859458659958)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,151306088166,0,1361754793494,[(367, 51486682856),(351, 49269975666280),(127, 5553667039952)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,0,0,0,[(383, 1361754793494),(255, 6247875419946)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,325,327,335,341,343,351,367,383]⟩
def initial : Sparse.Cells := [(31, 214, 1323760976621204),(30, 144, 934694140429332),(29, 28, 42680786047940),(28, 60, -2186884721193720),(27, 18, -643848247223194),(26, 3, -104537758856236),(25, 14, -519831658571062),(24, 5, -181377397951110),(23, 1, -35107356310409),(22, 70, -244377133467484),(21, 14, -46105103767412),(20, 56, -189747445758968),(19, 14, -109077178532340),(18, 28, -1160711284998256),(17, 10, -399894513312624),(16, 2, -76404665522552),(15, 9, -376134588200338),(14, 4, -160186388417366),(13, 1, -37884189830385),(12, 14, -60933100407680),(11, 5, -45074824800962),(10, 9, -348623686414818),(9, 4, -149869800247796),(8, 1, -35820872196471),(7, 5, -199043498758087),(6, 2, -58263174737694),(5, 3, -114151901417037),(4, 1, -35840179702542),(3, 2, -58301789749836),(2, 1, -29163766545632),(1, 1, -29163766545632),(0, 1, -29170202380989)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,3,[]⟩]
def batchB008 : List Choice := [⟨47,37,[1,2]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,1,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨325,0,[]⟩,⟨327,0,[]⟩,⟨335,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09117

namespace NOTTKernel.R09117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09117
