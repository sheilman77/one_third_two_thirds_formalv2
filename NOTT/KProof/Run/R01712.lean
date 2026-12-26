import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,15,159],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009669364307,[],[[806274515106600000,0,6,7],[32213452855300000,4,3,4],[25140381829700000,4,5,6],[21697777145000000,4,6,7],[11478131044450000000,1,8],[10743738120000000,1,0],[10743738120000000,1,1],[10743738120000000,1,2],[10743738120000000,1,3],[10743738120000000,1,4],[10743738120000000,1,5],[10743738120000000,1,6],[10743738120000000,1,7]]⟩
def wire : List Int := (([9,5,-14324816754871,30,0,0,0,1156408094936,0,0,1,1,0,1178785114803,0,1,0,-22377019867,2,1,0,1155333721124,0,1,0,1074373812,3,2,0,1177710740991,0,2,2,-44754039734,1,2148747624,5,2,1,1177710740991,0,1,1,2148747624,7,3,1,1218389958831] ++ ([0,2,5,-122037653520,3,-122037653520,9,2,1,832124818760,0,1,1,693320592086,11,3,1,831050444948,0,2,9,3223121436,3,1039980888129,13,3,1,831050444948,0,2,9,3223121436,5,1039980888129,15,4,1,887525644550,0,3,13,-225900798408,11,-225900798408,7,1323457257124,23,4] ++ [1,1550096899628,0,1,7,-1326827763188,31,5,1,1219232585347,0,2,23,1654321571405,15,-1658534703985,39,4,1,947609568750,0,1,7,1083121560324,47,5,1,616745254469,0,2,39,1654321571405,15,1353901950405,55,5,1,1279316509547,0,2,39,-1658534703985,23,1353901950405,63,6,1,948452195266])) ++ (([0,3,55,1985185885686,47,-1990241644782,31,1624682340486,87,5,1,1549350392930,0,1,23,3732533490,95,6,1,1218486078649,0,2,87,1985185885686,31,4479040188,119,6,1,1278570002849,0,2,87,1624682340486,55,4479040188,127,7,1,947705688568,0,3,119,2316050199967,95,1895462730567,63,5225546886] ++ [143,5,1,1087633060427,0,1,15,7062208071681,159,6,1,1419340001224,0,2,143,-1990241644782,31,6862100655804,175,6,1,816852670346,0,2,143,1624682340486,47,6862100655804,191,7,1,1148559611143,0,3,175,-2321948585579,159,1895462730567,63,6661993239927,223,7,1,1418593494526,0,2,159,5225546886]) ++ ([95,-1400751911139,255,8,1,1147813104445,0,3,223,2166243120648,191,5972053584,127,-1600859327016,415,7,1,271526896779,0,1,159,8034691731115,447,8,1,746506698,0,2,415,2166243120648,191,9182504835560,479,8,1,270780390081,0,2,415,5972053584,223,9182504835560,511,9,1,0,0,3] ++ [479,2437023510729,447,6718560282,255,10330317940005])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511],30,511,-14324816754871,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1156408094936,0,8546610360745,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1178785114803,0,8568987380612,[(0, -22377019867)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,1155333721124,0,8867670515485,[(0, 1074373812)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1177710740991,0,8912424555219,[(2, -44754039734),(1, 2148747624)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1177710740991,0,8912424555219,[(1, 2148747624)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1218389958831,0,9421801722622,[(5, -122037653520),(3, -122037653520)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,832124818760,0,7875666788526,[(1, 693320592086)],[9,11,13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,831050444948,0,7872443667090,[(9, 3223121436),(3, 1039980888129)],[11,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,831050444948,0,7872443667090,[(9, 3223121436),(5, 1039980888129)],[13,15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,887525644550,0,8098344465498,[(13, -225900798408),(11, -225900798408),(7, 1323457257124)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1550096899628,0,11877577046743,[(7, -1326827763188)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,1219232585347,0,10223255475338,[(23, 1654321571405),(15, -1658534703985)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,947609568750,0,8398764086498,[(7, 1083121560324)],[39,47,55,63,119,127,175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,616745254469,0,6744442515093,[(39, 1654321571405),(15, 1353901950405)],[47,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1279316509547,0,10719870045561,[(39, -1658534703985),(23, 1353901950405)],[55,63,119,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,948452195266,0,8734684159875,[(55, 1985185885686),(47, -1990241644782),(31, 1624682340486)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,1549350392930,0,12203962320836,[(23, 3732533490)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1218486078649,0,10218776435150,[(87, 1985185885686),(31, 4479040188)],[95,127,223,255,479,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1278570002849,0,11045508812956,[(87, 1624682340486),(55, 4479040188)],[119,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,947705688568,0,8729458612989,[(119, 2316050199967),(95, 1895462730567),(63, 5225546886)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1087633060427,0,8217411767263,[(15, 7062208071681)],[143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1419340001224,0,10207653412045,[(143, -1990241644782),(31, 6862100655804)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,816852670346,0,6867274810263,[(143, 1624682340486),(47, 6862100655804)],[175,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1148559611143,0,9189223395842,[(175, -2321948585579),(159, 1895462730567),(63, 6661993239927)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1418593494526,0,11619528346289,[(159, 5225546886),(95, -1400751911139)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,1147813104445,0,10330317940005,[(223, 2166243120648),(191, 5972053584),(127, -1600859327016)],[255,511]⟩] (List.replicate 159 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,271526896779,0,2172961680930,[(159, 8034691731115)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,746506698,0,6718560282,[(415, 2166243120648),(191, 9182504835560)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,270780390081,0,2437023510729,[(415, 5972053584),(223, 9182504835560)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 2437023510729),(447, 6718560282),(255, 10330317940005)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(29, 287, 291423689555718),(28, 52, -79237815524833),(27, 85, 196303115281545),(26, 19, -2640065301219),(25, 150, -1502485601383622),(24, 33, -379733878815190),(23, 66, -448260757856508),(22, 19, -95050475104604),(21, 19, -155299208192404),(20, 8, -51326111015867),(19, 51, -664727317552036),(18, 9, -130987479602583),(17, 14, -204923429257674),(16, 3, -47393985124675),(15, 28, -376343654032228),(14, 6, -88494415740494),(13, 11, -132204930026469),(12, 3, -40175334754609),(11, 11, -163534271232125),(10, 3, -47405182725145),(9, 8, -107823775589315),(8, 2, -26955714200201),(7, 3, -40284229732865),(6, 1, -13653873182652),(5, 3, -43424699435581),(4, 1, -14345045027114),(3, 2, -28713541447907),(2, 1, -14323742381059),(1, 1, -14347193774738),(0, 1, -14324816754871)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,80,[]⟩]
def batchB001 : List Choice := [⟨7,57,[]⟩]
def batchB002 : List Choice := [⟨9,76,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨13,29,[]⟩,⟨15,21,[]⟩]
def batchB006 : List Choice := [⟨23,24,[]⟩,⟨31,8,[]⟩,⟨39,21,[]⟩,⟨47,8,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨87,5,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩]
def batchB019 : List Choice := [⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB019)))⟩
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB019)))
end NOTTKernel.R01712

namespace NOTTKernel.R01712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,15,159],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01712
