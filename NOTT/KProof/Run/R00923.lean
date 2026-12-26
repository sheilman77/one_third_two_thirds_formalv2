import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033533015992,[],[[115834255825100000,3,3,4,3],[44208287208740000,7,4,5],[1917030796354000000000,5,5,7],[125189896226050000000,25,7,20,173],[41916269990000000,1,0],[41916269990000000,1,1],[41916269990000000,1,2],[41916269990000000,1,3],[41916269990000000,1,4],[41916269990000000,1,5],[41916269990000000,1,6],[41916269990000000,1,7]]⟩
def wire : List Int := (([8,4,-19870032368771,25,0,0,0,2537330940511,0,0,1,1,1,2640865171430,0,1,0,-103534230919,2,1,1,2533139313512,0,1,0,4191626999,3,2,1,5652501319359,0,2,2,-6238724011694,1,-6023272295858,5,2,1,2636673544431,0,1,1,8383253998,7,3,1,5648309692360] ++ ([0,2,5,-9034908443787,3,12574880997,9,2,1,1370605128263,0,1,1,2540520086334,11,3,1,4382241276192,0,2,9,-9034908443787,3,3810780129501,13,3,1,1366413501264,0,2,9,12574880997,5,3810780129501,15,4,1,4378049649193,0,3,13,-12046544591716,11,16766507996,7,5081040172668,23,4] ++ [1,1282834924165,0,1,7,17461899072780,31,5,1,12574880998,0,2,23,6351300215835,15,21827373840975,35,3,1,6235076820526,0,1,3,-1747726503501,39,4,1,6230885193527,0,2,35,16766507996,7,-2330302004668,43,4,1,4964816777359,0,2,35,5081040172668,11,-2330302004668,47,5,1,4960625150360])) ++ ([0,3,43,20958134995,39,6351300215835,15,-2912877505835,55,5,1,1865410425332,0,2,39,21827373840975,23,-2912877505835,63,6,1,595150382165,0,3,55,7621560259002,47,26192848609170,31,-3495453007002,87,5,1,1278643297166,0,1,23,20958134995,95,6,1,8383253999,0,2,87,7621560259002,31,25149761994] ++ ([119,6,1,1861218798333,0,2,87,-3495453007002,55,25149761994,127,7,1,590958755166,0,3,119,8891820302169,95,-4078028508169,63,29341388993,175,6,1,4369666395194,0,1,47,3545752530996,191,7,1,4191626999,0,2,175,30558323377365,63,4136711286162,255,8,1,0,0,2,191,33533015992] ++ [127,4727670041328])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255],25,255,-19870032368771,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2537330940511,0,12905181280823,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] [⟨1,2640865171430,0,13008715511742,[(0, -103534230919)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,2533139313512,0,18261841453070,[(0, 4191626999)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,5652501319359,0,24500565464764,[(2, -6238724011694),(1, -6023272295858)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2636673544431,0,14266400673912,[(1, 8383253998)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5648309692360,0,24487990583767,[(5, -9034908443787),(3, 12574880997)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1370605128263,0,10468195425408,[(1, 2540520086334)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4382241276192,0,22518931644123,[(9, -9034908443787),(3, 3810780129501)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1366413501264,0,10455620544411,[(9, 12574880997),(5, 3810780129501)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4378049649193,0,22502165136127,[(13, -12046544591716),(11, 16766507996),(7, 5081040172668)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1282834924165,0,7026091510987,[(7, 17461899072780)],[23,31,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,12574880998,0,674791295152,[(23, 6351300215835),(15, 21827373840975)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,6235076820526,0,33635944910127,[(3, -1747726503501)],[35,39,43,47,55,63,119,127,175,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6230885193527,0,33619178402131,[(35, 16766507996),(7, -2330302004668)],[39,47,55,63,119,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,4964816777359,0,30384051046319,[(35, 5081040172668),(11, -2330302004668)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4960625150360,0,30363092911324,[(43, 20958134995),(39, 6351300215835),(15, -2912877505835)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1865410425332,0,11791804561156,[(39, 21827373840975),(23, -2912877505835)],[55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,595150382165,0,4170244302154,[(55, 7621560259002),(47, 26192848609170),(31, -3495453007002)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1278643297166,0,8271201792161,[(23, 20958134995)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,8383253999,0,649641533159,[(87, 7621560259002),(31, 25149761994)],[95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,1861218798333,0,13619490343497,[(87, -3495453007002),(55, 25149761994)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,590958755166,0,4727670041328,[(119, 8891820302169),(95, -4078028508169),(63, 29341388993)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨22,4369666395194,0,30591856393357,[(47, 3545752530996)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4191626999,0,33533015992,[(175, 30558323377365),(63, 4136711286162)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 33533015992),(127, 4727670041328)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(24, 117, 384731251511206),(23, 55, 253897081083652),(22, 18, -389020926750612),(21, 62, -164125688014342),(20, 11, -110835922079544),(19, 14, -34902890990732),(18, 3, -28627774053174),(17, 37, -60190130546300),(16, 8, -71922987101316),(15, 18, -452844472308540),(14, 5, -123373480671839),(13, 5, -143630575330527),(12, 2, -55596856656016),(11, 11, -29416445096498),(10, 3, -28690648458159),(9, 8, -194398688013644),(8, 2, -33574874848550),(7, 3, -70947798347155),(6, 1, -17433046513356),(5, 3, -81076345676499),(4, 1, -19965183345692),(3, 2, -52101403649014),(2, 1, -19865840741772),(1, 1, -19973566599690),(0, 1, -19870032368771)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,8,[]⟩,⟨7,0,[]⟩,⟨9,10,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00923

namespace NOTTKernel.R00923
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00923
