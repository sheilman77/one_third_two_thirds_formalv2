import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008048305125,[],[[264590252673400000,4,1,2],[50384192917100000,4,5,6],[207496289473900000,4,6,7],[21293901226220000,7,7,8],[132295126336700000000,26,8,20,177],[8942561250000000,1,0],[8942561250000000,1,1],[8942561250000000,1,2],[8942561250000000,1,3],[8942561250000000,1,4],[8942561250000000,1,5],[8942561250000000,1,6],[8942561250000000,1,7],[8942561250000000,1,8]]⟩
def wire : List Int := ((([9,4,-20726129584182,35,0,0,0,2846572535801,0,0,1,1,1,3038299983623,0,1,0,-191727447822,2,1,1,7154048996,0,1,0,2839418486805,3,2,1,198881496818,0,2,2,-383454895644,1,5678836973610,5,2,1,5490686550286,0,1,1,-4904773133326,7,3,1,2687947755925] ++ [0,2,5,8408216383083,3,-7467198777321,9,2,1,3037405727498,0,1,1,1788512250,11,3,1,197987240693,0,2,9,8518255460415,3,2682768375,13,3,1,6019052209139,0,2,9,-8944939444923,5,-1585096976559,15,4,1,3216313414778,0,3,13,11210955177444,11,-12073304696340,7,-2113462635412,23,4]) ++ ([1,2874790490981,0,1,7,-747370940224,31,5,1,3554213448571,0,2,23,-3397114787950,15,-1689500168965,39,4,1,2146531878186,0,1,7,2165663510956,47,5,1,2674897537039,0,2,39,-2641828294265,15,2707079388695,55,5,1,2333374613242,0,2,39,-934213675280,23,2707079388695,63,6,1,3012797570832] ++ [0,3,55,-4076537745540,47,-2027400202758,31,3248495266434,87,5,1,1115038278108,0,1,23,8798761064365,95,6,1,1794461235698,0,2,87,-4076537745540,31,10558513277238,119,6,1,573622400369,0,2,87,3248495266434,55,10558513277238,127,7,1,1253045357959,0,3,119,-4755960703130,95,3789911144173,63,12318265490111])) ++ (([159,6,1,2818574750849,0,1,31,4413832186332,191,7,1,2277158873110,0,2,159,3789911144173,63,5149470884054,223,7,1,1058822537976,0,2,159,12318265490111,95,5149470884054,255,8,1,517406660237,0,3,223,4331327021912,191,14078017702984,127,5885109581776,269,4,1,5501645548902,0,1,13,2069626640948] ++ [271,5,1,2698906754541,0,2,269,14013693971805,15,2587033301185,287,6,1,3036806788334,0,2,271,-2027400202758,31,3104439961422,303,6,1,2157490876802,0,2,271,3248495266434,47,3104439961422,319,7,1,2495390910595,0,3,303,-2365300236551,287,3789911144173,63,3621846621659,351,7,1,1277054575461,0,2]) ++ ([287,12318265490111,95,3621846621659,383,8,1,735638697722,0,3,351,4331327021912,319,14078017702984,127,4139253281896,415,7,1,2301168090612,0,2,287,5149470884054,159,3621846621659,447,8,1,1759752212873,0,3,415,4331327021912,319,5885109581776,191,4139253281896,479,8,1,541415877739,0,3,415,14078017702984,351,5885109581776] ++ [223,4139253281896,511,9,1,0,0,4,479,4872742899651,447,15837769915857,383,6620748279498,255,4656659942133])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511],35,511,-20726129584182,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2846572535801,0,12074459025194,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩] [⟨1,3038299983623,0,15297332407643,[(0, -191727447822)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,7154048996,0,9235040538389,[(0, 2839418486805)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨3,198881496818,0,9618495434033,[(2, -383454895644),(1, 5678836973610)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5490686550286,0,25493910594437,[(1, -4904773133326)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2687947755925,0,17085694211354,[(5, 8408216383083),(3, -7467198777321)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3037405727498,0,19451421720447,[(1, 1788512250)],[9,11,13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,197987240693,0,10933166260032,[(9, 8518255460415),(3, 2682768375)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6019052209139,0,34217426133816,[(9, -8944939444923),(5, -1585096976559)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3216313414778,0,23006470956372,[(13, 11210955177444),(11, -12073304696340),(7, -2113462635412)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2874790490981,0,17833065151578,[(7, -747370940224)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3554213448571,0,24695971125337,[(23, -3397114787950),(15, -1689500168965)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2146531878186,0,15410108422737,[(7, 2165663510956)],[39,47,55,63,119,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2674897537039,0,20832634811262,[(39, -2641828294265),(15, 2707079388695)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2333374613242,0,16344322098017,[(39, -934213675280),(23, 2707079388695)],[55,63,119,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3012797570832,0,22860035014020,[(55, -4076537745540),(47, -2027400202758),(31, 3248495266434)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,1115038278108,0,9034304087213,[(23, 8798761064365)],[87,95,119,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1794461235698,0,14137457848099,[(87, -4076537745540),(31, 10558513277238)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,573622400369,0,5785808820779,[(87, 3248495266434),(55, 10558513277238)],[119,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1253045357959,0,10541769523909,[(119, -4755960703130),(95, 3789911144173),(63, 12318265490111)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2818574750849,0,21306252454156,[(31, 4413832186332)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,2277158873110,0,18734677645117,[(159, 3789911144173),(63, 5149470884054)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,1058822537976,0,8987986964045,[(159, 12318265490111),(95, 5149470884054)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,517406660237,0,4656659942133,[(223, 4331327021912),(191, 14078017702984),(127, 5885109581776)],[255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5501645548902,0,35062411740585,[(13, 2069626640948)],[269,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,2698906754541,0,21048717768780,[(269, 14013693971805),(15, 2587033301185)],[271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,3036806788334,0,23076117971538,[(271, -2027400202758),(31, 3104439961422)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,2157490876802,0,18333465745931,[(271, 3248495266434),(47, 3104439961422)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2495390910595,0,20698765982482,[(303, -2365300236551),(287, 3789911144173),(63, 3621846621659)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,1277054575461,0,10757852481427,[(287, 12318265490111),(95, 3621846621659)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,735638697722,0,6620748279498,[(351, 4331327021912),(319, 14078017702984),(127, 4139253281896)],[383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,2301168090612,0,18950760602635,[(287, 5149470884054),(159, 3621846621659)],[415,447,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,1759752212873,0,15837769915857,[(415, 4331327021912),(319, 5885109581776),(191, 4139253281896)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,541415877739,0,4872742899651,[(415, 14078017702984),(351, 5885109581776),(223, 4139253281896)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 4872742899651),(447, 15837769915857),(383, 6620748279498),(255, 4656659942133)],[511]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(34, 504, 432245467286564),(33, 92, -398797181302745),(32, 141, -1868631549688705),(31, 32, -545114819447301),(30, 156, -965194076071926),(29, 35, -370046541107662),(28, 70, -1340019362747459),(27, 21, -361735407278753),(26, 21, -460671961266548),(25, 10, -193572585180822),(24, 2, -53129481824670),(23, 115, -584902255500772),(22, 25, -243592554652830),(21, 39, -695488380913393),(20, 11, -232422059584136),(19, 51, -603287774569301),(18, 9, -90749781477318),(17, 14, -218764007836671),(16, 3, -41703827015881),(15, 28, -648940528668672),(14, 6, -122142519924167),(13, 11, -234796614337913),(12, 3, -59361006855436),(11, 11, -280974213633788),(10, 3, -68100110208976),(9, 8, -189166757709242),(8, 2, -57268735106566),(7, 3, -45901633574004),(6, 1, -20916068519754),(5, 3, -65857997388304),(4, 1, -25822630165330),(3, 2, -33509186051415),(2, 1, -17886711097377),(1, 1, -20917857032004),(0, 1, -20726129584182)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,49,[]⟩,⟨3,25,[]⟩]
def batchB003 : List Choice := [⟨5,7,[]⟩,⟨7,6,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,0,[]⟩,⟨119,3,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01140

namespace NOTTKernel.R01140
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01140
