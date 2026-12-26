import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008950676400,[],[[114626825357350000,2,1,2],[118871766458600000,4,4,5],[22483550625360000,7,5,6],[19778542585840000,7,6,7],[114626825357350000000,25,7,20,173],[11188345500000000,1,0],[11188345500000000,1,1],[11188345500000000,1,2],[11188345500000000,1,3],[11188345500000000,1,4],[11188345500000000,1,5],[11188345500000000,1,6],[11188345500000000,1,7]]⟩
def wire : List Int := (([8,1,-16076916393908,26,0,0,0,2301487183544,0,0,1,1,1,2300368348994,0,1,0,1118834550,2,1,1,7831841847,0,1,0,2293655341697,3,2,1,6713007297,0,2,2,2237669100,1,4587310683394,5,2,1,5083381697563,0,1,1,-5566026697138,7,3,1,2876265001848] ++ ([0,2,5,6621350087145,3,-8608655983653,15,4,1,3520513464074,0,1,7,-2576993848904,23,4,1,1599889856731,0,1,7,5105500580468,31,5,1,2244138318957,0,2,23,-3221242311130,15,6381875725585,47,5,1,1814389934799,0,1,15,8530617646375,63,6,1,538014789682,0,2,47,7658250870702] ++ [31,10236741175650,79,5,1,3298299757505,0,1,15,1111068532845,95,6,1,2021924612388,0,2,79,7658250870702,31,1333282239414,111,6,1,1592176228230,0,2,79,10236741175650,47,1333282239414,127,7,1,315801083113,0,3,111,8934626015819,95,11942864704925,63,1555495945983,133,3,1,4767580614450,0,1])) ++ ([5,947403249339,135,4,1,2560463918735,0,2,133,8828466782860,7,1263204332452,143,5,1,3204712380961,0,2,135,-3221242311130,15,1579005415565,151,5,1,1284088773618,0,2,135,6381875725585,23,1579005415565,159,6,1,1928337235844,0,3,151,-3865490773356,143,7658250870702,31,1894806498678,175,6,1,1498588851686] ++ ([0,2,143,10236741175650,47,1894806498678,191,7,1,222213706569,0,3,175,8934626015819,159,11942864704925,63,2210607581791,207,6,1,2982498674392,0,2,143,1333282239414,79,1894806498678,223,7,1,1706123529275,0,3,207,8934626015819,159,1555495945983,95,2210607581791,239,7,1,1276375145117,0,3,207,11942864704925] ++ [175,1555495945983,111,2210607581791,255,8,1,0,0,4,239,10211001160936,223,13648988234200,191,1777709652552,127,2526408664904])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239,255],26,255,-16076916393908,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2301487183544,0,9796553706475,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2300368348994,0,12087971379072,[(0, 1118834550)],[1,3,5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239,255]⟩] [⟨2,7831841847,0,7502898364778,[(0, 2293655341697)],[2,3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,6713007297,0,7500660695678,[(2, 2237669100),(1, 4587310683394)],[3,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5083381697563,0,22730666766476,[(1, -5566026697138)],[5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2876265001848,0,16109316679331,[(5, 6621350087145),(3, -8608655983653)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3520513464074,0,20177185751420,[(7, -2576993848904)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1599889856731,0,11003816098863,[(7, 5105500580468)],[23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2244138318957,0,14225058409993,[(23, -3221242311130),(15, 6381875725585)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,1814389934799,0,11646568105045,[(15, 8530617646375)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,538014789682,0,3988317234343,[(47, 7658250870702),(31, 10236741175650)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,3298299757505,0,21697775856373,[(15, 1111068532845)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,2021924612388,0,14469273369829,[(79, 7658250870702),(31, 1333282239414)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1592176228230,0,11461034680723,[(79, 10236741175650),(47, 1333282239414)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,315801083113,0,2526408664904,[(111, 8934626015819),(95, 11942864704925),(63, 1555495945983)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨15,4767580614450,0,25065426092566,[(5, 947403249339)],[133,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2560463918735,0,16236959309706,[(133, 8828466782860),(7, 1263204332452)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3204712380961,0,20949076844021,[(135, -3221242311130),(15, 1579005415565)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1284088773618,0,9855083584121,[(135, 6381875725585),(23, 1579005415565)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1928337235844,0,13720574357477,[(151, -3865490773356),(143, 7658250870702),(31, 1894806498678)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1498588851686,0,10712335668371,[(143, 10236741175650),(47, 1894806498678)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,222213706569,0,1777709652552,[(175, 8934626015819),(159, 11942864704925),(63, 2210607581791)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2982498674392,0,22153865865861,[(143, 1333282239414),(79, 1894806498678)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1706123529275,0,13648988234200,[(207, 8934626015819),(159, 1555495945983),(95, 2210607581791)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1276375145117,0,10211001160936,[(207, 11942864704925),(175, 1555495945983),(111, 2210607581791)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 10211001160936),(223, 13648988234200),(191, 1777709652552),(127, 2526408664904)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,133,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(25, 128, 114434680709244),(24, 26, -205726406677806),(23, 39, -450892491440501),(22, 10, -185857545734919),(21, 39, -82882855409413),(20, 10, -101274685840677),(19, 20, -276508794370825),(18, 7, -77509913127966),(17, 7, -138969868562942),(16, 4, -65583637622673),(15, 1, -20694421007157),(14, 24, -73824621488396),(13, 6, -66841427102036),(12, 9, -128877798648726),(11, 3, -61905072343909),(10, 9, -53198397690720),(9, 3, -39646425003319),(8, 6, -97947172353407),(7, 3, -42190794654328),(6, 3, -65238277942444),(5, 3, -57507296395732),(4, 1, -21641824256496),(3, 2, -25269510259075),(2, 1, -13783261052211),(1, 1, -16075797559358),(0, 1, -16076916393908)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,17,[]⟩,⟨3,9,[]⟩,⟨5,0,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,13,[1,2,6,8,10,12]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07700

namespace NOTTKernel.R07700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07700
