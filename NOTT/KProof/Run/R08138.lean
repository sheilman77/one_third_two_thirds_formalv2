import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011852633583,[],[[15182664495660000,7,4,5],[194472749816200000,4,5,6],[339320324540500000,4,6,7],[19460444574490000000,1,8],[1199075308705000000000,5,7,8],[13169592870000000,1,0],[13169592870000000,1,1],[13169592870000000,1,2],[13169592870000000,1,3],[13169592870000000,1,4],[13169592870000000,1,5],[13169592870000000,1,6],[13169592870000000,1,7]]⟩
def wire : List Int := (([9,7,-17641027906712,31,0,0,0,1956580131742,0,0,1,1,0,1955263172455,0,1,0,1316959287,2,1,0,1955263172455,0,1,0,1316959287,3,2,1,1953946213168,0,2,2,2633918574,1,2633918574,5,2,1,2472887501074,0,1,1,-1035248657238,7,3,1,2471570541787] ++ ([0,2,5,3950877861,3,-1552872985857,11,3,1,2341230612013,0,1,3,-1161853196535,15,4,1,4304955445603,0,2,11,-7854899334360,7,-7333539615264,21,3,1,575938966182,0,1,5,5690845604676,23,4,1,574622006895,0,2,21,5267837148,7,7587794139568,31,5,1,2408006910711,0,2] ++ [23,-9166924519080,15,9484742674460,37,3,1,1903533331325,0,1,5,1708062509247,39,4,1,1902216372038,0,2,37,5267837148,7,2277416678996,47,5,1,3735601275854,0,2,39,-9166924519080,15,2846770848745,53,4,1,6584796433,0,2,37,7587794139568,21,2277416678996,55,5,1,5267837146,0,3])) ++ (([53,6584796435,39,9484742674460,23,2846770848745,63,6,1,1838652740962,0,3,55,-11000309422896,47,11381691209352,31,3416125018494,75,4,1,502836547352,0,1,11,7353576258644,79,5,1,2466561380942,0,2,75,-9818624167950,15,9191970323305,95,6,1,569612846050,0,2,79,11381691209352,31,11030364387966,111,6] ++ [1,1897207211193,0,2,79,3416125018494,47,11030364387966,127,7,1,258676301,0,3,111,13278639744244,95,3985479188243,63,12868758452627,143,5,1,5051665918046,0,1,15,-3733552362215,159,6,1,3154717383154,0,2,143,11381691209352,31,-4480262834658,175,6,1,4482311748297,0,2,143,3416125018494,47,-4480262834658]) ++ ([191,7,1,2585363213405,0,3,175,13278639744244,159,3985479188243,63,-5226973307101,207,6,1,3213271853385,0,2,143,11030364387966,79,-4480262834658,223,7,1,1316323318493,0,3,207,13278639744244,159,12868758452627,95,-5226973307101,239,7,1,2643917683636,0,3,207,3985479188243,175,12868758452627,111,-5226973307101,255,8] ++ [1,746969148744,0,4,239,15175588279136,223,4554833357992,191,14707152517288,127,-5973683779544,511,9,1,0,0,1,255,6722722338696])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511],31,511,-17641027906712,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1956580131742,0,9558402971039,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend [⟨1,1955263172455,0,9557086011752,[(0, 1316959287)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] [⟨2,1955263172455,0,11501813509913,[(0, 1316959287)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1953946213168,0,11499179591339,[(2, 2633918574),(1, 2633918574)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2472887501074,0,10592334668990,[(1, -1035248657238)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2471570541787,0,13052052577196,[(5, 3950877861),(3, -1552872985857)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2341230612013,0,13651161047441,[(3, -1161853196535)],[11,15,31,47,63,75,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4304955445603,0,25249624809821,[(11, -7854899334360),(7, -7333539615264)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,575938966182,0,4901489064314,[(5, 5690845604676)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,574622006895,0,5464258437628,[(21, 5267837148),(7, 7587794139568)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2408006910711,0,15764882135361,[(23, -9166924519080),(15, 9484742674460)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,1903533331325,0,10211866524886,[(5, 1708062509247)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1902216372038,0,12102230263343,[(37, 5267837148),(7, 2277416678996)],[39,47,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3735601275854,0,24999488221131,[(39, -9166924519080),(15, 2846770848745)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6584796433,0,2624072385318,[(37, 7587794139568),(21, 2277416678996)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,5267837146,0,2617487588883,[(53, 6584796435),(39, 9484742674460),(23, 2846770848745)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1838652740962,0,13617797011779,[(55, -11000309422896),(47, 11381691209352),(31, 3416125018494)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,502836547352,0,6297584788797,[(11, 7353576258644)],[75,79,95,111,127,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2466561380942,0,16116208956747,[(75, -9818624167950),(15, 9191970323305)],[79,95,111,127,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,569612846050,0,4734517747395,[(79, 11381691209352),(31, 11030364387966)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1897207211193,0,14027678303396,[(79, 3416125018494),(47, 11030364387966)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,258676301,0,749038559152,[(111, 13278639744244),(95, 3985479188243),(63, 12868758452627)],[127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,5051665918046,0,35528005358667,[(15, -3733552362215)],[143,159,175,191,207,223,239,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,3154717383154,0,24146314149315,[(143, 11381691209352),(31, -4480262834658)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4482311748297,0,34708514600228,[(143, 3416125018494),(47, -4480262834658)],[175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2585363213405,0,21429874855984,[(175, 13278639744244),(159, 3985479188243),(63, -5226973307101)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3213271853385,0,24556195440932,[(143, 11030364387966),(79, -4480262834658)],[207,223,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1316323318493,0,11277555696688,[(207, 13278639744244),(159, 12868758452627),(95, -5226973307101)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2643917683636,0,21898310617832,[(207, 3985479188243),(175, 12868758452627),(111, -5226973307101)],[239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,746969148744,0,6722722338696,[(239, 15175588279136),(223, 4554833357992),(191, 14707152517288),(127, -5973683779544)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨30,0,0,0,[(255, 6722722338696)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,143,159,175,191,207,223,239,255]⟩
def initial : Sparse.Cells := [(30, 200, 260243385680270),(29, 200, -1084301082058930),(28, 42, -735763924896064),(27, 42, -422451654722316),(26, 12, -256164257809714),(25, 56, -1057068844656064),(24, 14, -396242007483624),(23, 14, -303310401923614),(22, 5, -151026948532577),(21, 60, -162873880739350),(20, 16, -227714455284804),(19, 16, -118851717343078),(18, 7, -128927291374361),(17, 2, -22890707933484),(16, 28, -452858847704816),(15, 10, -85193237069000),(14, 2, -20085800276839),(13, 9, -221973318531595),(12, 4, -67180287977498),(11, 1, -16966897095416),(10, 9, -168869543925875),(9, 4, -47266372500353),(8, 1, -12984113999987),(7, 5, -132359186721502),(6, 2, -37597860450772),(5, 3, -57050908756218),(4, 1, -18674959604663),(3, 2, -35274154057702),(2, 1, -17639710947425),(1, 1, -17639710947425),(0, 1, -17641027906712)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,30,[]⟩]
def batchB001 : List Choice := [⟨5,71,[]⟩,⟨7,20,[]⟩]
def batchB003 : List Choice := [⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,57,[]⟩,⟨23,23,[]⟩]
def batchB007 : List Choice := [⟨31,6,[]⟩,⟨37,23,[]⟩,⟨39,11,[]⟩,⟨47,4,[]⟩,⟨53,20,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩]
def batchB016 : List Choice := [⟨95,4,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB007 batchB016)))⟩
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB007 passB016)))
end NOTTKernel.R08138

namespace NOTTKernel.R08138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08138
