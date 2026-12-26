import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,11,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040649159344,[],[[48175829745980000,7,4,5],[3699151957220000000,1,6],[48226641195160000000,1,7],[50811449180000000,1,0],[50811449180000000,1,1],[50811449180000000,1,2],[50811449180000000,1,3],[50811449180000000,1,4],[50811449180000000,1,5]]⟩
def wire : List Int := (([8,2,-46775815622768,30,0,0,0,5223066184745,0,0,1,1,0,5217985039827,0,1,0,5081144918,2,1,1,5217985039827,0,1,0,5081144918,3,2,1,6410314143246,0,2,2,-2384658206838,1,-2384658206838,5,2,1,5212903894909,0,1,1,10162289836,7,3,1,6405232998328] ++ ([0,2,5,-3576987310257,3,15243434754,9,2,1,5212903894909,0,1,1,10162289836,11,3,1,6405232998328,0,2,9,-3576987310257,3,15243434754,13,3,1,5207822749991,0,2,9,15243434754,5,15243434754,15,4,1,6400151853410,0,3,13,-4769316413676,11,20324579672,7,20324579672,23,4] ++ [1,385158630476,0,1,7,24080297471408,31,5,1,380077485558,0,2,23,25405724590,15,30100371839260,35,3,1,11222815972926,0,1,3,-14437505489040,39,4,1,11217734828008,0,2,35,20324579672,7,-19250007318720,43,4,1,11217734828008,0,2,35,20324579672,11,-19250007318720,47,5,1,11212653683090])) ++ (([0,3,43,25405724590,39,25405724590,15,-24062509148400,55,5,1,5197660460156,0,2,39,30100371839260,23,-24062509148400,63,6,1,5192579315238,0,3,55,30486869508,47,36120446207112,31,-28875010978080,75,4,1,6035317802606,0,1,11,1479660782888,79,5,1,6030236657688,0,2,75,25405724590,15,1849575978610] ++ [95,6,1,10162289836,0,2,79,36120446207112,31,2219491174332,107,5,1,10847819632286,0,2,75,-24062509148400,43,1849575978610,111,6,1,10842738487368,0,3,107,30486869508,79,-28875010978080,47,2219491174332,127,7,1,4822664119516,0,3,111,42140520574964,95,-33687512807760,63,2589406370054,171,5,1,6395070708492]) ++ ([0,1,43,24113320597580,175,6,1,6389989563574,0,2,171,30486869508,47,28935984717096,191,7,1,369915195722,0,2,175,42140520574964,63,33758648836612,235,6,1,6025155512770,0,2,171,2219491174332,107,28935984717096,239,7,1,6020074367852,0,3,235,35568014426,175,2589406370054,111,33758648836612,255,8] ++ [1,0,0,3,239,48160594942816,191,2959321565776,127,38581312956128])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255],30,255,-46775815622768,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5223066184745,0,27657250643195,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (HAppend.hAppend [⟨1,5217985039827,0,27652169498277,[(0, 5081144918)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] [⟨2,5217985039827,0,28849579746614,[(0, 5081144918)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6410314143246,0,31234237953452,[(2, -2384658206838),(1, -2384658206838)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5212903894909,0,27642007208441,[(1, 10162289836)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6405232998328,0,31218994518698,[(5, -3576987310257),(3, 15243434754)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5212903894909,0,32459590183038,[(1, 10162289836)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6405232998328,0,37233987741632,[(9, -3576987310257),(3, 15243434754)],[11,15,31,43,47,63,75,79,95,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5207822749991,0,32444346748284,[(9, 15243434754),(5, 15243434754)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6400151853410,0,37213663161960,[(13, -4769316413676),(11, 20324579672),(7, 20324579672)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,385158630476,0,7138697047290,[(7, 24080297471408)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,380077485558,0,7113291322700,[(23, 25405724590),(15, 30100371839260)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,11222815972926,0,66869153690828,[(3, -14437505489040)],[35,39,43,47,55,63,107,111,127,171,175,191,235,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,11217734828008,0,66848829111156,[(35, 20324579672),(7, -19250007318720)],[39,47,55,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,11217734828008,0,69243649607828,[(35, 20324579672),(11, -19250007318720)],[43,47,63,107,111,127,171,175,191,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,11212653683090,0,72838416609500,[(43, 25405724590),(39, 25405724590),(15, -24062509148400)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5197660460156,0,36748457271896,[(39, 30100371839260),(23, -24062509148400)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5192579315238,0,36717970402388,[(55, 30486869508),(47, 36120446207112),(31, -28875010978080)],[63,127,191,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨18,6035317802606,0,41039652080070,[(11, 1479660782888)],[75,79,95,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6030236657688,0,41014246355480,[(75, 25405724590),(15, 1849575978610)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,10162289836,0,4893800148368,[(79, 36120446207112),(31, 2219491174332)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,10847819632286,0,77132147674338,[(75, -24062509148400),(43, 1849575978610)],[107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,10842738487368,0,80721833531092,[(107, 30486869508),(79, -28875010978080),(47, 2219491174332)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4822664119516,0,38581312956128,[(111, 42140520574964),(95, -33687512807760),(63, 2589406370054)],[127,255]⟩] (List.replicate 43 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6395070708492,0,45130329010248,[(43, 24113320597580)],[171,175,191,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,6389989563574,0,45099842140740,[(171, 30486869508),(47, 28935984717096)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,369915195722,0,2959321565776,[(175, 42140520574964),(63, 33758648836612)],[191,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨27,6025155512770,0,48196162957242,[(171, 2219491174332),(107, 28935984717096)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,6020074367852,0,48160594942816,[(235, 35568014426),(175, 2589406370054),(111, 33758648836612)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 48160594942816),(191, 2959321565776),(127, 38581312956128)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,171,175,191,235,239]⟩
def initial : Sparse.Cells := [(29, 229, 879753461366259),(28, 73, -2760191470800237),(27, 13, -510992640890119),(26, 60, -226904230475116),(25, 23, -951361393977483),(24, 5, -212946424154511),(23, 96, -3530239605918804),(22, 37, -2606926173586059),(21, 8, -540631550344036),(20, 22, -343350630851242),(19, 11, -529449109498943),(18, 3, -144178875649475),(17, 37, -1493844816676449),(16, 8, -331575660975226),(15, 18, -1259415129078240),(14, 5, -333513027142411),(13, 5, -333513027142411),(12, 2, -127185796347456),(11, 11, -235640832548183),(10, 3, -76376965583915),(9, 8, -400143058852118),(8, 2, -93490657506520),(7, 3, -148617857998139),(6, 1, -46760572188014),(5, 3, -148617857998139),(4, 1, -46760572188014),(3, 2, -98310785369376),(2, 1, -46770734477850),(1, 1, -46770734477850),(0, 1, -46775815622768)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩]
def batchB002 : List Choice := [⟨5,61,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,28,[]⟩,⟨11,12,[]⟩,⟨13,16,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨23,31,[1,17,18,19,27,28,29,30]⟩,⟨31,8,[6,7]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,2,[1]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R04293

namespace NOTTKernel.R04293
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,11,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04293
