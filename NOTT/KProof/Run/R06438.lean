import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000256508518,[],[[275867209195100000,0,1,2],[289968212194100000,0,2,3],[299579526593600000,0,3,4],[114284457490200000,0,5,6],[203005945270000000,27,7958],[366440740000000,1,0],[366440740000000,1,1],[366440740000000,1,2],[366440740000000,1,3],[366440740000000,1,4],[366440740000000,1,5],[366440740000000,1,6]]⟩
def wire : List Int := (([7,6,-4886153124179,18,0,0,0,203262453788,-1218035671620,0,1,1,0,203225809714,-1218035671620,1,0,36644074,2,1,1,203225809714,0,1,0,36644074,3,2,1,203189165640,0,2,2,73288148,1,73288148,5,2,1,203189165640,-1218035671620,1,1,2758745380099,7,3,1,203152521566] ++ [0,2,5,109932222,3,109932222,9,2,1,203189165640,-1218035671620,1,1,2899755410089,11,3,1,203152521566,0,2,9,109932222,3,2899792054163,13,3,1,203152521566,-1218035671620,2,9,2758782024173,5,109932222,15,4,1,203115877492,0,3,13,146576296,11,146576296,7,146576296,23,4]) ++ ([1,203115877492,0,1,7,2995941842232,31,5,1,203079233418,0,2,23,183220370,15,183220370,55,5,1,203079233418,0,1,23,183220370,63,6,1,203042589344,0,2,55,219864444,31,219864444,87,5,1,73288148,0,1,23,2158057521622,95,6,1,36644074,0,2] ++ [87,219864444,31,2361100110966,119,6,1,36644074,0,2,87,219864444,55,1218255536064,127,7,1,0,0,3,119,256508518,95,256508518,63,1421298125408]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,87,95,119,127],18,127,-4886153124179,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,203262453788,-1218035671620,1422067650962,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,87,95,119,127]⟩] [⟨1,203225809714,-1218035671620,1422031006888,[(0, 36644074)],[1,3,5,7,9,11,13,15,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,203225809714,0,1422031006888,[(0, 36644074)],[2,3,7,11,15,23,31,55,63,87,95,119,127]⟩] [⟨3,203189165640,0,1421957718740,[(2, 73288148),(1, 73288148)],[3,7,11,15,23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,203189165640,-1218035671620,1421957718740,[(1, 2758745380099)],[5,7,13,15,23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,203152521566,0,1421847786518,[(5, 109932222),(3, 109932222)],[7,15,23,31,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,203189165640,-1218035671620,1421957718740,[(1, 2899755410089)],[9,11,13,15,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,203152521566,0,1421847786518,[(9, 109932222),(3, 2899792054163)],[11,15,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,203152521566,-1218035671620,1421847786518,[(9, 2758782024173),(5, 109932222)],[13,15,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,203115877492,0,1421701210222,[(13, 146576296),(11, 146576296),(7, 146576296)],[15,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,203115877492,0,1218695264952,[(7, 2995941842232)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,203079233418,0,1421517989852,[(23, 183220370),(15, 183220370)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,203079233418,0,1218512044582,[(23, 183220370)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,203042589344,0,1421298125408,[(55, 219864444),(31, 219864444)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,73288148,0,476372962,[(23, 2158057521622)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,36644074,0,256508518,[(87, 219864444),(31, 2361100110966)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,36644074,0,256508518,[(87, 219864444),(55, 1218255536064)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(119, 256508518),(95, 256508518),(63, 1421298125408)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(17, 34, 6597133972724),(16, 6, 4307544106384),(15, 14, 7414795777883),(14, 3, 3562870404308),(13, 14, -25028509837615),(12, 3, -2910752499448),(11, 11, -22120835440383),(10, 3, -2911302160558),(9, 8, -19211548703895),(8, 2, -3790911556867),(7, 3, -5958753413382),(6, 1, -3204396741636),(5, 3, -11899127687254),(4, 1, -3345406771626),(3, 2, -9772086383914),(2, 1, -4886116480105),(1, 1, -6104152151725),(0, 1, -6104188795799)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,48,59,61,67,74,76,95]
def hB000P00000_2 : List Nat := [106,108,114,119,131,144,146,147,150,155,162]
def batchB000 : List Choice := [⟨2,163,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,57,[30,41,43,49,56]⟩]
def batchB002 : List Choice := [⟨5,42,[18,29,31,37]⟩,⟨7,17,[6,12]⟩,⟨9,24,[23]⟩]
def batchB005 : List Choice := [⟨11,12,[11]⟩,⟨13,12,[11]⟩,⟨15,7,[6]⟩,⟨23,4,[]⟩,⟨31,3,[2]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 13, 1798159413782302459834289078308858633683960754315366819022647895574758233232274046010480741351373623645491819549478448430047745081834842400443464581826024464706119315940051211726033655817009777308056497422187713575041505747261652289339518115558718185083619674448250996924114772829799882081300392636420902484695566698750369745667856404634283639343787652658188446348147968261923045270684195381814048117393177699282599953)] 9 19505869271979781353967196162)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(1125899906842624, 6, 994425039730761809844656503032415458143314638226393095842557570770263727957804698715367896430848385727328797364190482864646339609964262447338418306816055377095623497462677114657044933314750789632017)] 4 541295933451),(Sparse.frame 125 [(2251799813685248, 6, 13801760554013532094292783609084514716616450777531002978776757802010400601780825105292137598579440706592687007235805177716958817302702163704609803522309684942903759031649256324537570922002669404196945937)] 3 264304655),(Sparse.frame 126 [(1125899906842624, 12, 2237948207763170275801139511802604343481858646119056096341004533003011336036493872298125672012552246197195679897261234394731335525097451174393076995908589448884780429928110886956724582523503034164657784728592687180399354420567241612214836306350458189162366719594089691504805697980469497043942328311254499091708819104978505930422371165930722330904782928503784620569356594837973656030563466276999127057)] 5 1108780297271311),(Sparse.frame 127 [(281474976710656, 13, 1798159413782302459834289078308858633683960754315366819022647895574758233232274046010480741351373623645491819549478448430047745081834842400443464581826024464706119315940051211726033655817009777308056497422187713575041505747261652289339518115558718185083619674448250996924114772829799882081300392636420902484695566698750369745667856404634283639343787652658188446348147968261923045270684195381814048117393177699282599953)] 7 4650561635966248835079)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 163 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 67 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R06438

namespace NOTTKernel.R06438
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06438
