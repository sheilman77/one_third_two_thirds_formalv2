import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004356504600,[],[[532083128648900000,0,1,2],[196832664456900000,0,5,6],[90401615015800000,4,1,2],[113263879300000,3,5,6,5],[9016771298330000,7,6,7],[45200807507900000000,25,7,20,173],[5445630750000000,1,0],[5445630750000000,1,1],[5445630750000000,1,2],[5445630750000000,1,3],[5445630750000000,1,4],[5445630750000000,1,5],[5445630750000000,1,6],[5445630750000000,1,7]]⟩
def wire : List Int := (([8,4,-9437375691386,32,0,0,0,974185030486,0,0,1,1,1,1039452843143,0,1,0,-65267812657,2,1,1,3811941522,0,1,0,970373088964,3,2,1,293191604799,0,2,2,-578759326554,1,1492522476688,5,2,1,1877217389903,0,1,1,3645302192969,7,3,1,1130956151559] ++ ([0,2,5,2238783715032,3,-2513293640280,9,2,1,1038908280068,0,1,1,1089126150,11,3,1,292647041724,0,2,9,2238783715032,3,1633689225,13,3,1,1876672826828,0,2,9,2807537646209,5,1633689225,15,4,1,1130411588484,0,3,13,2985044953376,11,-3351058187040,7,2178252300,23,4] ++ [1,1130411588484,0,1,7,2178252300,31,5,1,1129867025409,0,2,23,2722815375,15,2722815375,37,3,1,1875434852628,0,1,5,5347611825,39,4,1,1129173614284,0,2,37,2985044953376,7,7130149100,45,4,1,1874890289553,0,2,37,2178252300,13,7130149100,47,5,1,1128629051209])) ++ (([0,3,45,3731306191720,39,2722815375,15,8912686375,55,5,1,1128629051209,0,2,39,2722815375,23,8912686375,63,6,1,1128084488134,0,3,55,3267378450,47,3267378450,31,10695223650,95,6,1,4666120675,0,1,31,8719532072973,127,7,1,2883583400,0,2,95,12477760925,63,7876406333138] ++ [131,3,1,290308021399,0,1,3,8650750200,135,4,1,1128072568159,0,2,131,-3351058187040,7,11534333600,139,4,1,289763458324,0,2,131,2178252300,11,11534333600,143,5,1,1127528005084,0,3,139,-4188822733800,135,2722815375,15,14417917000,151,5,1,1127528005084,0,2,135,2722815375]) ++ ([23,14417917000,159,6,1,1126983442009,0,3,151,3267378450,143,3267378450,31,17301500400,167,5,1,1126290030884,0,2,135,8912686375,39,14417917000,175,6,1,1125745467809,0,3,167,3267378450,143,10695223650,47,17301500400,183,6,1,1125745467809,0,3,167,3267378450,151,10695223650,55,17301500400] ++ [191,7,1,1125200904734,0,4,183,3811941525,175,3811941525,159,12477760925,63,20185083800,223,7,1,1782537275,0,2,159,9844732977707,95,20185083800,255,8,1,0,0,3,223,14260298200,191,9001607237872,127,23068667200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255],32,255,-9437375691386,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,974185030486,0,4953844329758,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,1039452843143,0,6054753044036,[(0, -65267812657)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3811941522,0,3983471240794,[(0, 970373088964)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,293191604799,0,4562230567348,[(2, -578759326554),(1, 1492522476688)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1877217389903,0,10151379058295,[(1, 3645302192969)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1130956151559,0,7912595343263,[(5, 2238783715032),(3, -2513293640280)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1038908280068,0,6799380593155,[(1, 1089126150)],[9,11,13,15,31,45,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,292647041724,0,4560596878123,[(9, 2238783715032),(3, 1633689225)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1876672826828,0,10896700018539,[(9, 2807537646209),(5, 1633689225)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1130411588484,0,7911655065163,[(13, 2985044953376),(11, -3351058187040),(7, 2178252300)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1130411588484,0,7911655065163,[(7, 2178252300)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1129867025409,0,7910170223988,[(23, 2722815375),(15, 2722815375)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1875434852628,0,10890510147539,[(5, 5347611825)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1129173614284,0,7905465194163,[(37, 2985044953376),(7, 7130149100)],[39,47,55,63,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,1874890289553,0,11634048570508,[(37, 2178252300),(13, 7130149100)],[45,47,63,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1128629051209,0,7902742378788,[(45, 3731306191720),(39, 2722815375),(15, 8912686375)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1128629051209,0,7902742378788,[(39, 2722815375),(23, 8912686375)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1128084488134,0,7899475000338,[(55, 3267378450),(47, 3267378450),(31, 10695223650)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,4666120675,0,34445382000,[(31, 8719532072973)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,2883583400,0,23068667200,[(95, 12477760925),(63, 7876406333138)],[127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,290308021399,0,4829469921547,[(3, 8650750200)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,1128072568159,0,9017599244222,[(131, -3351058187040),(7, 11534333600)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,289763458324,0,4827291669247,[(131, 2178252300),(11, 11534333600)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,1127528005084,0,9016114403047,[(139, -4188822733800),(135, 2722815375),(15, 14417917000)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1127528005084,0,9016114403047,[(135, 2722815375),(23, 14417917000)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1126983442009,0,9014084998797,[(151, 3267378450),(143, 3267378450),(31, 17301500400)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1126290030884,0,9008686557847,[(135, 8912686375),(39, 14417917000)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1125745467809,0,9005419179397,[(167, 3267378450),(143, 10695223650),(47, 17301500400)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1125745467809,0,9005419179397,[(167, 3267378450),(151, 10695223650),(55, 17301500400)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1125200904734,0,9001607237872,[(183, 3811941525),(175, 3811941525),(159, 12477760925),(63, 20185083800)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1782537275,0,14260298200,[(159, 9844732977707),(95, 20185083800)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(223, 14260298200),(191, 9001607237872),(127, 23068667200)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(31, 228, 106583939479693),(30, 48, 22828093036074),(29, 136, -1157208947148969),(28, 24, -206863592792941),(27, 42, -357848448821047),(26, 9, -77851473693775),(25, 37, -345256685432004),(24, 8, -75044747910302),(23, 18, -178179975434218),(22, 5, -41315008191273),(21, 5, -49407122662144),(20, 2, -17038581455931),(19, 44, 15046693571596),(18, 11, 3607622371119),(17, 33, -248619593163252),(16, 7, -54203449886914),(15, 15, -102298442630804),(14, 3, -18385279502282),(13, 4, -28546586131506),(12, 1, -5851993699249),(11, 11, -92307230431584),(10, 3, -25694493076033),(9, 8, -66642688324676),(8, 2, -12549724353533),(7, 3, -24315386240742),(6, 1, -9501554377893),(5, 3, -25701027832933),(4, 1, -5857341311074),(3, 2, -17055882956331),(2, 1, -8467002602422),(1, 1, -9502643504043),(0, 1, -9437375691386)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,33,[]⟩]
def batchB001 : List Choice := [⟨2,62,[]⟩,⟨3,28,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,6,[]⟩,⟨135,0,[]⟩,⟨139,2,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R00989

namespace NOTTKernel.R00989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00989
