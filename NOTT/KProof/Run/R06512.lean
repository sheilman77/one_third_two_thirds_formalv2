import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005582488698,[],[[29862952786240000,7,2,3],[43538886338000000,3,6,7,6],[31566317159920000,7,7,8],[3421684142004000000,27,9418],[6202765220000000,1,0],[6202765220000000,1,1],[6202765220000000,1,2],[6202765220000000,1,3],[6202765220000000,1,4],[6202765220000000,1,5],[6202765220000000,1,6],[6202765220000000,1,7],[6202765220000000,1,8]]⟩
def wire : List Int := (([9,6,-29364615650753,26,0,0,0,3427266630699,-20530104852024,0,1,1,0,4168890045679,-20530104852024,1,0,-741623414980,2,1,1,3426646354177,0,1,0,620276522,3,2,1,4168269769157,0,2,2,-1483246829960,1,1240553044,5,2,1,439730799032,-20530104852024,1,1,7458318493294,7,3,1,439110522510] ++ ([0,2,5,1860829566,3,11187477739941,9,2,1,7154565047781,-20530104852024,1,1,-5971350004204,11,3,1,7938525584269,0,2,9,-2351881609464,3,-11310767445336,13,3,1,3425405801134,-20530104852024,2,9,11187477739941,5,-8957025006306,15,4,1,4209366337622,0,3,13,-3135842145952,11,14916636986588,7,-15081023260448,23,4] ++ [1,478981410283,0,1,7,-159483551092,31,5,1,4249237225395,0,2,23,-18851279075560,15,-199354438865,63,6,1,4248616948873,0,1,31,3721659132,87,5,1,2481106087,0,1,23,2382501520980,95,6,1,3772736921199,0,2,87,-22621534890672,31,2859001825176,127,7,1,3772116644677,0,2])) ++ ([95,4341935654,63,3335502129372,191,7,1,742173006730,0,1,63,24545107595001,255,8,1,265672702534,0,2,191,3812002433568,127,28051551537144,267,4,1,7672852881735,0,1,11,1062690810136,271,5,1,3943693635088,0,2,267,18645796233235,15,1328363512670,287,6,1,3983564522861,0,2,271,-239225326638] ++ ([31,1594036215204,319,7,1,3982944246339,0,2,287,4341935654,63,1859708917738,351,7,1,3507064218665,0,2,287,3335502129372,95,1859708917738,383,8,1,3506443942143,0,3,351,4962212176,319,3812002433568,127,2125381620272,447,8,1,476500304196,0,2,319,28051551537144,191,2125381620272,511,9,1,0] ++ [0,3,447,4288502737764,383,31557995479287,255,2391054322806])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511],26,511,-29364615650753,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3427266630699,-20530104852024,16766986782700,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,4168890045679,-20530104852024,17508610197680,[(0, -741623414980)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] [⟨2,3426646354177,0,19752661784801,[(0, 620276522)],[2,3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,4168269769157,0,21235908614761,[(2, -1483246829960),(1, 1240553044)],[3,7,11,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,439730799032,-20530104852024,10050291704386,[(1, 7458318493294)],[5,7,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,439110522510,0,10048430874820,[(5, 1860829566),(3, 11187477739941)],[7,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,7154565047781,-20530104852024,38604167165631,[(1, -5971350004204)],[9,11,13,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,7938525584269,0,45469168558230,[(9, -2351881609464),(3, -11310767445336)],[11,15,31,63,95,127,191,255,267,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3425405801134,-20530104852024,27416689425690,[(9, 11187477739941),(5, -8957025006306)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4209366337622,0,30552531571642,[(13, -3135842145952),(11, 14916636986588),(7, -15081023260448)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,478981410283,0,10207914425912,[(7, -159483551092)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4249237225395,0,30751886010507,[(23, -18851279075560),(15, -199354438865)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4248616948873,0,30748164351375,[(31, 3721659132)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2481106087,0,7825412904932,[(23, 2382501520980)],[87,95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3772736921199,0,30446947795604,[(87, -22621534890672),(31, 2859001825176)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,3772116644677,0,30442605859950,[(95, 4341935654),(63, 3335502129372)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,742173006730,0,6203056756374,[(63, 24545107595001)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,265672702534,0,2391054322806,[(191, 3812002433568),(127, 28051551537144)],[255,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,7672852881735,0,50750967117159,[(11, 1062690810136)],[267,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3943693635088,0,32105170883924,[(267, 18645796233235),(15, 1328363512670)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3983564522861,0,32344396210562,[(271, -239225326638),(31, 1594036215204)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,3982944246339,0,32340054274908,[(287, 4341935654),(63, 1859708917738)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3507064218665,0,31562957691463,[(287, 3335502129372),(95, 1859708917738)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3506443942143,0,31557995479287,[(351, 4962212176),(319, 3812002433568),(127, 2125381620272)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,476500304196,0,4288502737764,[(319, 28051551537144),(191, 2125381620272)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 4288502737764),(383, 31557995479287),(255, 2391054322806)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,267,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 174, 346439867401518),(24, 44, -143134548275526),(23, 94, -2611718666579902),(22, 36, -1008061271860666),(21, 33, -995915108959937),(20, 22, -650171408230099),(19, 11, -298737368344529),(18, 3, -118815173856545),(17, 36, -139930568878664),(16, 11, -96299837864333),(15, 25, -786851546212179),(14, 14, -457306835325083),(13, 3, -54554291070207),(12, 11, -366296021409344),(11, 11, -366336959659796),(10, 3, -61701795633147),(9, 8, -246486491289049),(8, 2, -97555266612789),(7, 3, -122003246286953),(6, 1, -56607693921961),(5, 3, -61223344979871),(4, 1, -43178025424463),(3, 2, -60952240716880),(2, 1, -29363995374231),(1, 1, -50636343917757),(0, 1, -49894720502777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,47,[]⟩,⟨3,27,[]⟩]
def batchB002 : List Choice := [⟨5,78,[68,70,71,72,74,75,76,77]⟩]
def batchB003 : List Choice := [⟨7,18,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,8,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨87,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,7,[2,3,4,5,6]⟩,⟨255,5,[1,2,3,4]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB003))
end NOTTKernel.R06512

namespace NOTTKernel.R06512
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06512
