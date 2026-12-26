import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050560621280,[],[[49318494507180000,7,4,5],[1426211762240000000,1,6],[26539975765940000000,1,7],[2284171951784000000000,5,5,7],[63200776600000000,1,0],[63200776600000000,1,1],[63200776600000000,1,2],[63200776600000000,1,3],[63200776600000000,1,4],[63200776600000000,1,5]]⟩
def wire : List Int := (([8,2,-24574978180262,26,0,0,0,2834539218777,0,0,1,1,0,2828219141117,0,1,0,6320077660,2,1,1,6338202273877,0,1,0,-3503663055100,3,2,1,6331882196217,0,2,2,12640155320,1,-7007326110200,5,2,1,2821899063457,0,1,1,12640155320,7,3,1,6325562118557] ++ ([0,2,5,-10510989165300,3,18960232980,9,2,1,2821899063457,0,1,1,12640155320,11,3,1,6325562118557,0,2,9,-10510989165300,3,18960232980,13,3,1,2815578985797,0,2,9,18960232980,5,18960232980,15,4,1,6319242040897,0,3,13,-14014652220400,11,25280310640,7,25280310640,23,4] ++ [1,161581409204,0,1,7,24655922837412,31,5,1,155261331544,0,2,23,31600388300,15,30819903546765,34,2,1,6695387743367,0,1,2,-714370938980,35,3,1,6689067665707,0,2,34,18960232980,3,-1071556408470,39,4,1,6682747588047,0,2,35,25280310640,7,-1428741877960,43,4,1,6682747588047])) ++ ([0,2,35,25280310640,11,-1428741877960,47,5,1,6676427510387,0,3,43,31600388300,39,31600388300,15,-1785927347450,55,5,1,518766878694,0,2,39,30819903546765,23,-1785927347450,63,6,1,512446801034,0,3,55,37920465960,47,36983884256118,31,-2143112816940,79,5,1,6176620864673,0,1,15,713105881120] ++ ([95,6,1,12640155320,0,2,79,36983884256118,31,855727057344,111,6,1,6533806334163,0,2,79,-2143112816940,47,855727057344,127,7,1,369825624810,0,3,111,43147864965471,95,-2500298286430,63,998348233568,183,6,1,148941253884,0,1,55,2218953748860,191,7,1,142621176224,0,2,183,44240543620] ++ [63,2588779373670,255,8,1,0,0,2,191,1140969409792,127,2958604998480])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,183,191,255],26,255,-24574978180262,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2834539218777,0,15509528062786,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] [⟨1,2828219141117,0,15503207985126,[(0, 6320077660)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,6338202273877,0,26033157383406,[(0, -3503663055100)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨3,6331882196217,0,26020517228086,[(2, 12640155320),(1, -7007326110200)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2821899063457,0,15490567829806,[(1, 12640155320)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6325562118557,0,26001556995106,[(5, -10510989165300),(3, 18960232980)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2821899063457,0,18138245328739,[(1, 12640155320)],[9,11,13,15,31,43,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6325562118557,0,32159217626799,[(9, -10510989165300),(3, 18960232980)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2815578985797,0,18119285095759,[(9, 18960232980),(5, 18960232980)],[13,15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6319242040897,0,32133937316159,[(13, -14014652220400),(11, 25280310640),(7, 25280310640)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,161581409204,0,1345634157694,[(7, 24655922837412)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,155261331544,0,1314033769394,[(23, 31600388300),(15, 30819903546765)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,6695387743367,0,34268307792657,[(2, -714370938980)],[34,35,39,43,47,55,63,111,127,183,191,255]⟩] [⟨13,6689067665707,0,34249347559677,[(34, 18960232980),(3, -1071556408470)],[35,39,43,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6682747588047,0,34224067249037,[(35, 25280310640),(7, -1428741877960)],[39,47,55,63,111,127,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6682747588047,0,40745233427880,[(35, 25280310640),(11, -1428741877960)],[43,47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6676427510387,0,40713633039580,[(43, 31600388300),(39, 31600388300),(15, -1785927347450)],[47,63,111,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,518766878694,0,3404163702272,[(39, 30819903546765),(23, -1785927347450)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,512446801034,0,3729748783462,[(55, 37920465960),(47, 36983884256118),(31, -2143112816940)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6176620864673,0,37442190968168,[(15, 713105881120)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,12640155320,0,458306712050,[(79, 36983884256118),(31, 855727057344)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6533806334163,0,46106469963951,[(79, -2143112816940),(47, 855727057344)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,369825624810,0,2958604998480,[(111, 43147864965471),(95, -2500298286430),(63, 998348233568)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨23,148941253884,0,1185209953412,[(55, 2218953748860)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,142621176224,0,1140969409792,[(183, 44240543620),(63, 2588779373670)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 1140969409792),(127, 2958604998480)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(25, 136, 664733429608038),(24, 49, 79773644983310),(23, 9, -10611687141822),(22, 87, 271653648677160),(21, 28, -919702705613816),(20, 19, 4351881071486),(19, 8, -260589034835536),(18, 40, -13564007714248),(17, 9, -30582270881562),(16, 20, -659083309389640),(15, 6, -189440606692572),(14, 6, -189440606692572),(13, 3, -90559150051146),(12, 1, -28793012174342),(11, 11, -40343155772706),(10, 3, -20703303427230),(9, 8, -266293881884496),(8, 2, -49074115428604),(7, 3, -94671071939466),(6, 1, -24556017947282),(5, 3, -94671071939466),(4, 1, -24556017947282),(3, 2, -59641985292844),(2, 1, -28078641235362),(1, 1, -24568658102602),(0, 1, -24574978180262)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,39,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def batchB019 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB019)⟩
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB019)
end NOTTKernel.R03800

namespace NOTTKernel.R03800
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03800
