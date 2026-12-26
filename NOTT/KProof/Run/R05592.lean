import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091391433623,[],[[4094376219140000,7,4,5],[47080645634640000,7,5,6],[25402848203660000000,1,7],[2179203672301000000000,5,6,7],[174433251157000,13,3,5,6],[114239292030000000,1,0],[114239292030000000,1,1],[114239292030000000,1,2],[114239292030000000,1,3],[114239292030000000,1,4],[114239292030000000,1,5],[114239292030000000,1,6]]⟩
def wire : List Int := (([8,2,-22262764284827,31,0,0,0,2620252324785,0,0,1,1,0,2608828395582,0,1,0,11423929203,2,1,1,5958221515132,0,1,0,-3337969190347,3,2,1,5946797585929,0,2,2,22847858406,1,-6675938380694,5,2,1,2597404466379,0,1,1,22847858406,7,3,1,6037139377653] ++ ([0,2,5,-10319204733822,3,-271025375172,9,2,1,2422971215222,0,1,1,371714360720,11,3,1,5760940405569,0,2,9,-10013907571041,3,557571541080,13,3,1,2411547286019,0,2,9,34271787609,5,557571541080,15,4,1,5851282197293,0,3,13,-13758939645096,11,-361367166896,7,743428721440,23,4] ++ [1,5514512105610,0,1,7,2090509088172,31,5,1,5328654925250,0,2,23,929285901800,15,2613136360215,39,4,1,731332310809,0,1,7,21223228267376,47,5,1,545475130449,0,2,39,929285901800,15,26529035334220,55,5,1,208705038766,0,2,39,2613136360215,23,26529035334220,63,6,1,22847858406])) ++ (([0,3,55,1115143082160,47,3135763632258,31,31834842401064,66,2,1,6296454804791,0,1,2,-676466579318,67,3,1,6285030875588,0,2,66,34271787609,3,-1014699868977,71,4,1,6375372667312,0,2,67,-361367166896,7,-1352933158636,75,4,1,6099173695228,0,2,67,743428721440,11,-1352933158636,79,5] ++ [1,6189515486952,0,3,75,-451708958620,71,929285901800,15,-1691166448295,87,5,1,5852745395269,0,2,71,2613136360215,23,-1691166448295,95,6,1,5666888214909,0,3,87,1115143082160,79,3135763632258,31,-2029399737954,103,5,1,1069565600468,0,2,71,26529035334220,39,-1691166448295,111,6,1,883708420108,0,3]) ++ ([103,1115143082160,79,31834842401064,47,-2029399737954,119,6,1,546938328425,0,3,103,3135763632258,87,31834842401064,55,-2029399737954,127,7,1,361081148065,0,4,119,1301000262520,111,3658390904301,95,37140649467908,63,-2367633027613,215,6,1,5491664247204,0,1,87,2166486888390,223,7,1,5305807066844,0,2,215,1301000262520] ++ [95,2527568036455,247,7,1,185857180360,0,2,215,37140649467908,119,2527568036455,255,8,1,0,0,3,247,1486857442880,223,42446456534752,127,2888649184520])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255],31,255,-22262764284827,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2620252324785,0,15187590920445,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2608828395582,0,15176166991242,[(0, 11423929203)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,5958221515132,0,25224346349892,[(0, -3337969190347)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5946797585929,0,25201498491486,[(2, 22847858406),(1, -6675938380694)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2597404466379,0,15153319132836,[(1, 22847858406)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6037139377653,0,25472523866658,[(5, -10319204733822),(3, -271025375172)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2422971215222,0,16461147265898,[(1, 371714360720)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5760940405569,0,29824447956489,[(9, -10013907571041),(3, 557571541080)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2411547286019,0,16426875478289,[(9, 34271787609),(5, 557571541080)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5851282197293,0,30185815123385,[(13, -13758939645096),(11, -361367166896),(7, 743428721440)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5514512105610,0,28165194573287,[(7, 2090509088172)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5328654925250,0,32355858557971,[(23, 929285901800),(15, 2613136360215)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,731332310809,0,4249295599282,[(7, 21223228267376)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,545475130449,0,3656779789165,[(39, 929285901800),(15, 26529035334220)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,208705038766,0,1636159239067,[(39, 2613136360215),(23, 26529035334220)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,22847858406,0,521016156907,[(55, 1115143082160),(47, 3135763632258),(31, 31834842401064)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,6296454804791,0,33352129066526,[(2, -676466579318)],[66,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨17,6285030875588,0,33317857278917,[(66, 34271787609),(3, -1014699868977)],[67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,6375372667312,0,33679224445813,[(67, -361367166896),(7, -1352933158636)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6099173695228,0,37930173531265,[(67, 743428721440),(11, -1352933158636)],[75,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,6189515486952,0,38381882489885,[(75, -451708958620),(71, 929285901800),(15, -1691166448295)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5852745395269,0,35849267880399,[(71, 2613136360215),(23, -1691166448295)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5666888214909,0,40029298652428,[(87, 1115143082160),(79, 3135763632258),(31, -2029399737954)],[95,127,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1069565600468,0,7150189111593,[(71, 26529035334220),(39, -1691166448295)],[103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,883708420108,0,6547040088821,[(103, 1115143082160),(79, 31834842401064),(47, -2029399737954)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,546938328425,0,4014425479335,[(103, 3135763632258),(87, 31834842401064),(55, -2029399737954)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,361081148065,0,2888649184520,[(119, 1301000262520),(111, 3658390904301),(95, 37140649467908),(63, -2367633027613)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨27,5491664247204,0,38627506910788,[(87, 2166486888390)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,5305807066844,0,42446456534752,[(215, 1301000262520),(95, 2527568036455)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨29,185857180360,0,1486857442880,[(215, 37140649467908),(119, 2527568036455)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,0,0,0,[(247, 1486857442880),(223, 42446456534752),(127, 2888649184520)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(30, 214, 1907698748801104),(29, 33, 161356254048813),(28, 49, -1208960521269733),(27, 9, -226734989927028),(26, 132, 445058657847496),(25, 24, -6836234110251),(24, 40, -71436779076171),(23, 9, -45339820540896),(22, 40, -1095037255163585),(21, 9, -246233371922538),(20, 20, -598835173063985),(19, 6, -169889560506382),(18, 6, -175515305668989),(17, 3, -82777492357923),(16, 1, -26277200054492),(15, 28, 21477029781827),(14, 6, -17822097518991),(13, 11, -51671524114516),(12, 3, -23925227532342),(11, 11, -300396873444168),(10, 3, -81323385069954),(9, 8, -242766436961334),(8, 2, -43516275163433),(7, 3, -85283554836871),(6, 1, -21879625994904),(5, 3, -87594912334470),(4, 1, -22228492497218),(3, 2, -54505164353086),(2, 1, -25600733475174),(1, 1, -22251340355624),(0, 1, -22262764284827)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,13,[]⟩,⟨47,1,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05592

namespace NOTTKernel.R05592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05592
