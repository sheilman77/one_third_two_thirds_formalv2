import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005195162619,[],[[154681210342200000,2,1,2],[74671053445700000,3,6,7,6],[30660410518550000,7,7,8],[309362420684400000,6,8],[5772402910000000,1,0],[5772402910000000,1,1],[5772402910000000,1,2],[5772402910000000,1,3],[5772402910000000,1,4],[5772402910000000,1,5],[5772402910000000,1,6],[5772402910000000,1,7],[5772402910000000,1,8]]⟩
def wire : List Int := (([9,7,-28487122453443,30,0,0,0,3098819369460,0,0,1,1,0,3098242129169,0,1,0,577240291,2,1,0,4617922325,0,1,0,3094201447135,3,2,1,4040682034,0,2,2,1154480582,1,6188402894270,5,2,1,7241060650398,0,1,1,-8285637042458,7,3,1,4146859203263] ++ ([0,2,5,9282604341405,3,-12428455563687,15,4,1,4215726042677,0,1,7,-275467357656,23,4,1,4146281962972,0,1,7,2308961164,31,5,1,4215148802386,0,2,23,-344334197070,15,2886201455,47,5,1,4215148802386,0,1,15,2886201455,63,6,1,4214571562095,0,2,47,3463441746] ++ [31,3463441746,79,5,1,3398994188225,0,1,15,4083659272260,95,6,1,3398416947934,0,2,79,3463441746,31,4900391126712,111,6,1,3398416947934,0,2,79,3463441746,47,4900391126712,127,7,1,3397839707643,0,3,111,4040682037,95,4040682037,63,5717122981164,191,7,1,1132599300968,0,1])) ++ (([63,21573805827889,255,8,1,315867446516,0,2,191,6533854835616,127,24655778089016,261,3,1,6925193203882,0,1,5,947602339548,263,4,1,3830991756747,0,2,261,12376805788540,7,1263469786064,271,5,1,3899858596161,0,2,263,-344334197070,15,1579337232580,279,5,1,3830414516456,0,2,263,2886201455] ++ [23,1579337232580,287,6,1,3899281355870,0,3,279,-413201036484,271,3463441746,31,1895204679096,303,6,1,3899281355870,0,2,271,3463441746,47,1895204679096,319,7,1,3898704115579,0,3,303,4040682037,287,4040682037,63,2211072125612,335,6,1,3083126741709,0,2,271,4900391126712,79,1895204679096,351,7]) ++ ([1,3082549501418,0,3,335,4040682037,287,5717122981164,95,2211072125612,367,7,1,3082549501418,0,3,335,4040682037,303,5717122981164,111,2211072125612,383,8,1,3081972261127,0,4,367,4617922328,351,4617922328,319,6533854835616,127,2526939572128,447,8,1,816731854452,0,2,319,24655778089016,191,2526939572128,511,9] ++ [1,0,0,3,447,7350586690068,383,27737750350143,255,2842807018644])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511],30,511,-28487122453443,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3098819369460,0,21278806252019,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,3098242129169,0,24371853218572,[(0, 577240291)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,4617922325,0,18184604804884,[(0, 3094201447135)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4040682034,0,18183450324302,[(2, 1154480582),(1, 6188402894270)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,7241060650398,0,39894510229394,[(1, -8285637042458)],[5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4146859203263,0,30611905887989,[(5, 9282604341405),(3, -12428455563687)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4215726042677,0,30956817325350,[(7, -275467357656)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4146281962972,0,30609596926825,[(7, 2308961164)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4215148802386,0,30953931123895,[(23, -344334197070),(15, 2886201455)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4215148802386,0,30953931123895,[(15, 2886201455)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4214571562095,0,30950467682149,[(47, 3463441746),(31, 3463441746)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,3398994188225,0,27506089231443,[(15, 4083659272260)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3398416947934,0,27502625789697,[(79, 3463441746),(31, 4900391126712)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3398416947934,0,27502625789697,[(79, 3463441746),(47, 4900391126712)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3397839707643,0,27498585107660,[(111, 4040682037),(95, 4040682037),(63, 5717122981164)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1132599300968,0,9376661854260,[(63, 21573805827889)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,315867446516,0,2842807018644,[(191, 6533854835616),(127, 24655778089016)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6925193203882,0,43976896414632,[(5, 947602339548)],[261,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3830991756747,0,31600090626092,[(261, 12376805788540),(7, 1263469786064)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3899858596161,0,32013868902867,[(263, -344334197070),(15, 1579337232580)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3830414516456,0,31597204424637,[(263, 2886201455),(23, 1579337232580)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3899281355870,0,32010405461121,[(279, -413201036484),(271, 3463441746),(31, 1895204679096)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3899281355870,0,32010405461121,[(271, 3463441746),(47, 1895204679096)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,3898704115579,0,32006364779084,[(303, 4040682037),(287, 4040682037),(63, 2211072125612)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,3083126741709,0,27746408954508,[(271, 4900391126712),(79, 1895204679096)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,3082549501418,0,27742368272471,[(335, 4040682037),(287, 5717122981164),(95, 2211072125612)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3082549501418,0,27742368272471,[(335, 4040682037),(303, 5717122981164),(111, 2211072125612)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3081972261127,0,27737750350143,[(367, 4617922328),(351, 4617922328),(319, 6533854835616),(127, 2526939572128)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,816731854452,0,7350586690068,[(319, 24655778089016),(191, 2526939572128)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 7350586690068),(383, 27737750350143),(255, 2842807018644)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,191,255,261,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(29, 209, 214404938584848),(28, 48, -344899532819788),(27, 128, -3292641432868251),(26, 26, -682435859259916),(25, 39, -1018235657251866),(24, 10, -265819357923315),(23, 39, -1220642001563794),(22, 10, -312340170930492),(21, 20, -625583114897149),(20, 7, -214973677154652),(19, 7, -217195887705212),(18, 4, -119693762655517),(17, 1, -35824579916062),(16, 33, -145126933283933),(15, 9, -108575332876770),(14, 24, -687094968064091),(13, 6, -174754399791791),(12, 9, -261115700005560),(11, 3, -88611822142375),(10, 9, -302739585327771),(9, 3, -100854141354790),(8, 6, -201916614948695),(7, 3, -100029471002695),(6, 3, -100862799959155),(5, 3, -100036397886187),(4, 1, -36772182255610),(3, 2, -47689908844608),(2, 1, -25392921006308),(1, 1, -28486545213152),(0, 1, -28487122453443)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,6,[2,3,4,5]⟩,⟨255,4,[1,2,3]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10317

namespace NOTTKernel.R10317
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10317
