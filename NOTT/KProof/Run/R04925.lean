import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007103230113,[],[[116119918832800000,3,3,4,3],[44149124902080000,7,4,5],[98637350210000000,1,6],[29709893036440000000,1,7],[1444811090328000000000,5,5,7],[8879037640000000,1,0],[8879037640000000,1,1],[8879037640000000,1,2],[8879037640000000,1,3],[8879037640000000,1,4],[8879037640000000,1,5]]⟩
def wire : List Int := (([8,2,-25933198332971,25,0,0,0,2986180461247,0,0,1,1,0,3093284081998,0,1,0,-107103620751,2,1,1,2985292557483,0,1,0,887903764,3,2,1,5634533768004,0,2,2,-5298482421042,1,-5082499372012,5,2,1,3092396178234,0,1,1,1775807528,7,3,1,5633645864240] ++ ([0,2,5,-7623749058018,3,2663711292,9,2,1,1823205465392,0,1,1,2540157233212,11,3,1,4364455151398,0,2,9,-7623749058018,3,3810235849818,13,3,1,1822317561628,0,2,9,2663711292,5,3810235849818,15,4,1,4363567247634,0,3,13,-10164998744024,11,3551615056,7,5080314466424,23,4] ++ [1,1281718159155,0,1,7,17407710820340,31,5,1,11639542549,0,2,23,6350393083030,15,21759638525425,35,3,1,7158936173792,0,1,3,-4573207217364,39,4,1,7158048270028,0,2,35,3551615056,7,-6097609623152,43,4,1,5888857557186,0,2,35,5080314466424,11,-6097609623152,47,5,1,5887969653422])) ++ ([0,3,43,4439518820,39,6350393083030,15,-7622012028940,55,5,1,2806120564943,0,2,39,21759638525425,23,-7622012028940,63,6,1,1536041948337,0,3,55,7620471699636,47,26111566230510,31,-9146414434728,87,5,1,1271854424134,0,1,23,49318675105,95,6,1,1775807528,0,2,87,7620471699636,31,59182410126] ++ ([119,6,1,2796256829922,0,2,87,-9146414434728,55,59182410126,127,7,1,1526178213316,0,3,119,8890550316242,95,-10670816840516,63,69046145147,175,6,1,4361791440106,0,1,47,9157069279896,191,7,1,9863735021,0,2,175,30463493935595,63,10683247493212,255,8,1,0,0,2,191,78909880168] ++ [127,12209425706528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255],25,255,-25933198332971,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2986180461247,0,15628148381292,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,3093284081998,0,15735252002043,[(0, -107103620751)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,2985292557483,0,20060076469758,[(0, 887903764)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,5634533768004,0,25358558890800,[(2, -5298482421042),(1, -5082499372012)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3092396178234,0,17002666907357,[(1, 1775807528)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5633645864240,0,25355895179508,[(5, -7623749058018),(3, 2663711292)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1823205465392,0,13195094768831,[(1, 2540157233212)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4364455151398,0,23360981416619,[(9, -7623749058018),(3, 3810235849818)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1822317561628,0,13192431057539,[(9, 2663711292),(5, 3810235849818)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4363567247634,0,23357429801563,[(13, -10164998744024),(11, 3551615056),(7, 5080314466424)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1281718159155,0,7948184359168,[(7, 17407710820340)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,11639542549,0,1597791276138,[(23, 6350393083030),(15, 21759638525425)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,7158936173792,0,40145819213497,[(3, -4573207217364)],[35,39,43,47,55,63,119,127,175,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,7158048270028,0,40142267598441,[(35, 3551615056),(7, -6097609623152)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,5888857557186,0,36878163122710,[(35, 5080314466424),(11, -6097609623152)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5887969653422,0,36873723603890,[(43, 4439518820),(39, 6350393083030),(15, -7622012028940)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2806120564943,0,18382629073016,[(39, 21759638525425),(23, -7622012028940)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1536041948337,0,10762157373380,[(55, 7620471699636),(47, 26111566230510),(31, -9146414434728)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1271854424134,0,9159080565648,[(23, 49318675105)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,1775807528,0,1538608866012,[(87, 7620471699636),(31, 59182410126)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,2796256829922,0,21099976022770,[(87, -9146414434728),(55, 59182410126)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1526178213316,0,12209425706528,[(119, 8890550316242),(95, -10670816840516),(63, 69046145147)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,4361791440106,0,30542403815763,[(47, 9157069279896)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,9863735021,0,78909880168,[(175, 30463493935595),(63, 10683247493212)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 78909880168),(127, 12209425706528)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(24, 117, 70299973105944),(23, 55, 85510996134565),(22, 18, -448331915955690),(21, 62, -776535460242597),(20, 11, -214256766658404),(19, 14, -103457882666771),(18, 3, -43639453471276),(17, 37, -409780135999299),(16, 8, -143651529163952),(15, 18, -613159162993818),(14, 5, -165489224802194),(13, 5, -185796276207666),(12, 2, -71500008610711),(11, 11, -83330850805789),(10, 3, -43787409496591),(9, 8, -232671728761688),(8, 2, -45725771305594),(7, 3, -85857016254875),(6, 1, -23500144720510),(5, 3, -96010541957611),(4, 1, -26038526146194),(3, 2, -62353594175983),(2, 1, -25932310429207),(1, 1, -26040301953722),(0, 1, -25933198332971)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,21,[]⟩,⟨5,39,[]⟩]
def batchB003 : List Choice := [⟨7,25,[]⟩,⟨9,25,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,23,[12]⟩,⟨31,9,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R04925

namespace NOTTKernel.R04925
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04925
