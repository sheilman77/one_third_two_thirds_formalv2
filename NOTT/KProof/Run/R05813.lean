import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,9,139],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068087058677,[],[[420787579126100000,4,6,7],[946763644067000000000,5,3,7],[1584248417477000000000,5,7,8],[3261112147194000000,27,9418],[75652287420000000,1,0],[75652287420000000,1,1],[75652287420000000,1,2],[75652287420000000,1,3],[75652287420000000,1,4],[75652287420000000,1,5],[75652287420000000,1,6],[75652287420000000,1,7],[75652287420000000,1,8]]⟩
def wire : List Int := ((([9,6,-29509745010312,36,0,0,0,3329199205870,-19566672883164,0,1,1,0,4268397621195,-19566672883164,1,0,-939198415325,2,1,1,3321633977128,0,1,0,7565228742,3,2,1,4260832392453,0,2,2,-1878396830650,1,15130457484,5,2,1,4260832392453,-19566672883164,1,1,15130457484,7,3,1,4253267163711] ++ [0,2,5,22695686226,3,22695686226,9,2,1,4257886879400,-19566672883164,1,1,21021483590,11,3,1,4250321650658,0,2,9,22695686226,3,31532225385,13,3,1,4250321650658,-19566672883164,2,9,22695686226,5,31532225385,15,4,1,4242756421916,0,3,13,30260914968,11,30260914968,7,42042967180,23,4]) ++ ([1,4552035292573,0,1,7,-1195072515448,31,5,1,4541524550778,0,2,23,52553708975,15,-1493840644310,39,4,1,4245701934969,0,1,7,30260914968,47,5,1,4235191193174,0,2,39,52553708975,15,37826143710,55,5,1,4544470063831,0,2,39,-1493840644310,23,37826143710,63,6,1,4533959322036] ++ [0,3,55,63064450770,47,-1792608773172,31,45391372452,87,5,1,30260914967,0,1,23,22608871888030,95,6,1,19750173172,0,2,87,63064450770,31,27130646265636,119,6,1,22695686225,0,2,87,45391372452,55,27130646265636,127,7,1,12184944430,0,3,119,73575192565,95,52956601194,63,31652420643242])) ++ (([137,3,1,5930130893429,-19566672883164,1,9,-5016732042087,139,4,1,5922565664687,0,2,137,30260914968,11,-6688976056116,141,4,1,5922565664687,-19566672883164,2,137,30260914968,13,-6688976056116,143,5,1,5915000435945,0,3,141,37826143710,139,37826143710,15,-8361220070145,159,6,1,6213768564807,0,2,143,-1792608773172] ++ [31,-10033464084174,175,6,1,5907435207203,0,2,143,45391372452,47,-10033464084174,191,7,1,6206203336065,0,3,175,-2091376902034,159,52956601194,63,-11705708098203,223,7,1,1691994187201,0,2,159,31652420643242,95,-11705708098203,255,8,1,1684428958459,0,3,223,60521829936,191,36174195020848,127,-13377952112232,395,5]) ++ ([1,4238136706228,0,1,139,8422144792295,399,6,1,4230571477486,0,2,395,45391372452,143,10106573750754,415,7,1,4529339606348,0,2,399,-2091376902034,159,11791002709213,431,7,1,4223006248744,0,2,399,52956601194,175,11791002709213,447,8,1,4521774377606,0,3,431,-2390145030896,415,60521829936,191,13475431667672] ++ [479,8,1,7565228742,0,2,415,36174195020848,223,13475431667672,511,9,1,0,0,3,479,68087058678,447,40695969398454,255,15159860626131])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,395,399,415,431,447,479,511],36,511,-29509745010312,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3329199205870,-19566672883164,21463593022763,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨1,4268397621195,-19566672883164,23349555082155,[(0, -939198415325)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,3321633977128,0,21456027794021,[(0, 7565228742)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩] [⟨3,4260832392453,0,23334424624671,[(2, -1878396830650),(1, 15130457484)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4260832392453,-19566672883164,23334424624671,[(1, 15130457484)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4253267163711,0,23311728938445,[(5, 22695686226),(3, 22695686226)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4257886879400,-19566672883164,27524627337613,[(1, 21021483590)],[9,11,13,15,31,47,63,95,127,137,139,141,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4250321650658,0,27501931651387,[(9, 22695686226),(3, 31532225385)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4250321650658,-19566672883164,27501931651387,[(9, 22695686226),(5, 31532225385)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4242756421916,0,27471670736419,[(13, 30260914968),(11, 30260914968),(7, 42042967180)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4552035292573,0,24506801453893,[(7, -1195072515448)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4541524550778,0,28965511380729,[(23, 52553708975),(15, -1493840644310)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4245701934969,0,27492289327790,[(7, 30260914968)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4235191193174,0,31641720383969,[(39, 52553708975),(15, 37826143710)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4544470063831,0,28986129972100,[(39, -1493840644310),(23, 37826143710)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4533959322036,0,33434329157141,[(55, 63064450770),(47, -1792608773172),(31, 45391372452)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,30260914967,0,1897929565863,[(23, 22608871888030)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,19750173172,0,1834865115093,[(87, 63064450770),(31, 27130646265636)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,22695686225,0,1855483706464,[(87, 45391372452),(55, 27130646265636)],[119,127,255,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,12184944430,0,1781908513899,[(119, 73575192565),(95, 52956601194),(63, 31652420643242)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨20,5930130893429,-19566672883164,42648702257207,[(9, -5016732042087)],[137,139,141,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5922565664687,0,42618441342239,[(137, 30260914968),(11, -6688976056116)],[139,143,159,175,191,223,255,395,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,5922565664687,-19566672883164,43441156740130,[(137, 30260914968),(13, -6688976056116)],[141,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,5915000435945,0,43403330596420,[(141, 37826143710),(139, 37826143710),(15, -8361220070145)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,6213768564807,0,45195939369592,[(143, -1792608773172),(31, -10033464084174)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5907435207203,0,49242678744945,[(143, 45391372452),(47, -10033464084174)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,6206203336065,0,51334055646979,[(175, -2091376902034),(159, 52956601194),(63, -11705708098203)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,1691994187201,0,13543518726350,[(159, 31652420643242),(95, -11705708098203)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,1684428958459,0,15159860626131,[(223, 60521829936),(191, 36174195020848),(127, -13377952112232)],[255,511]⟩] (List.replicate 139 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,4238136706228,0,34196296549944,[(139, 8422144792295)],[395,399,415,431,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨30,4230571477486,0,34150905177492,[(395, 45391372452),(143, 10106573750754)],[399,415,431,447,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,4529339606348,0,36242282079526,[(399, -2091376902034),(159, 11791002709213)],[415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨32,4223006248744,0,38305824367558,[(399, 52956601194),(175, 11791002709213)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,4521774377606,0,40695969398454,[(431, -2390145030896),(415, 60521829936),(191, 13475431667672)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,7565228742,0,68087058678,[(415, 36174195020848),(223, 13475431667672)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,0,0,0,[(479, 68087058678),(447, 40695969398454),(255, 15159860626131)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,137,139,141,143,159,175,191,223,255,395,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(35, 426, 3165816733871640),(34, 85, 363309224797486),(33, 170, -4941585486669340),(32, 45, -1238238798556562),(31, 45, -1322480471897662),(30, 19, -530898564458236),(29, 4, -113949293453758),(28, 171, -1772345369049717),(27, 40, -481066345949892),(26, 80, -3354067705585676),(25, 26, -1014912479960550),(24, 26, -1058411816740318),(23, 15, -568729442755596),(22, 3, -168299870829479),(21, 4, -147637872622938),(20, 1, -55011326867298),(19, 51, -151292234655597),(18, 9, -57241374943866),(17, 14, -81737552559024),(16, 3, -27938717372102),(15, 28, -899984654313284),(14, 6, -192222709282936),(13, 11, -336495802865820),(12, 3, -92089332744944),(11, 11, -352425137461228),(10, 3, -95765333036192),(9, 8, -244866740397481),(8, 2, -99940852764917),(7, 3, -92156551385424),(6, 1, -49994594825211),(5, 3, -92180115489848),(4, 1, -50000485851317),(3, 2, -61814389580373),(2, 1, -29502179781570),(1, 1, -50015616308801),(0, 1, -49076417893476)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,27,[]⟩]
def batchB002 : List Choice := [⟨5,80,[]⟩]
def batchB003 : List Choice := [⟨7,25,[]⟩,⟨9,14,[]⟩,⟨11,6,[]⟩,⟨13,7,[]⟩,⟨15,5,[]⟩,⟨23,22,[]⟩,⟨31,4,[]⟩,⟨39,5,[]⟩]
def batchB011 : List Choice := [⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,21,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨137,2,[]⟩,⟨139,0,[]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨395,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB011))⟩
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB011))
end NOTTKernel.R05813

namespace NOTTKernel.R05813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,9,139],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05813
