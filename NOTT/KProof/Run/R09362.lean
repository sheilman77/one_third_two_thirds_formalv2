import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035870521861,[],[[129522864197100000,4,6,7],[2476167792988000000000,5,7,8],[3752435772054000,28,5,7,5],[24761677929880000000,32,8,100,997,9970,5],[39856135400000000,1,0],[39856135400000000,1,1],[39856135400000000,1,2],[39856135400000000,1,3],[39856135400000000,1,4],[39856135400000000,1,5],[39856135400000000,1,6],[39856135400000000,1,7],[39856135400000000,1,8]]⟩
def wire : List Int := (([9,7,-19291241151749,24,0,0,0,2512038314846,0,0,1,1,0,2508052701306,0,1,0,3985613540,2,1,0,2508052701306,0,1,0,3985613540,3,2,1,2504067087766,0,2,2,7971227080,1,7971227080,5,2,1,2504067087766,0,1,1,7971227080,7,3,1,2500081474226] ++ [0,2,5,11956840620,3,11956840620,11,3,1,2500081474226,0,1,3,11956840620,15,4,1,5066556298810,0,2,11,-10265899298336,7,-10265899298336,21,3,1,2594374119362,0,1,5,-270921094788,23,4,1,2590388505822,0,2,21,15942454160,7,-361228126384,31,5,1,5156863330406,0,2]) ++ ([23,-12832374122920,15,-451535157980,47,5,1,1310134913216,0,1,15,18782106927970,63,6,1,1400441944812,0,2,47,-541842189576,31,22538528313564,85,4,1,1200867218716,0,1,21,5574027602584,87,5,1,1196881605176,0,2,85,19928067700,23,6967534503230,95,6,1,3763356429760,0,2,87,-15398848947504] ++ ([31,8361041403876,127,7,1,6935044166,0,2,95,26294949699158,63,9754548304522,143,5,1,5063606868184,0,1,15,14747153130,159,6,1,5153913899780,0,2,143,-541842189576,31,17696583756,175,6,1,1307185482590,0,2,143,22538528313564,47,17696583756,191,7,1,1397492514186,0,3,175,-632149221172] ++ [159,26294949699158,63,20646014382,223,7,1,3760406999134,0,2,159,9754548304522,95,20646014382,255,8,1,3985613540,0,3,223,30051371084752,191,11148055205168,127,23595445008,511,9,1,0,0,1,255,35870521860])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,511],24,511,-19291241151749,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2512038314846,0,16290558134638,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,511]⟩] [⟨1,2508052701306,0,16286572521098,[(0, 3985613540)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,2508052701306,0,17581801163068,[(0, 3985613540)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend [⟨3,2504067087766,0,17573829935988,[(2, 7971227080),(1, 7971227080)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2504067087766,0,16278601294018,[(1, 7971227080)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2500081474226,0,17561873095368,[(5, 11956840620),(3, 11956840620)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2500081474226,0,17788379711448,[(3, 11956840620)],[11,15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5066556298810,0,28054279009784,[(11, -10265899298336),(7, -10265899298336)],[15,31,47,63,95,127,143,159,175,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2594374119362,0,16549522388806,[(5, -270921094788)],[21,23,31,63,85,87,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2590388505822,0,17923101221752,[(21, 15942454160),(7, -361228126384)],[23,31,63,87,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5156863330406,0,32352542584954,[(23, -12832374122920),(15, -451535157980)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1310134913216,0,9272172081814,[(15, 18782106927970)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1400441944812,0,9814014271390,[(47, -541842189576),(31, 22538528313564)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,1200867218716,0,10975494786222,[(21, 5574027602584)],[85,87,95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,1196881605176,0,10955566718522,[(85, 19928067700),(23, 6967534503230)],[87,95,127,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3763356429760,0,26354415666026,[(87, -15398848947504),(31, 8361041403876)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6935044166,0,59465966868,[(95, 26294949699158),(63, 9754548304522)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5063606868184,0,33090304819420,[(15, 14747153130)],[143,159,175,191,223,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5153913899780,0,37478875426186,[(143, -541842189576),(31, 17696583756)],[159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1307185482590,0,10551776505856,[(143, 22538528313564),(47, 17696583756)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,1397492514186,0,11183925727028,[(175, -632149221172),(159, 26294949699158),(63, 20646014382)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,3760406999134,0,30087241606612,[(159, 9754548304522),(95, 20646014382)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,3985613540,0,35870521860,[(223, 30051371084752),(191, 11148055205168),(127, 23595445008)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 35870521860)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255]⟩
def initial : Sparse.Cells := [(23, 94, 366110624631494),(22, 94, 362738795576654),(21, 28, -638887004612262),(20, 38, -289576891857822),(19, 10, -88566872796350),(18, 14, -429815575640892),(17, 5, -147592398078575),(16, 28, 25477531417074),(15, 14, -345924149436026),(14, 5, -64506041465149),(13, 1, -13976177803333),(12, 14, -133291291198420),(11, 5, -53755599204375),(10, 9, -279673235868241),(9, 4, -78419929742436),(8, 1, -19550205405917),(7, 5, -147666133844225),(6, 2, -38534654941018),(5, 3, -57801982411527),(4, 1, -19279284311129),(3, 2, -38558568622258),(2, 1, -19287255538209),(1, 1, -19287255538209),(0, 1, -19291241151749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨85,2,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09362

namespace NOTTKernel.R09362
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09362
