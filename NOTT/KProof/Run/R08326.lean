import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004026702360,[],[[432636195565000000,0,3,4],[520850825871200000,0,4,5],[1231194480960000000,1,6],[3430170131320000000,1,7],[5033377950000000,1,0],[5033377950000000,1,1],[5033377950000000,1,2],[5033377950000000,1,3],[5033377950000000,1,4],[5033377950000000,1,5]]⟩
def wire : List Int := (([8,7,-7436381359637,25,0,0,0,469156487998,0,0,1,1,0,468653150203,0,1,0,503337795,2,1,0,468653150203,0,1,0,503337795,3,2,1,468149812408,0,2,2,1006675590,1,1006675590,5,2,1,468149812408,0,1,1,1006675590,7,3,1,467646474613] ++ ([0,2,5,1510013385,3,1510013385,11,3,1,467646474613,0,1,3,1510013385,15,4,1,467143136818,0,2,11,2013351180,7,2013351180,21,3,1,467646474613,0,1,5,4327871969035,23,4,1,467143136818,0,2,21,2013351180,7,4328375306830,31,5,1,466639799023,0,2] ++ [23,2516688975,15,2516688975,37,3,1,467646474613,0,1,5,5210018272097,39,4,1,467143136818,0,2,37,2013351180,7,5210521609892,47,5,1,466639799023,0,2,39,2516688975,15,5211024947687,53,4,1,467143136818,0,2,37,4328375306830,21,2013351180,55,5,1,466639799023,0,3])) ++ ([53,2516688975,39,4328878644625,23,2516688975,63,6,1,466136461228,0,3,55,3020026770,47,3020026770,31,3020026770,85,4,1,344527026517,0,1,21,492477792384,87,5,1,344023688722,0,2,85,2516688975,23,615597240480,95,6,1,343520350927,0,2,87,3020026770,31,738716688576,117,5] ++ ([1,344023688722,0,2,85,2516688975,53,615597240480,119,6,1,343520350927,0,3,117,3020026770,87,3020026770,55,738716688576,127,7,1,343017013132,0,3,119,3523364565,95,3523364565,63,861836136672,191,7,1,123119448096,0,1,63,2401119091924,255,8,1,0,0,2,191,984955584768] ++ [127,2744136105056])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,191,255],25,255,-7436381359637,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,469156487998,0,3396644770387,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,191,255]⟩] [⟨1,468653150203,0,3396141432592,[(0, 503337795)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,191,255]⟩]) (HAppend.hAppend [⟨2,468653150203,0,3396141432592,[(0, 503337795)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend [⟨3,468149812408,0,3395134757002,[(2, 1006675590),(1, 1006675590)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,468149812408,0,3395134757002,[(1, 1006675590)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,467646474613,0,3393624743617,[(5, 1510013385),(3, 1510013385)],[7,15,23,31,39,47,55,63,87,95,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,467646474613,0,3393624743617,[(3, 1510013385)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,467143136818,0,3391611392437,[(11, 2013351180),(7, 2013351180)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,467646474613,0,3245673977750,[(5, 4327871969035)],[21,23,31,53,55,63,85,87,95,117,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,467143136818,0,3366276736871,[(21, 2013351180),(7, 4328375306830)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,466639799023,0,3389094703462,[(23, 2516688975),(15, 2516688975)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,467646474613,0,3393624743617,[(5, 5210018272097)],[37,39,47,53,55,63,117,119,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,467143136818,0,3391611392437,[(37, 2013351180),(7, 5210521609892)],[39,47,55,63,119,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,466639799023,0,3389094703462,[(39, 2516688975),(15, 5211024947687)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,467143136818,0,3366276736871,[(37, 4328375306830),(21, 2013351180)],[53,55,63,117,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,466639799023,0,3389094703462,[(53, 2516688975),(39, 4328878644625),(23, 2516688975)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,466136461228,0,3386074676692,[(55, 3020026770),(47, 3020026770),(31, 3020026770)],[63,127,191,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,344527026517,0,2753196185366,[(21, 492477792384)],[85,87,95,117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,344023688722,0,2750679496391,[(85, 2516688975),(23, 615597240480)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,343520350927,0,2747659469621,[(87, 3020026770),(31, 738716688576)],[95,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨20,344023688722,0,2750679496391,[(85, 2516688975),(53, 615597240480)],[117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,343520350927,0,2747659469621,[(117, 3020026770),(87, 3020026770),(55, 738716688576)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,343017013132,0,2744136105056,[(119, 3523364565),(95, 3523364565),(63, 861836136672)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,123119448096,0,984955584768,[(63, 2401119091924)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(191, 984955584768),(127, 2744136105056)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,191]⟩
def initial : Sparse.Cells := [(24, 88, 66850649110670),(23, 28, -7203197871436),(22, 60, -118173075694758),(21, 18, -12522659223486),(20, 3, -2382274208260),(19, 14, -55460043518860),(18, 5, -12569560038086),(17, 1, -2614521584833),(16, 28, -74434532445308),(15, 10, -4982152077060),(14, 2, -1001463793362),(13, 9, -19982907306000),(12, 4, -8891358891900),(11, 1, -2224853074155),(10, 9, -49554033811808),(9, 4, -12419944104148),(8, 1, -3106999377217),(7, 5, -37156739908435),(6, 2, -14866722665734),(5, 3, -22300083998601),(4, 1, -7434871346252),(3, 2, -14869742692504),(2, 1, -7435878021842),(1, 1, -7435878021842),(0, 1, -7436381359637)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,49,[]⟩,⟨5,24,[]⟩,⟨7,17,[]⟩]
def batchB003 : List Choice := [⟨11,25,[]⟩,⟨15,9,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08326

namespace NOTTKernel.R08326
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08326
