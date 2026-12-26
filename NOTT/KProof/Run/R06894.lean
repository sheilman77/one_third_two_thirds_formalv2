import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012221399104,[],[[240729785917000000,4,3,4],[37963510704150000,7,4,5],[1389053211245000000000,5,5,7],[120364892958500000000,25,7,20,173],[15276748880000000,1,0],[15276748880000000,1,1],[15276748880000000,1,2],[15276748880000000,1,3],[15276748880000000,1,4],[15276748880000000,1,5],[15276748880000000,1,6],[15276748880000000,1,7]]⟩
def wire : List Int := (([8,1,-18693791394043,22,0,0,0,2419519258272,0,0,1,1,1,2417991583384,0,1,0,1527674888,2,1,1,2417991583384,0,1,0,1527674888,3,2,1,2591715192644,0,2,2,-347447218520,1,-347447218520,5,2,1,4924351462441,0,1,1,-5012719758114,7,3,1,5098075071701] ++ [0,2,5,-521170827780,3,-7519079637171,11,3,1,7638374439,0,1,3,7752230454615,15,4,1,2513998253496,0,2,11,-10025439516228,7,10336307272820,21,3,1,2414936233609,0,1,5,7528245686496,23,4,1,2588659842869,0,2,21,-694894437040,7,10037660915328,31,5,1,4583024664,0,2]) ++ ([23,12920384091025,15,12547076144160,37,3,1,5941068435478,0,1,5,-3050150919111,39,4,1,6114792044738,0,2,37,-694894437040,7,-4066867892148,47,5,1,3530715226533,0,2,39,12920384091025,15,-5083584865185,53,4,1,3431653206646,0,2,37,10037660915328,21,-4066867892148,55,5,1,3605376815906,0,3] ++ ([53,-868618046300,39,12547076144160,23,-5083584865185,63,6,1,1021299997701,0,3,55,15504460909230,47,15056491372992,31,-6100301838222,95,6,1,3055349776,0,1,31,9166049328,127,7,1,1019772322813,0,2,95,-7117018811259,63,10693724216,175,6,1,2510942903720,0,1,47,6118633936878,191,7,1,1527674888] ++ [0,2,175,17565906601824,63,7138406259691,255,8,1,0,0,2,191,12221399104,127,8158178582504])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255],22,255,-18693791394043,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2419519258272,0,10978273359488,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩] [⟨1,2417991583384,0,10976745684600,[(0, 1527674888)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,2417991583384,0,10976745684600,[(0, 1527674888)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,2591715192644,0,11324192903120,[(2, -347447218520),(1, -347447218520)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4924351462441,0,20804061161054,[(1, -5012719758114)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5098075071701,0,23933709237553,[(5, -521170827780),(3, -7519079637171)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,7638374439,0,3571962448505,[(3, 7752230454615)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2513998253496,0,13597401964733,[(11, -10025439516228),(7, 10336307272820)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2414936233609,0,13275815474558,[(5, 7528245686496)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2588659842869,0,13970709911598,[(21, -694894437040),(7, 10037660915328)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4583024664,0,1050325820573,[(23, 12920384091025),(15, 12547076144160)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,5941068435478,0,31824131437053,[(5, -3050150919111)],[37,39,47,53,55,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,6114792044738,0,35127503122812,[(37, -694894437040),(7, -4066867892148)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,3530715226533,0,22207119031787,[(39, 12920384091025),(15, -5083584865185)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3431653206646,0,21786470521725,[(37, 10037660915328),(21, -4066867892148)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,3605376815906,0,22655088568025,[(53, -868618046300),(39, 12547076144160),(23, -5083584865185)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1021299997701,0,7150627658795,[(55, 15504460909230),(47, 15056491372992),(31, -6100301838222)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3055349776,0,1041159771245,[(31, 9166049328)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,1019772322813,0,8158178582504,[(95, -7117018811259),(63, 10693724216)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2510942903720,0,17578128000928,[(47, 6118633936878)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1527674888,0,12221399104,[(175, 17565906601824),(63, 7138406259691)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 12221399104),(127, 8158178582504)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(21, 74, 88075619443153),(20, 37, 60716511373947),(19, 9, -124623704129385),(18, 37, -274945691250290),(17, 9, -38563627042575),(16, 28, -172628319184432),(15, 10, -189941103041848),(14, 2, -36961079163973),(13, 9, -179691409561287),(12, 4, -116994367964605),(11, 1, -26755134396380),(10, 9, -38646121486527),(9, 4, -64102384936570),(8, 1, -16176737790773),(7, 5, -88960653634857),(6, 2, -22574960966120),(5, 3, -77343735454741),(4, 1, -23704983477269),(3, 2, -38079421875350),(2, 1, -18692263719155),(1, 1, -18692263719155),(0, 1, -18693791394043)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,27,[]⟩,⟨3,23,[]⟩,⟨5,9,[]⟩]
def batchB004 : List Choice := [⟨7,7,[]⟩,⟨11,24,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06894

namespace NOTTKernel.R06894
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06894
