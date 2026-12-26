import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006530415992,[],[[109747182221000000,3,3,4,3],[44512640888950000,7,4,5],[27111179299800000000,1,7],[1740962460914000000000,5,5,7],[8163019990000000,1,0],[8163019990000000,1,1],[8163019990000000,1,2],[8163019990000000,1,3],[8163019990000000,1,4],[8163019990000000,1,5],[8163019990000000,1,6]]⟩
def wire : List Int := (([8,2,-23439109297719,23,0,0,0,2716832043971,0,0,1,1,0,2818080621438,0,1,0,-101248577467,2,1,1,2716015741972,0,1,0,816301999,3,2,1,5664588469648,0,2,2,-5897145455352,1,-5693015696420,5,2,1,2817264319439,0,1,1,1632603998,7,3,1,5663772167649] ++ [0,2,5,-8539523544630,3,2448905997,9,2,1,1617727617764,0,1,1,2400706007348,11,3,1,4464235465974,0,2,9,-8539523544630,3,3601059011022,13,3,1,1616911315765,0,2,9,2448905997,5,3601059011022,15,4,1,4463419163975,0,3,13,-11386031392840,11,3265207996,7,4801412014696,23,4]) ++ ([1,1202801909671,0,1,7,17843881031912,31,5,1,2448905997,0,2,23,6001765018370,15,22304851289890,35,3,1,6633111334716,0,1,3,-2905568595204,39,4,1,6632295032717,0,2,35,3265207996,7,-3874091460272,43,4,1,5432758331042,0,2,35,4801412014696,11,-3874091460272,47,5,1,5431942029043] ++ ([0,3,43,4081509995,39,6001765018370,15,-4842614325340,55,5,1,2171324774739,0,2,39,22304851289890,23,-4842614325340,63,6,1,970971771065,0,3,55,7202118022044,47,26765821547868,31,-5811137190408,95,6,1,1632603998,0,1,31,4897811994,127,7,1,970155469066,0,2,95,-6779660055476,63,5714113993] ++ [175,6,1,4461786559977,0,1,47,5820932814396,191,7,1,816301999,0,2,175,31226791805846,63,6791088283462,255,8,1,0,0,2,191,6530415992,127,7761243752528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255],23,255,-23439109297719,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2716832043971,0,14207207741974,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] [⟨1,2818080621438,0,14308456319441,[(0, -101248577467)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,2716015741972,0,18937431009973,[(0, 816301999)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,5664588469648,0,24834576465325,[(2, -5897145455352),(1, -5693015696420)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2817264319439,0,15506360417118,[(1, 1632603998)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5663772167649,0,24832127559328,[(5, -8539523544630),(3, 2448905997)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1617727617764,0,11907750312093,[(1, 2400706007348)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4464235465974,0,23294598006932,[(9, -8539523544630),(3, 3601059011022)],[11,15,31,43,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1616911315765,0,11905301406096,[(9, 2448905997),(5, 3601059011022)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4463419163975,0,23291332798936,[(13, -11386031392840),(11, 3265207996),(7, 4801412014696)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1202801909671,0,6988246527416,[(7, 17843881031912)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,2448905997,0,986481509046,[(23, 6001765018370),(15, 22304851289890)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6633111334716,0,36307853219384,[(3, -2905568595204)],[35,39,43,47,55,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,6632295032717,0,36304588011388,[(35, 3265207996),(7, -3874091460272)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,5432758331042,0,33567521757317,[(35, 4801412014696),(11, -3874091460272)],[43,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5431942029043,0,33563440247322,[(43, 4081509995),(39, 6001765018370),(15, -4842614325340)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2171324774739,0,13999736721498,[(39, 22304851289890),(23, -4842614325340)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,970971771065,0,6797618699454,[(55, 7202118022044),(47, 26765821547868),(31, -5811137190408)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1632603998,0,981583697052,[(31, 4897811994)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,970155469066,0,7761243752528,[(95, -6779660055476),(63, 5714113993)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,4461786559977,0,31233322221838,[(47, 5820932814396)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,816301999,0,6530415992,[(175, 31226791805846),(63, 6791088283462)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 6530415992),(127, 7761243752528)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(22, 103, 137062478982618),(21, 55, 137237742754171),(20, 18, -439138949263006),(19, 48, -373074136772457),(18, 11, -61733471403817),(17, 37, -236975826976145),(16, 8, -106751962661748),(15, 18, -543915739922134),(14, 5, -147445268977612),(13, 5, -166637856204412),(12, 2, -64379949213086),(11, 11, -61787347335751),(10, 3, -37110519930766),(9, 8, -221120932779215),(8, 2, -41074869222007),(7, 3, -81045869413102),(6, 1, -21139651867838),(5, 3, -90642163026502),(4, 1, -23538725271188),(3, 2, -58568812022678),(2, 1, -23438292995720),(1, 1, -23540357875186),(0, 1, -23439109297719)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,12,[]⟩,⟨5,21,[]⟩,⟨7,12,[]⟩,⟨9,25,[]⟩]
def batchB005 : List Choice := [⟨11,6,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,17,[]⟩,⟨31,9,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R05446

namespace NOTTKernel.R05446
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05446
