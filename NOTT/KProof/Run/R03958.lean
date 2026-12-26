import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026211457177,[],[[134798785861500000,3,3,4,3],[43260060706930000,7,4,5],[25084263114540000000,1,7],[1820856191386000000000,5,5,7],[32764321470000000,1,0],[32764321470000000,1,1],[32764321470000000,1,2],[32764321470000000,1,3],[32764321470000000,1,4],[32764321470000000,1,5],[32764321470000000,1,6]]⟩
def wire : List Int := (([8,2,-21565321658576,27,0,0,0,2531361336481,0,0,1,1,0,2653447775186,0,1,0,-122086438705,2,1,1,5424169904591,0,1,0,-2892808568110,3,2,1,5546256343296,0,2,2,-244172877410,1,-5785617136220,5,2,1,2650171343039,0,1,1,6552864294,7,3,1,5542979911149] ++ ([0,2,5,-8678425704330,3,9829296441,9,2,1,1176820613573,0,1,1,2953254323226,11,3,1,4069629181683,0,2,9,-8678425704330,3,4429881484839,13,3,1,1173544181426,0,2,9,9829296441,5,4429881484839,15,4,1,4066352749536,0,3,13,-11571234272440,11,13105728588,7,5906508646452,23,4] ++ [1,1486456458054,0,1,7,16226093812380,31,5,1,9829296441,0,2,23,7383135808065,15,20282617265475,34,2,1,6105187160365,0,1,2,-1362034511548,35,3,1,6227273599070,0,2,34,-366259316115,3,-2043051767322,39,4,1,6223997166923,0,2,35,13105728588,7,-2724069023096,43,4,1,4750646437457])) ++ ([0,2,35,5906508646452,11,-2724069023096,47,5,1,4747370005310,0,3,43,16382160735,39,7383135808065,15,-3405086278870,55,5,1,2167473713828,0,2,39,20282617265475,23,-3405086278870,63,6,1,690846552215,0,3,55,8859762969678,47,24339140718570,31,-4086103534644,87,5,1,1483180025907,0,1,23,16382160735] ++ ([95,6,1,6552864294,0,2,87,8859762969678,31,19658592882,119,6,1,2164197281681,0,2,87,-4086103534644,55,19658592882,127,7,1,687570120068,0,3,119,10336390131291,95,-4767120790418,63,22935025029,183,6,1,1479903593760,0,1,55,4125420720408,191,7,1,3276432147,0,2,183,10336390131291] ++ [63,4812990840476,247,7,1,1476627161613,0,2,183,22935025029,119,4812990840476,255,8,1,0,0,3,247,11813017292904,191,26211457176,127,5500560960544])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,183,191,247,255],27,255,-21565321658576,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2531361336481,0,12305478937005,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2653447775186,0,12427565375710,[(0, -122086438705)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] [⟨2,5424169904591,0,24127984802484,[(0, -2892808568110)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,5546256343296,0,24372157679894,[(2, -244172877410),(1, -5785617136220)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2650171343039,0,13894363240882,[(1, 6552864294)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5542979911149,0,24362328383453,[(5, -8678425704330),(3, 9829296441)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1176820613573,0,9474311052484,[(1, 2953254323226)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4069629181683,0,21048821757071,[(9, -8678425704330),(3, 4429881484839)],[11,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1173544181426,0,9464481756043,[(9, 9829296441),(5, 4429881484839)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4066352749536,0,21035716028483,[(13, -11571234272440),(11, 13105728588),(7, 5906508646452)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1486456458054,0,8136234571073,[(7, 16226093812380)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,9829296441,0,753098763008,[(23, 7383135808065),(15, 20282617265475)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨12,6105187160365,0,33628428945278,[(2, -1362034511548)],[34,35,39,43,47,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨13,6227273599070,0,33994688261393,[(34, -366259316115),(3, -2043051767322)],[35,39,43,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6223997166923,0,33981582532805,[(35, 13105728588),(7, -2724069023096)],[39,47,55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4750646437457,0,29194725176957,[(35, 5906508646452),(11, -2724069023096)],[43,47,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4747370005310,0,29178343016222,[(43, 16382160735),(39, 7383135808065),(15, -3405086278870)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2167473713828,0,13698965267330,[(39, 20282617265475),(23, -3405086278870)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,690846552215,0,4839202297652,[(55, 8859762969678),(47, 24339140718570),(31, -4086103534644)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨19,1483180025907,0,9593203139804,[(23, 16382160735)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6552864294,0,733440170126,[(87, 8859762969678),(31, 19658592882)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2164197281681,0,15836951091835,[(87, -4086103534644),(55, 19658592882)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,687570120068,0,5500560960544,[(119, 10336390131291),(95, -4767120790418),(63, 22935025029)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1479903593760,0,10362601588467,[(55, 4125420720408)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3276432147,0,26211457176,[(183, 10336390131291),(63, 4812990840476)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨25,1476627161613,0,11813017292904,[(183, 22935025029),(119, 4812990840476)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 11813017292904),(191, 26211457176),(127, 5500560960544)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(26, 136, 339656931108778),(25, 21, -141681656197632),(24, 49, 115147308682408),(23, 9, -58323134497126),(22, 66, -246203469324510),(21, 12, -141320827011479),(20, 14, -51020332202706),(19, 3, -33787522762687),(18, 40, -112076701621125),(17, 9, -95451920980798),(16, 20, -494169979986990),(15, 6, -143628681902826),(14, 6, -173095696492146),(13, 3, -82447855926590),(12, 1, -25820164738234),(11, 11, -44028342870755),(10, 3, -33836669244892),(9, 8, -194602019173858),(8, 2, -35975298225762),(7, 3, -70728144846304),(6, 1, -18734153774055),(5, 3, -82514950682032),(4, 1, -21680855232987),(3, 2, -52175328337597),(2, 1, -24458130226686),(1, 1, -21687408097281),(0, 1, -21565321658576)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,21,[]⟩,⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,5,[]⟩,⟨23,12,[]⟩,⟨31,5,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB016 : List Choice := [⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R03958

namespace NOTTKernel.R03958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03958
