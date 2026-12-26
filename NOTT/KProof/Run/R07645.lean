import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004648057618,[],[[761383023980900000,0,3,4],[84729518250600000,0,5,6],[7694372888430000,7,0,1],[38471864442150000000,25,6,20,157],[6640082310000000,1,0],[6640082310000000,1,1],[6640082310000000,1,2],[6640082310000000,1,3],[6640082310000000,1,4],[6640082310000000,1,5],[6640082310000000,1,6]]⟩
def wire : List Int := (([7,1,-8632135836898,18,0,0,0,965328984601,0,0,1,1,1,3984049386,0,1,0,961344935215,2,1,1,1734102265213,0,1,0,-768773280612,3,2,1,772757329998,0,2,2,1922689870430,1,-1537546561224,5,2,1,3320041155,0,1,1,1328016462,7,3,1,772093321767] ++ [0,2,5,-2306319841836,3,1992024693,15,4,1,771429313536,0,1,7,2656032924,23,4,1,771429313536,0,1,7,7616486272733,31,5,1,770765305305,0,2,23,3320041155,15,3320041155,35,3,1,772093321767,0,1,3,1992024693,39,4,1,771429313536,0,2,35,2656032924]) ++ ([7,2656032924,47,5,1,770765305305,0,2,39,3320041155,15,3320041155,55,5,1,770765305305,0,2,39,7617150280964,23,3320041155,63,6,1,770101297074,0,3,55,3984049386,47,3984049386,31,3984049386,87,5,1,1328016462,0,1,23,4697801667876,95,6,1,664008231,0,2] ++ [87,3984049386,31,5467902964950,119,6,1,664008231,0,2,87,3984049386,55,4620607782444,127,7,1,0,0,3,119,4648057617,95,4648057617,63,5390709079518]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,35,39,47,55,63,87,95,119,127],18,127,-8632135836898,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,965328984601,0,4057022312824,[],[0,1,2,3,5,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩] [⟨1,3984049386,0,3095677377609,[(0, 961344935215)],[1,3,5,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,1734102265213,0,7325351098106,[(0, -768773280612)],[2,3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩] [⟨3,772757329998,0,5402661227676,[(2, 1922689870430),(1, -1537546561224)],[3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3320041155,0,3094349361147,[(1, 1328016462)],[5,7,15,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,772093321767,0,5400669202983,[(5, -2306319841836),(3, 1992024693)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,771429313536,0,5398013170059,[(7, 2656032924)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,771429313536,0,4628575881216,[(7, 7616486272733)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,770765305305,0,5394693128904,[(23, 3320041155),(15, 3320041155)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,772093321767,0,5400669202983,[(3, 1992024693)],[35,39,47,55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,771429313536,0,5398013170059,[(35, 2656032924),(7, 2656032924)],[39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,770765305305,0,5394693128904,[(39, 3320041155),(15, 3320041155)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,770765305305,0,4625255840061,[(39, 7617150280964),(23, 3320041155)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,770101297074,0,5390709079518,[(55, 3984049386),(47, 3984049386),(31, 3984049386)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨14,1328016462,0,8632107003,[(23, 4697801667876)],[87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,664008231,0,4648057617,[(87, 3984049386),(31, 5467902964950)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,664008231,0,4648057617,[(87, 3984049386),(55, 4620607782444)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(119, 4648057617),(95, 4648057617),(63, 5390709079518)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,35,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(17, 42, 60229543286393),(16, 11, 38220489917066),(15, 9, 12664514760612),(14, 3, 10284508434169),(13, 22, -109344022293021),(12, 8, -9040832924813),(11, 8, -69951474843285),(10, 5, -43327647883639),(9, 2, -16682572660601),(8, 6, -30439363611415),(7, 3, -3808896569459),(6, 3, -26650387288886),(5, 3, -26658355387658),(4, 1, -7669462885221),(3, 2, -16686556709987),(2, 1, -9400909117510),(1, 1, -7670790901683),(0, 1, -8632135836898)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[]⟩,⟨2,27,[]⟩]
def batchB002 : List Choice := [⟨3,19,[]⟩,⟨5,16,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,6,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R07645

namespace NOTTKernel.R07645
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07645
