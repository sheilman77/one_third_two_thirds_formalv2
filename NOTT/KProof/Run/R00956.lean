import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019965059595,[],[[50000000000000000,7,4,5],[2039971064815000000000,5,5,8],[148001446759250000000,26,8,20,177],[22183399550000000,1,0],[22183399550000000,1,1],[22183399550000000,1,2],[22183399550000000,1,3],[22183399550000000,1,4],[22183399550000000,1,5],[22183399550000000,1,6],[22183399550000000,1,7],[22183399550000000,1,8]]⟩
def wire : List Int := (([9,4,-24657483865432,28,0,0,0,2979993994780,0,0,1,1,1,2977775654825,0,1,0,2218339955,2,1,1,2977775654825,0,1,0,2218339955,3,2,1,6258278379685,0,2,2,-6561005449720,1,-6561005449720,5,2,1,2975557314870,0,1,1,4436679910,7,3,1,6256060039730] ++ ([0,2,5,-9841508174580,3,6655019865,9,2,1,2975557314870,0,1,1,4436679910,11,3,1,6256060039730,0,2,9,-9841508174580,3,6655019865,13,3,1,2973338974915,0,2,9,6655019865,5,6655019865,15,4,1,6253841699775,0,3,13,-13122010899440,11,8873359820,7,8873359820,23,4] ++ [1,11091699775,0,1,7,24979873359820,31,5,1,8873359820,0,2,23,11091699775,15,31224841699775,35,3,1,7176117910100,0,1,3,-2753518591245,39,4,1,7173899570145,0,2,35,8873359820,7,-3671358121660,43,4,1,7173899570145,0,2,35,8873359820,11,-3671358121660,47,5,1,7171681230190])) ++ ([0,3,43,11091699775,39,11091699775,15,-4589197652075,55,5,1,928931230190,0,2,39,31224841699775,23,-4589197652075,63,6,1,926712890235,0,3,55,13310039730,47,37469810039730,31,-5507037182490,95,6,1,6655019865,0,1,31,13310039730,127,7,1,924494550280,0,2,95,-6424876712905,63,15528379685] ++ ([159,6,1,6655019865,0,1,31,13310039730,191,7,1,924494550280,0,2,159,-6424876712905,63,15528379685,223,7,1,4436679910,0,2,159,15528379685,95,15528379685,255,8,1,922276210325,0,3,223,-7342716243320,191,17746719640,127,17746719640,319,7,1,4436679910,0,1,63,6455933472275] ++ [383,8,1,2218339955,0,2,319,17746719640,127,7378209682600,447,8,1,2218339955,0,2,319,17746719640,191,7378209682600,511,9,1,0,0,3,447,19965059595,383,19965059595,255,8300485892925])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447,511],28,511,-24657483865432,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2979993994780,0,16142719973900,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend [⟨1,2977775654825,0,16140501633945,[(0, 2218339955)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩] [⟨2,2977775654825,0,19423222698760,[(0, 2218339955)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,6258278379685,0,25984228148480,[(2, -6561005449720),(1, -6561005449720)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2975557314870,0,16136064954035,[(1, 4436679910)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6256060039730,0,25977573128615,[(5, -9841508174580),(3, 6655019865)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2975557314870,0,19096093889220,[(1, 4436679910)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6256060039730,0,32220323128615,[(9, -9841508174580),(3, 6655019865)],[11,15,31,43,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2973338974915,0,19089438869355,[(9, 6655019865),(5, 6655019865)],[13,15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6253841699775,0,32211449768795,[(13, -13122010899440),(11, 8873359820),(7, 8873359820)],[15,31,47,63,95,127,159,191,223,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,11091699775,0,997699768795,[(7, 24979873359820)],[23,31,55,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,8873359820,0,986608069020,[(23, 11091699775),(15, 31224841699775)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,7176117910100,0,37740670350835,[(3, -2753518591245)],[35,39,43,47,55,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7173899570145,0,37731796991015,[(35, 8873359820),(7, -3671358121660)],[39,47,55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7173899570145,0,43974546991015,[(35, 8873359820),(11, -3671358121660)],[43,47,63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,7171681230190,0,43963455291240,[(43, 11091699775),(39, 11091699775),(15, -4589197652075)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,928931230190,0,6506955291240,[(39, 31224841699775),(23, -4589197652075)],[55,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,926712890235,0,6493645251510,[(55, 13310039730),(47, 37469810039730),(31, -5507037182490)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,6655019865,0,973298029290,[(31, 13310039730)],[95,127,223,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,924494550280,0,7398174742195,[(95, -6424876712905),(63, 15528379685)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,6655019865,0,973298029290,[(31, 13310039730)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,924494550280,0,7398174742195,[(159, -6424876712905),(63, 15528379685)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4436679910,0,957769649605,[(159, 15528379685),(95, 15528379685)],[223,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,922276210325,0,8300485892925,[(223, -7342716243320),(191, 17746719640),(127, 17746719640)],[255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4436679910,0,37711779235,[(63, 6455933472275)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,2218339955,0,19965059595,[(319, 17746719640),(127, 7378209682600)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,2218339955,0,19965059595,[(319, 17746719640),(191, 7378209682600)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 19965059595),(383, 19965059595),(255, 8300485892925)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,319,383,447]⟩
def initial : Sparse.Cells := [(27, 288, 639430772386764),(26, 85, 201246847024535),(25, 85, 201246847024535),(24, 37, 98350291385311),(23, 118, -745914317158606),(22, 22, -82249969386494),(21, 48, -251914137752256),(20, 11, -41295796869782),(19, 48, -251914137752256),(18, 11, -41295796869782),(17, 37, -140519247088864),(16, 8, -55462809017736),(15, 18, -657599882789906),(14, 5, -175847475709035),(13, 5, -175847475709035),(12, 2, -67939579132884),(11, 11, -41442207306812),(10, 3, -21971948851351),(9, 8, -269302267152986),(8, 2, -49288347651404),(7, 3, -96911568930811),(6, 1, -24650828845567),(5, 3, -96911568930811),(4, 1, -24650828845567),(3, 2, -62432541950394),(2, 1, -24655265525477),(1, 1, -24655265525477),(0, 1, -24657483865432)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,34,[]⟩]
def batchB002 : List Choice := [⟨3,39,[]⟩]
def batchB003 : List Choice := [⟨5,64,[]⟩]
def batchB004 : List Choice := [⟨7,54,[]⟩,⟨9,12,[]⟩,⟨11,10,[]⟩,⟨13,14,[]⟩]
def batchB008 : List Choice := [⟨15,13,[]⟩]
def hB009P00000_1 : List Nat := [1,2]
def batchB009 : List Choice := [⟨23,107,(HAppend.hAppend hB009P00000_1 [])⟩]
def batchB010 : List Choice := [⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB008) (HAppend.hAppend batchB009 batchB010)))⟩
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB009P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 14, 59536526447610425876516454509915873145330430034706972986400476009613242235612689642883893294841047771866212913588361593045225240412684564293891647955282181965650815792222667639297748145853934403454561804506271276059732419744142548669986975093128559169480798205023336716333235543205475168445472720341412177630367931983218130961269733181526463126671214427544651912519131647678568214358265659855334162205743300104440432866675066347114130278057048199780721705184324711437351274367590262528974875)] 6 8037219709084563479)]
theorem rootB009 : Sparse.beginGate view 23 = some sB009P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB009P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 6, 435285873873121377719818459957049323247097545371047977229601002561819672781734679326025023572102808441954124399868349860333973895544606049233685678291108867113488240991141811696162043916358891347080537247771)] 2 456863),(Sparse.frame 126 [(9007199254740992, 12, 12211535213849935568975260453950549980334031546167003502447711682851787347746621105793039233832375565578116559850018868264076889154076502129424670128101882604697239043587143775396774340075598697548613485712460282081724365446311802004710229009408198961630173262071267274720633708007640376976187356550039245418018754214364482894948535084683099499085610889210575098153436771160422360831209504600169893939868437063231758363)] 1 223),(Sparse.frame 127 [(9007199254740992, 14, 59536526447610425876516454509915873145330430034706972986400476009613242235612689642883893294841047771866212913588361593045225240412684564293891647955282181965650815792222667639297748145853934403454561804506271276059732419744142548669986975093128559169480798205023336716333235543205475168445472720341412177630367931983218130961269733181526463126671214427544651912519131647678568214358265659855334162205743300104440432866675066347114130278057048199780721705184324711437351274367590262528974875)] 4 1916222502967)]
theorem passB009P00000_1 : Sparse.Segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 :=
  FilterStep.segment view sB009P00000_0 0 hB009P00000_1 sB009P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB009P00000_2 : Sparse.Segment view sB009P00000_1 96 [] [] 107 :=
  FilterStep.segment view sB009P00000_1 96 [] [] 11 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 23 rootB009 (Sparse.join passB009P00000_1 passB009P00000_2)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB008) (Sparse.both passB009 passB010)))
end NOTTKernel.R00956

namespace NOTTKernel.R00956
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00956
