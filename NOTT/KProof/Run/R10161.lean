import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,7,15,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005536592040,[],[[428961033560900000,0,4,5],[21947351943100000,7,3,4],[17578272350400000,7,4,5],[12384165988410000000,1,7],[520102710205000000000,5,5,7],[6920740050000000,1,0],[6920740050000000,1,1],[6920740050000000,1,2],[6920740050000000,1,3],[6920740050000000,1,4],[6920740050000000,1,5],[6920740050000000,1,6]]⟩
def wire : List Int := (([8,7,-11732192787480,21,0,0,0,1243261116874,0,0,1,1,0,1242569042869,0,1,0,692074005,2,1,0,1242569042869,0,1,0,692074005,3,2,1,1241876968864,0,2,2,1384148010,1,1384148010,5,2,1,1241876968864,0,1,1,1384148010,7,3,1,2743696996880] ++ [0,2,5,-4505460084048,3,-4505460084048,15,4,1,2768296020,0,1,7,10963714803440,23,4,1,2743004922876,0,1,7,2768296016,31,5,1,2076222016,0,2,23,13704643504300,15,3460370020,39,4,1,3460626737505,0,1,7,1421891373109,47,5,1,719698036645,0,2,39,13704643504300]) ++ ([15,704961632484,55,5,1,3459934663501,0,2,39,3460370020,23,-3584648703125,63,6,1,719005962641,0,3,55,16445572205160,47,4152444024,31,-4301578443750,79,5,1,2076222015,0,1,15,3460370025,95,6,1,1384148011,0,2,79,4152444024,31,4152444030,111,6,1,719005962640,0,2] ++ ([79,-11968108141,47,4152444030,127,7,1,718313888636,0,3,111,4844518028,95,-5018508184375,63,4844518035,175,6,1,1384148009,0,1,47,4309883331816,191,7,1,692074005,0,2,175,4844518028,63,5028197220452,239,7,1,692074004,0,2,175,4844518035,111,5028197220452,255,8,1,0] ++ [0,3,239,5536592032,191,5536592040,127,5746511109088])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255],21,255,-11732192787480,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1243261116874,0,7195946680169,[],[0,1,2,3,5,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,1242569042869,0,7195254606164,[(0, 692074005)],[1,3,5,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,1242569042869,0,7195254606164,[(0, 692074005)],[2,3,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨3,1241876968864,0,7193870458154,[(2, 1384148010),(1, 1384148010)],[3,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1241876968864,0,7193870458154,[(1, 1384148010)],[5,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2743696996880,0,11699330542202,[(5, -4505460084048),(3, -4505460084048)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2768296020,0,735615738762,[(7, 10963714803440)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,2743004922876,0,14436798873042,[(7, 2768296016)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2076222016,0,732155368742,[(23, 13704643504300),(15, 3460370020)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,3460626737505,0,18024907946183,[(7, 1421891373109)],[39,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,719698036645,0,4320264441883,[(39, 13704643504300),(15, 704961632484)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,3459934663501,0,21479306017652,[(39, 3460370020),(23, -3584648703125)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,719005962641,0,5033733812492,[(55, 16445572205160),(47, 4152444024),(31, -4301578443750)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2076222015,0,732155368737,[(15, 3460370025)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,1384148011,0,728002924713,[(79, 4152444024),(31, 4152444030)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,719005962640,0,5033733812484,[(79, -11968108141),(47, 4152444030)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,718313888636,0,5746511109088,[(111, 4844518028),(95, -5018508184375),(63, 4844518035)],[127,255]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,1384148009,0,10381110067,[(47, 4309883331816)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,692074005,0,5536592040,[(175, 4844518028),(63, 5028197220452)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,692074004,0,5536592032,[(175, 4844518035),(111, 5028197220452)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 5536592032),(191, 5536592040),(127, 5746511109088)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,39,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(20, 75, 67868003903271),(19, 15, 21270296080629),(18, 24, 27956397520878),(17, 6, 8831474033817),(16, 36, -188449016714844),(15, 9, -32844020045466),(14, 9, -39157531407642),(13, 3, -15805204428144),(12, 18, -71411693589243),(11, 6, -103883045889018),(10, 6, -17027825957079),(9, 3, -44441055829212),(8, 6, -23389698975750),(7, 3, -48698425060491),(6, 3, -15815585538219),(5, 3, -48706729948539),(4, 1, -11730116565465),(3, 2, -23460233130930),(2, 1, -11731500713475),(1, 1, -11731500713475),(0, 1, -11732192787480)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,59,[]⟩]
def batchB001 : List Choice := [⟨5,47,[]⟩,⟨7,33,[]⟩]
def batchB003 : List Choice := [⟨15,25,[14]⟩,⟨23,8,[]⟩,⟨31,5,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,3,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R10161

namespace NOTTKernel.R10161
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,7,15,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10161
