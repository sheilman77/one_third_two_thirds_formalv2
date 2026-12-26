import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028112012055,[],[[12083315624270000,7,2,3],[194254564419800000,4,3,4],[355521556884300000,4,4,5],[19465616459200000000,1,6],[1351361580335000000000,5,5,6],[40160017220000000,1,0],[40160017220000000,1,1],[40160017220000000,1,2],[40160017220000000,1,3],[40160017220000000,1,4],[40160017220000000,1,5]]⟩
def wire : List Int := (([7,2,-13849726984359,27,0,0,0,1970657656249,0,0,1,1,0,2408389787266,0,1,0,-437732131017,2,1,1,2366878670837,0,1,0,-396221014588,3,2,1,4414792075601,0,2,2,-4095826809528,1,-4012804576670,5,2,1,895711413276,0,1,1,3025356747980,7,3,1,2902113701611] ++ ([0,2,5,-6019206865005,3,4538035121970,9,2,1,1528742380876,0,1,1,1759294812780,11,3,1,3535144669211,0,2,9,-6019206865005,3,2638942219170,13,3,1,16064006886,0,2,9,4538035121970,5,2638942219170,15,4,1,2022466295221,0,3,13,-8025609153340,11,6050713495960,7,3518589625560,18,2] ++ [1,349955728161,0,1,2,4033845885352,19,3,1,2397869132925,0,2,18,-6143740214292,3,6050768828028,23,4,1,885190758935,0,2,19,6050713495960,7,8067691770704,27,4,1,1518221726535,0,2,19,3518589625560,11,8067691770704,31,5,1,5543352545,0,3,27,7563391869950,23,4398237031950,15,10084614713380])) ++ ([35,3,1,5004448788641,0,1,3,-1768970139120,39,4,1,3491770414651,0,2,35,6050713495960,7,-2358626852160,43,4,1,4124801382251,0,2,35,3518589625560,11,-2358626852160,47,5,1,2612123008261,0,3,43,7563391869950,39,4398237031950,15,-2948283565200,51,4,1,2987525845965,0,2,35,8067691770704] ++ ([19,-2358626852160,55,5,1,1474847471975,0,3,51,7563391869950,39,10084614713380,23,-2948283565200,59,5,1,2107878439575,0,3,51,4398237031950,43,10084614713380,27,-2948283565200,63,6,1,595200065585,0,4,59,9076070243940,55,5277884438340,47,12101537656056,31,-3537940278240,103,5,1,2896570349066,0,1,39,2976000327925] ++ [111,6,1,2016922942676,0,2,103,5277884438340,47,3571200393510,119,6,1,879647406390,0,2,103,12101537656056,55,3571200393510,127,7,1,0,0,3,119,6157531844730,111,14118460598732,63,4166400459095])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127],27,127,-13849726984359,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1970657656249,0,7914032577028,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2408389787266,0,8351764708045,[(0, -437732131017)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,2366878670837,0,8967516379825,[(0, -396221014588)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,4414792075601,0,17128179536793,[(2, -4095826809528),(1, -4012804576670)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,895711413276,0,5326407960065,[(1, 3025356747980)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2902113701611,0,13094388983509,[(5, -6019206865005),(3, 4538035121970)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1528742380876,0,7225500862865,[(1, 1759294812780)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3535144669211,0,16259543821509,[(9, -6019206865005),(3, 2638942219170)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,16064006886,0,2687465740895,[(9, 4538035121970),(5, 2638942219170)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2022466295221,0,10713074894235,[(13, -8025609153340),(11, 6050713495960),(7, 3518589625560)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,349955728161,0,4933670494473,[(2, 4033845885352)],[18,19,23,27,31,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2397869132925,0,11077410708765,[(18, -6143740214292),(3, 6050768828028)],[19,23,27,31,51,55,59,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,885190758935,0,5026697212805,[(19, 6050713495960),(7, 8067691770704)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1518221726535,0,8191852050805,[(19, 3518589625560),(11, 8067691770704)],[27,31,59,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5543352545,0,628460180855,[(27, 7563391869950),(23, 4398237031950),(15, 10084614713380)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5004448788641,0,25075368538089,[(3, -1768970139120)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3491770414651,0,19528899610815,[(35, 6050713495960),(7, -2358626852160)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4124801382251,0,23327085416415,[(35, 3518589625560),(11, -2358626852160)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2612123008261,0,16267938115151,[(43, 7563391869950),(39, 4398237031950),(15, -2948283565200)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2987525845965,0,17007676767385,[(35, 8067691770704),(19, -2358626852160)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1474847471975,0,9444284897435,[(51, 7563391869950),(39, 10084614713380),(23, -2948283565200)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,2107878439575,0,13242470703035,[(51, 4398237031950),(43, 10084614713380),(27, -2948283565200)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,595200065585,0,4166400459095,[(59, 9076070243940),(55, 5277884438340),(47, 12101537656056),(31, -3537940278240)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2896570349066,0,18259069500786,[(39, 2976000327925)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2016922942676,0,14118460598732,[(103, 5277884438340),(47, 3571200393510)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,879647406390,0,6157531844730,[(103, 12101537656056),(55, 3571200393510)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 6157531844730),(111, 14118460598732),(63, 4166400459095)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(26, 114, 276345734604664),(25, 21, -72331415750618),(24, 23, -207076119065840),(23, 5, -65121708192678),(22, 70, -189927525225694),(21, 16, -163471491157980),(20, 16, -124856602134380),(19, 5, -72016818966185),(18, 18, -232625440148042),(17, 5, -90130205313903),(16, 5, -80001709832303),(15, 2, -40179978778761),(14, 20, -45706138945980),(13, 6, -56049024213342),(12, 6, -43388404861342),(11, 3, -40896343172352),(10, 1, -10212102113595),(9, 8, -98715400989736),(8, 2, -16613289328852),(7, 3, -49911525229782),(6, 1, -12528164302596),(5, 3, -44847277488982),(4, 1, -11262102367396),(3, 2, -36642038500521),(2, 1, -14245947998947),(1, 1, -14287459115376),(0, 1, -13849726984359)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,4,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨18,7,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01872

namespace NOTTKernel.R01872
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01872
