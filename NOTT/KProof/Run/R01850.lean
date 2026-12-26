import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10052409763469,[],[[102498300117400000,4,3,4],[38905475180910000,7,4,5],[22263920728850000000,1,6],[1671642554273000000000,5,5,6],[1193921962644000,13,2,4,5],[74871090670000000,1,0],[74871090670000000,1,1],[74871090670000000,1,2],[74871090670000000,1,3],[74871090670000000,1,4],[74871090670000000,1,5]]⟩
def wire : List Int := (([7,2,-15506984134733,29,0,0,0,2271314727284,0,0,1,1,0,2338446380703,0,1,0,-67131653419,2,1,1,4977084520598,0,1,0,-2705769793314,3,2,1,5044216174017,0,2,2,-134263306838,1,-5411539586628,5,2,1,1137037308992,0,1,1,2402818143422,7,3,1,3842807102306] ++ ([0,2,5,-8117309379942,3,3604227215133,9,2,1,1231357507977,0,1,1,2214177745452,11,3,1,3937127301291,0,2,9,-8117309379942,3,3321266618178,13,3,1,29948436266,0,2,9,3604227215133,5,3321266618178,15,4,1,2735718229580,0,3,13,-10823079173256,11,4805636286844,7,4428355490904,18,2] ++ [1,2256340509152,0,1,2,5441488022892,19,3,1,2323472162571,0,2,18,-201394960257,3,8162232034338,23,4,1,1122063090860,0,2,19,4805636286844,7,10882976045784,27,4,1,1216383289845,0,2,19,4428355490904,11,10882976045784,31,5,1,14974218134,0,3,27,6007045358555,23,5535444363630,15,13603720057230])) ++ (([34,2,1,5516859821076,0,1,2,-1079550600956,35,3,1,5583991474495,0,2,34,-201394960257,3,-1619325901434,39,4,1,4382582402784,0,2,35,4805636286844,7,-2159101201912,43,4,1,4476902601769,0,2,35,4428355490904,11,-2159101201912,47,5,1,3275493530058,0,3,43,6007045358555,39,5535444363630] ++ [15,-2698876502390,50,3,1,2796115809630,0,2,34,8162232034338,18,-1619325901434,51,4,1,2863247463049,0,3,50,-268526613676,35,10882976045784,19,-2159101201912,55,5,1,1661838391338,0,3,51,6007045358555,39,13603720057230,23,-2698876502390,59,5,1,1756158590323,0,3,51,5535444363630,43,13603720057230,27,-2698876502390]) ++ ([63,6,1,554749518612,0,4,59,7208454430266,55,6642533236356,47,16324464068676,31,-3238651802868,103,5,1,3827832884172,0,1,39,2773747593060,111,6,1,2720744011446,0,2,103,6642533236356,47,3328497111672,119,6,1,1107088872726,0,2,103,16324464068676,55,3328497111672,127,7,1,0,0,3] ++ [119,7749622109082,111,19045208080122,63,3883246630284])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127],29,127,-15506984134733,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2271314727284,0,9082188819571,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2338446380703,0,9149320472990,[(0, -67131653419)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,4977084520598,0,16225768540525,[(0, -2705769793314)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5044216174017,0,19147907512228,[(2, -134263306838),(1, -5411539586628)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1137037308992,0,6746502329568,[(1, 2402818143422)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3842807102306,0,17063015236830,[(5, -8117309379942),(3, 3604227215133)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1231357507977,0,7029462926523,[(1, 2214177745452)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3937127301291,0,17534616231755,[(9, -8117309379942),(3, 3321266618178)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,29948436266,0,3425235711390,[(9, 3604227215133),(5, 3321266618178)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2735718229580,0,14248314884646,[(13, -10823079173256),(11, 4805636286844),(7, 4428355490904)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2256340509152,0,10784280517633,[(2, 5441488022892)],[18,19,23,27,31,50,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2323472162571,0,10985675477890,[(18, -201394960257),(3, 8162232034338)],[19,23,27,31,51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1122063090860,0,6180039191046,[(19, 4805636286844),(7, 10882976045784)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1216383289845,0,6651640185971,[(19, 4428355490904),(11, 10882976045784)],[27,31,59,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,14974218134,0,644594827416,[(27, 6007045358555),(23, 5535444363630),(15, 13603720057230)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,5516859821076,0,24426530645857,[(2, -1079550600956)],[34,35,39,43,47,50,51,55,59,63,103,111,119,127]⟩] [⟨16,5583991474495,0,27415801270979,[(34, -201394960257),(3, -1619325901434)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4382582402784,0,24129499923870,[(35, 4805636286844),(7, -2159101201912)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4476902601769,0,24695421117780,[(35, 4428355490904),(11, -2159101201912)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3275493530058,0,20207710698960,[(43, 6007045358555),(39, 5535444363630),(15, -2698876502390)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,2796115809630,0,16264298611519,[(34, 8162232034338),(18, -1619325901434)],[50,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨21,2863247463049,0,16532825225195,[(50, -268526613676),(35, 10882976045784),(19, -2159101201912)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1661838391338,0,10525779866640,[(51, 6007045358555),(39, 13603720057230),(23, -2698876502390)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1756158590323,0,11091701060550,[(51, 5535444363630),(43, 13603720057230),(27, -2698876502390)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,554749518612,0,3883246630284,[(59, 7208454430266),(55, 6642533236356),(47, 16324464068676),(31, -3238651802868)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3827832884172,0,24074086177758,[(39, 2773747593060)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2720744011446,0,19045208080122,[(103, 6642533236356),(47, 3328497111672)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1107088872726,0,7749622109082,[(103, 16324464068676),(55, 3328497111672)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(119, 7749622109082),(111, 19045208080122),(63, 3883246630284)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(28, 132, 614282297317555),(27, 26, -60691695218572),(26, 26, -274899718876387),(25, 6, -90895758292708),(24, 80, -57451603929510),(23, 20, -141858279490160),(22, 20, -134312663571360),(21, 8, -97931986305184),(20, 2, -25520664301254),(19, 20, -290429102235255),(18, 6, -109424647830768),(17, 6, -107538243851068),(16, 3, -62065023901793),(15, 1, -19292304529003),(14, 20, -29587557281335),(13, 6, -44214261592288),(12, 6, -42327857612588),(11, 3, -35980869406401),(10, 1, -12771265905155),(9, 8, -121130136867409),(8, 2, -19605741854119),(7, 3, -54167386795951),(6, 1, -13359938042700),(5, 3, -53412825204071),(4, 1, -13171297644730),(3, 2, -39332672609665),(2, 1, -18212753928047),(1, 1, -15574115788152),(0, 1, -15506984134733)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01850

namespace NOTTKernel.R01850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01850
