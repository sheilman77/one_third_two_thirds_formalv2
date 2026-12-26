import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003050271407,[],[[654150670923200000,0,2,3],[87371572671300000,0,4,5],[122008695885300000,0,5,6],[55244148978400000,0,6,7],[3118977212910000,7,6,7],[25017569706300000000,25,7,20,173],[3812839260000000,1,0],[3812839260000000,1,1],[3812839260000000,1,2],[3812839260000000,1,3],[3812839260000000,1,4],[3812839260000000,1,5],[3812839260000000,1,6],[3812839260000000,1,7]]⟩
def wire : List Int := (([8,4,-7307957903981,29,0,0,0,503401665533,0,0,1,1,1,503020381607,0,1,0,381283926,2,1,1,503020381607,0,1,0,381283926,3,2,1,502639097681,0,2,2,762567852,1,762567852,5,2,1,502639097681,0,1,1,762567852,7,3,1,502257813755] ++ ([0,2,5,1143851778,3,1143851778,9,2,1,502639097681,0,1,1,6542269277084,11,3,1,579779992382,0,2,9,-231422684103,3,6310084025129,13,3,1,502257813755,0,2,9,1143851778,5,1143851778,15,4,1,579398708456,0,3,13,-308563578804,11,1525135704,7,-308563578804,23,4] ++ [1,501876529829,0,1,7,1525135704,31,5,1,579017424530,0,2,23,-385704473505,15,1906419630,34,2,1,502639097681,0,1,2,874478294565,35,3,1,502257813755,0,2,34,1143851778,3,874859578491,39,4,1,501876529829,0,2,35,1525135704,7,875240862417,43,4,1,579398708456])) ++ ([0,2,35,6232943130428,11,875240862417,47,5,1,579017424530,0,3,43,1906419630,39,-385704473505,15,875622146343,55,5,1,501495245903,0,2,39,1906419630,23,1906419630,63,6,1,578636140604,0,3,55,-462845368206,47,2287703556,31,2287703556,95,6,1,189216240687,0,1,31,3558894061911] ++ ([127,7,1,188834956761,0,2,95,2668987482,63,2728608286901,139,4,1,390945035621,0,1,11,1307781316828,143,5,1,390563751695,0,2,139,1906419630,15,1496616273589,159,6,1,390182467769,0,2,143,2287703556,31,1685451230350,171,5,1,390563751695,0,2,139,875622146343,43,1496616273589] ++ [175,6,1,390182467769,0,3,171,2287703556,143,876003430269,47,1685451230350,191,7,1,389801183843,0,3,175,2668987482,159,2668987482,63,1874286187111,223,7,1,381283926,0,2,159,3948695245754,95,1321844697327,255,8,1,0,0,3,223,3050271408,191,3118409470744,127,1510679654088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223,255],29,255,-7307957903981,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,503401665533,0,3782161831673,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223,255]⟩] (HAppend.hAppend [⟨1,503020381607,0,3781780547747,[(0, 381283926)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223,255]⟩] [⟨2,503020381607,0,3781780547747,[(0, 381283926)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,502639097681,0,3781017979895,[(2, 762567852),(1, 762567852)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,502639097681,0,3781017979895,[(1, 762567852)],[5,7,13,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,502257813755,0,3779874128117,[(5, 1143851778),(3, 1143851778)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,502639097681,0,3936062337149,[(1, 6542269277084)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,579779992382,0,4245007199879,[(9, -231422684103),(3, 6310084025129)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,502257813755,0,3934918485371,[(9, 1143851778),(5, 1143851778)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,579398708456,0,4243482064175,[(13, -308563578804),(11, 1525135704),(7, -308563578804)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,501876529829,0,3778348992413,[(7, 1525135704)],[23,31,55,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,579017424530,0,4241575644545,[(23, -385704473505),(15, 1906419630)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,502639097681,0,3781017979895,[(2, 874478294565)],[34,35,39,43,47,55,63,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,502257813755,0,3779874128117,[(34, 1143851778),(3, 874859578491)],[35,39,43,47,55,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,501876529829,0,3778348992413,[(35, 1525135704),(7, 875240862417)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,579398708456,0,4243482064175,[(35, 6232943130428),(11, 875240862417)],[43,47,63,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,579017424530,0,4241575644545,[(43, 1906419630),(39, -385704473505),(15, 875622146343)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,501495245903,0,3776442572783,[(39, 1906419630),(23, 1906419630)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,578636140604,0,4239287940989,[(55, -462845368206),(47, 2287703556),(31, 2287703556)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,189216240687,0,1324894968735,[(31, 3558894061911)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,188834956761,0,1510679654088,[(95, 2668987482),(63, 2728608286901)],[127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨21,390945035621,0,3125272581412,[(11, 1307781316828)],[139,143,159,171,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,390563751695,0,3123366161782,[(139, 1906419630),(15, 1496616273589)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,390182467769,0,3121078458226,[(143, 2287703556),(31, 1685451230350)],[159,191,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨24,390563751695,0,3123366161782,[(139, 875622146343),(43, 1496616273589)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,390182467769,0,3121078458226,[(171, 2287703556),(143, 876003430269),(47, 1685451230350)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,389801183843,0,3118409470744,[(175, 2668987482),(159, 2668987482),(63, 1874286187111)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,381283926,0,3050271408,[(159, 3948695245754),(95, 1321844697327)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 3050271408),(191, 3118409470744),(127, 1510679654088)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,139,143,159,171,175,191,223]⟩
def initial : Sparse.Cells := [(28, 186, 103870635521669),(27, 33, 22381928249691),(26, 102, -212987048326344),(25, 40, -36016771011594),(24, 9, 11578216426002),(23, 22, -60607919389854),(22, 11, -21603473544159),(21, 3, 933153869262),(20, 51, -100747331732518),(19, 11, -18421739437640),(18, 40, -191499282633220),(17, 9, -60477853445541),(16, 20, -69357165565400),(15, 6, -961501523823),(14, 6, -38582576028048),(13, 3, -19295863421136),(12, 1, -6433098325490),(11, 11, -57569574118661),(10, 3, -21912435194163),(9, 8, -34515276861023),(8, 2, -8069833691618),(7, 3, -2990190081222),(6, 1, -765307342971),(5, 3, -21917010601275),(4, 1, -7306814052203),(3, 2, -14613628104406),(2, 1, -7307576620055),(1, 1, -7307576620055),(0, 1, -7307957903981)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,74,[]⟩]
def batchB001 : List Choice := [⟨2,71,[]⟩]
def batchB002 : List Choice := [⟨3,33,[]⟩]
def batchB003 : List Choice := [⟨5,76,[1,26,29,31,45,49,55,70,72,74,75]⟩]
def batchB004 : List Choice := [⟨7,35,[30,33,34]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,19,[14,17,18]⟩,⟨31,4,[]⟩,⟨34,17,[]⟩]
def batchB012 : List Choice := [⟨35,12,[]⟩,⟨39,8,[7]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[3]⟩,⟨63,2,[]⟩,⟨95,3,[2]⟩,⟨127,2,[1]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB012)))
end NOTTKernel.R00879

namespace NOTTKernel.R00879
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00879
