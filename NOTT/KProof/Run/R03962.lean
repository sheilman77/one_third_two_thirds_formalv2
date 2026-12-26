import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,119],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023705317440,[],[[123538942980600000,3,3,4,3],[43823052850970000,7,4,5],[24659057926900000000,1,7],[1919362657087000000000,5,5,7],[29631646800000000,1,0],[29631646800000000,1,1],[29631646800000000,1,2],[29631646800000000,1,3],[29631646800000000,1,4],[29631646800000000,1,5],[29631646800000000,1,6]]⟩
def wire : List Int := (([8,2,-21186543190464,25,0,0,0,2486647945448,0,0,1,1,0,2598575997740,0,1,0,-111928052292,2,1,1,5492269416466,0,1,0,-3005621471018,3,2,1,5604197468758,0,2,2,-223856104584,1,-6011242942036,5,2,1,2595612833060,0,1,1,5926329360,7,3,1,5601234304078] ++ ([0,2,5,-9016864413054,3,8889494040,9,2,1,1245332186283,0,1,1,2706487622914,11,3,1,4250953657301,0,2,9,-9016864413054,3,4059731434371,13,3,1,1242369021603,0,2,9,8889494040,5,4059731434371,15,4,1,4247990492621,0,3,13,-12022485884072,11,11852658720,7,5412975245828,23,4] ++ [1,1362133305497,0,1,7,16956403994324,31,5,1,8889494040,0,2,23,6766219057285,15,21195504992905,34,2,1,6032886222709,0,1,2,-1081233612486,35,3,1,6144814275001,0,2,34,-335784156876,3,-1621850418729,39,4,1,6141851110321,0,2,35,11852658720,7,-2162467224972,43,4,1,4791570463544])) ++ ([0,2,35,5412975245828,11,-2162467224972,47,5,1,4788607298864,0,3,43,14815823400,39,6766219057285,15,-2703084031215,55,5,1,1902750111740,0,2,39,21195504992905,23,-2703084031215,63,6,1,549506300283,0,3,55,8119462868742,47,25434605991486,31,-3243700837458,87,5,1,1359170140817,0,1,23,14815823400] ++ ([95,6,1,5926329360,0,2,87,8119462868742,31,17778988080,119,6,1,1899786947060,0,2,87,-3243700837458,55,17778988080,127,7,1,546543135603,0,3,119,9472706680199,95,-3784317643701,63,20742152760,247,7,1,1353243811457,0,1,119,3825801949221,255,8,1,0,0,2,247,10825950491656] ++ [127,4372345084824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,247,255],25,255,-21186543190464,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2486647945448,0,12382274602698,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,247,255]⟩] [⟨1,2598575997740,0,12494202654990,[(0, -111928052292)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,5492269416466,0,24113462870268,[(0, -3005621471018)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,5604197468758,0,24337318974852,[(2, -223856104584),(1, -6011242942036)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2595612833060,0,13838556972407,[(1, 5926329360)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5601234304078,0,24328429480812,[(5, -9016864413054),(3, 8889494040)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1245332186283,0,9787715032076,[(1, 2706487622914)],[9,11,13,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4250953657301,0,21813164080828,[(9, -9016864413054),(3, 4059731434371)],[11,15,31,43,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1242369021603,0,9778825538036,[(9, 8889494040),(5, 4059731434371)],[13,15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4247990492621,0,21801311422108,[(13, -12022485884072),(11, 11852658720),(7, 5412975245828)],[15,31,47,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1362133305497,0,7372025486488,[(7, 16956403994324)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,8889494040,0,605806429203,[(23, 6766219057285),(15, 21195504992905)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6032886222709,0,33384123601075,[(2, -1081233612486)],[34,35,39,43,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6144814275001,0,33719907757951,[(34, -335784156876),(3, -1621850418729)],[35,39,43,47,55,63,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6141851110321,0,33708055099231,[(35, 11852658720),(7, -2162467224972)],[39,47,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4791570463544,0,29842509052470,[(35, 5412975245828),(11, -2162467224972)],[43,47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4788607298864,0,29827693229070,[(43, 14815823400),(39, 6766219057285),(15, -2703084031215)],[47,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1902750111740,0,12512550106326,[(39, 21195504992905),(23, -2703084031215)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,549506300283,0,4393087237584,[(55, 8119462868742),(47, 25434605991486),(31, -3243700837458)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,1359170140817,0,8707490309865,[(23, 14815823400)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,5926329360,0,588027441123,[(87, 8119462868742),(31, 17778988080)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,1899786947060,0,13845051765023,[(87, -3243700837458),(55, 17778988080)],[119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,546543135603,0,4372345084824,[(119, 9472706680199),(95, -3784317643701),(63, 20742152760)],[127,255]⟩] (List.replicate 119 (default : Site)))) (HAppend.hAppend [⟨23,1353243811457,0,10825950491656,[(119, 3825801949221)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(247, 10825950491656),(127, 4372345084824)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(24, 78, 175652089347646),(23, 12, -75897376714673),(22, 66, -166936715435937),(21, 12, -121807000105325),(20, 14, -44654085615678),(19, 3, -31103705836056),(18, 40, -61997348975908),(17, 9, -81132202649615),(16, 20, -488847385507925),(15, 6, -142042214271604),(14, 6, -169047827207144),(13, 3, -80578618219160),(12, 1, -25273398273968),(11, 11, -38104337254728),(10, 3, -31148153306256),(9, 8, -196818881063567),(8, 2, -35815907604827),(7, 3, -71215120115012),(6, 1, -18591983619842),(5, 3, -82017365289228),(4, 1, -21292544913396),(3, 2, -51725734950858),(2, 1, -24192164661482),(1, 1, -21298471242756),(0, 1, -21186543190464)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨9,10,[]⟩,⟨11,6,[]⟩,⟨13,10,[]⟩,⟨15,5,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03962

namespace NOTTKernel.R03962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,119],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03962
