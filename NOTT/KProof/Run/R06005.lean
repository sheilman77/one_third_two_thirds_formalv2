import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,13,511],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067264149220,[],[[25000000000000000,7,7,8],[2500000000000000000000,5,8,9],[2500000000000000,12,5,8],[2500000000000000000,27,10450],[67264149220000000,1,0],[67264149220000000,1,1],[67264149220000000,1,2],[67264149220000000,1,3],[67264149220000000,1,4],[67264149220000000,1,5],[67264149220000000,1,6],[67264149220000000,1,7],[67264149220000000,1,8],[67264149220000000,1,9]]⟩
def wire : List Int := ((([10,6,-20115307073717,36,0,0,0,2567264149220,-15000000000000,0,1,1,0,2560537734298,-15000000000000,1,0,6726414922,2,1,1,2560537734298,0,1,0,6726414922,3,2,1,2553811319376,0,2,2,13452829844,1,13452829844,5,2,1,2553811319376,-15000000000000,1,1,13452829844,7,3,1,2547084904454] ++ [0,2,5,20179244766,3,20179244766,9,2,1,2553811319376,-15000000000000,1,1,13452829844,11,3,1,2547084904454,0,2,9,20179244766,3,20179244766,13,3,1,5668459904454,-15000000000000,2,9,-9343945755234,5,-9343945755234,15,4,1,5661733489532,0,3,13,26905659688,11,-12458594340312,7,-12458594340312,23,4]) ++ ([1,2540358489532,0,1,7,26905659688,31,5,1,5655007074610,0,2,23,-15573242925390,15,33632074610,39,4,1,40358489532,0,1,7,10026905659688,47,5,1,3155007074610,0,2,39,-15573242925390,15,12533632074610,55,5,1,33632074610,0,2,39,33632074610,23,12533632074610,63,6,1,3148280659688] ++ [0,3,55,-18687891510468,47,40358489532,31,15040358489532,87,5,1,2533632074610,0,1,23,33632074610,95,6,1,5648280659688,0,2,87,-18687891510468,31,40358489532,119,6,1,26905659688,0,2,87,15040358489532,55,40358489532,127,7,1,3141554244766,0,3,119,-21802540095546,95,17547084904454,63,47084904454])) ++ (([159,6,1,2526905659688,0,1,31,18768608489532,191,7,1,20179244766,0,2,159,17547084904454,63,21896709904454,223,7,1,2520179244766,0,2,159,47084904454,95,21896709904454,255,8,1,13452829844,0,3,223,20053811319376,191,53811319376,127,25024811319376,269,4,1,5661733489532,-15000000000000,1,13,26905659688] ++ [271,5,1,5655007074610,0,2,269,33632074610,15,33632074610,287,6,1,5648280659688,0,2,271,40358489532,31,40358489532,303,6,1,3148280659688,0,2,271,15040358489532,47,40358489532,319,7,1,3141554244766,0,3,303,47084904454,287,17547084904454,63,47084904454,351,7,1,5641554244766,0,2]) ++ ([287,47084904454,95,47084904454,383,8,1,3134827829844,0,3,351,20053811319376,319,53811319376,127,53811319376,415,7,1,2520179244766,0,2,287,21896709904454,159,47084904454,447,8,1,13452829844,0,3,415,20053811319376,319,25024811319376,191,53811319376,479,8,1,2513452829844,0,3,415,53811319376,351,25024811319376] ++ [223,53811319376,511,9,1,6726414922,0,4,479,22560537734298,447,60537734298,383,28152912734298,255,60537734298,1023,10,1,0,0,1,511,67264149220])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023],36,1023,-20115307073717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2567264149220,-15000000000000,13491327820710,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨1,2560537734298,-15000000000000,13484601405788,[(0, 6726414922)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2560537734298,0,13484601405788,[(0, 6726414922)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨3,2553811319376,0,13471148575944,[(2, 13452829844),(1, 13452829844)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2553811319376,-15000000000000,13471148575944,[(1, 13452829844)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2547084904454,0,13450969331178,[(5, 20179244766),(3, 20179244766)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2553811319376,-15000000000000,22213898575944,[(1, 13452829844)],[9,11,13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2547084904454,0,22193719331178,[(9, 20179244766),(3, 20179244766)],[11,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5668459904454,-15000000000000,34679219331178,[(9, -9343945755234),(5, -9343945755234)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5661733489532,0,34652313671490,[(13, 26905659688),(11, -12458594340312),(7, -12458594340312)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2540358489532,0,15924063671490,[(7, 26905659688)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5655007074610,0,36497306596880,[(23, -15573242925390),(15, 33632074610)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,40358489532,0,3424063671490,[(7, 10026905659688)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,3155007074610,0,22118681596880,[(39, -15573242925390),(15, 12533632074610)],[47,63,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,33632074610,0,3390431596880,[(39, 33632074610),(23, 12533632074610)],[55,63,119,127,191,255,319,383,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,3148280659688,0,22078323107348,[(55, -18687891510468),(47, 40358489532),(31, 15040358489532)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2533632074610,0,18390431596880,[(23, 33632074610)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,5648280659688,0,42078323107348,[(87, -18687891510468),(31, 40358489532)],[95,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,26905659688,0,3350073107348,[(87, 15040358489532),(55, 40358489532)],[119,127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3141554244766,0,25152613202894,[(119, -21802540095546),(95, 17547084904454),(63, 47084904454)],[127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,2526905659688,0,17728698107348,[(31, 18768608489532)],[159,191,223,255,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,20179244766,0,181613202894,[(159, 17547084904454),(63, 21896709904454)],[191,255,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2520179244766,0,20181613202894,[(159, 47084904454),(95, 21896709904454)],[223,255,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,13452829844,0,127801883518,[(223, 20053811319376),(191, 53811319376),(127, 25024811319376)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨24,5661733489532,-15000000000000,40273688671490,[(13, 26905659688)],[269,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,5655007074610,0,40240056596880,[(269, 33632074610),(15, 33632074610)],[271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨26,5648280659688,0,42078323107348,[(271, 40358489532),(31, 40358489532)],[287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,3148280659688,0,25199698107348,[(271, 15040358489532),(47, 40358489532)],[303,319,383,447,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨28,3141554244766,0,25152613202894,[(303, 47084904454),(287, 17547084904454),(63, 47084904454)],[319,383,447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,5641554244766,0,47652613202894,[(287, 47084904454),(95, 47084904454)],[351,383,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,3134827829844,0,28220176883518,[(351, 20053811319376),(319, 53811319376),(127, 53811319376)],[383,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,2520179244766,0,20181613202894,[(287, 21896709904454),(159, 47084904454)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,13452829844,0,127801883518,[(415, 20053811319376),(319, 25024811319376),(191, 53811319376)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,2513452829844,0,22627801883518,[(415, 53811319376),(351, 25024811319376),(223, 53811319376)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,6726414922,0,67264149220,[(479, 22560537734298),(447, 60537734298),(383, 28152912734298),(255, 60537734298)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨35,0,0,0,[(511, 67264149220)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(35, 504, 3996990456484472),(34, 504, 3963089325277592),(33, 92, -957466739560300),(32, 141, 807503734749975),(31, 32, -366103333588832),(30, 156, -2805232857297900),(29, 35, -1146921860956535),(28, 70, -1283843721913070),(27, 21, -392286474567455),(26, 21, -672286474567455),(25, 10, -312513608498870),(24, 2, -88824335848994),(23, 115, 435363669299625),(22, 25, -323377186397525),(21, 39, 61893394219861),(20, 11, -154165700963905),(19, 51, -1082861840250951),(18, 9, -67266471243195),(17, 14, -476283358044970),(16, 3, -60043232549661),(15, 28, -590066716089940),(14, 6, -52586465099322),(13, 11, -230620394348757),(12, 3, -30144128773491),(11, 11, -360620394348757),(10, 3, -60144128773491),(9, 8, -254025593395976),(8, 2, -88878147168370),(7, 3, -60224845752555),(6, 1, -35095127828951),(5, 3, -60224845752555),(4, 1, -35095127828951),(3, 2, -40190255657902),(2, 1, -20108580658795),(1, 1, -35108580658795),(0, 1, -35115307073717)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩]
def batchB002 : List Choice := [⟨5,94,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,10,[]⟩,⟨31,0,[]⟩,⟨39,13,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,0,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩]
def batchB030 : List Choice := [⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB030)))⟩
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB030 : batchB030.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB030)))
end NOTTKernel.R06005

namespace NOTTKernel.R06005
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,13,511],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06005
