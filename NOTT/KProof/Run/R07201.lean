import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,85],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021411937648,[],[[365554991799400000,4,3,4],[73939577074600000,2,5,6],[736728486919000000000,5,4,6],[206446502679750000000,25,7,20,173],[26764922060000000,1,0],[26764922060000000,1,1],[26764922060000000,1,2],[26764922060000000,1,3],[26764922060000000,1,4],[26764922060000000,1,5],[26764922060000000,1,6],[26764922060000000,1,7]]⟩
def wire : List Int := (([8,1,-33436196767075,21,0,0,0,4150341991241,0,0,1,1,1,4147665499035,0,1,0,2676492206,2,1,1,4147665499035,0,1,0,2676492206,3,2,1,4411113040859,0,2,2,-526895083648,1,-526895083648,5,2,1,5147841527778,0,1,1,-2000352057486,7,3,1,5411289069602] ++ [0,2,5,-790342625472,3,-3000528086229,11,3,1,486762596630,0,1,3,11773051332687,15,4,1,1486938625373,0,2,11,-4000704114972,7,15697401776916,21,3,1,7061133945699,0,1,5,-5739877253763,23,4,1,7324581487523,0,2,21,-1053790167296,7,-7653169671684,31,5,1,3400231043294,0,2]) ++ ([23,19621752221145,15,-9566462089605,47,5,1,5470591675,0,1,15,7407340168490,63,6,1,1918763009596,0,2,47,-11479754507526,31,8888808202188,85,4,1,9273977481904,0,1,21,-8851374144820,87,5,1,9537425023728,0,2,85,-1317237709120,23,-11064217681025,95,6,1,5613074579499,0,2,87,23546102665374] ++ ([31,-13277061217230,127,7,1,4131606545801,0,2,95,10370276235886,63,-15489904753435,213,5,1,5142370936103,0,1,85,20658032729005,215,6,1,5405818477927,0,2,213,-1580685250944,87,24789639274806,223,7,1,1481468033698,0,2,215,27470453109603,95,28921245820607,255,8,1,0,0,2,223,11851744269584] ++ [127,33052852366408])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255],21,255,-33436196767075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4150341991241,0,20738661900210,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩] [⟨1,4147665499035,0,20735985408004,[(0, 2676492206)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend [⟨2,4147665499035,0,20735985408004,[(0, 2676492206)],[2,3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩] [⟨3,4411113040859,0,21262880491652,[(2, -526895083648),(1, -526895083648)],[3,7,11,15,23,31,47,63,87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5147841527778,0,28397592425381,[(1, -2000352057486)],[5,7,15,21,23,31,47,63,85,87,95,127,213,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5411289069602,0,29187935050853,[(5, -790342625472),(3, -3000528086229)],[7,15,23,31,47,63,87,95,127,215,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,486762596630,0,9489829158965,[(3, 11773051332687)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1486938625373,0,13490533273937,[(11, -4000704114972),(7, 15697401776916)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,7061133945699,0,45019717869010,[(5, -5739877253763)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,7324581487523,0,46073508036306,[(21, -1053790167296),(7, -7653169671684)],[23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3400231043294,0,26451755815161,[(23, 19621752221145),(15, -9566462089605)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5470591675,0,6083193105447,[(15, 7407340168490)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,1918763009596,0,17562947612973,[(47, -11479754507526),(31, 8888808202188)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,9273977481904,0,58399544857248,[(21, -8851374144820)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,9537425023728,0,64111836653993,[(85, -1317237709120),(23, -11064217681025)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5613074579499,0,40772990090191,[(87, 23546102665374),(31, -13277061217230)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,4131606545801,0,33052852366408,[(95, 10370276235886),(63, -15489904753435)],[127,255]⟩]) (HAppend.hAppend (List.replicate 85 (default : Site)) (HAppend.hAppend [⟨17,5142370936103,0,37741512128243,[(85, 20658032729005)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,5405818477927,0,39322197379187,[(213, -1580685250944),(87, 24789639274806)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1481468033698,0,11851744269584,[(215, 27470453109603),(95, 28921245820607)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 11851744269584),(127, 33052852366408)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,213,215,223]⟩
def initial : Sparse.Cells := [(20, 48, 101119023470580),(19, 20, -141015707898222),(18, 6, -177931962658790),(17, 1, -29367091001933),(16, 28, -920380020282302),(15, 14, -532803905385548),(14, 5, -270932382779943),(13, 1, -50025123730938),(12, 14, -315901315651068),(11, 5, -78393331955725),(10, 9, -260108484977405),(9, 4, -175333150615785),(8, 1, -41173749586118),(7, 5, -115430032798175),(6, 2, -44374728051660),(5, 3, -110146101847319),(4, 1, -35433872332355),(3, 2, -67920830717034),(2, 1, -33433520274869),(1, 1, -33433520274869),(0, 1, -33436196767075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,42,[]⟩,⟨2,40,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,21,[]⟩,⟨15,10,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]
def batchB009 : List Choice := [⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R07201

namespace NOTTKernel.R07201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,85],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07201
