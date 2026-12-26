import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015170428728,[],[[50000000000000000,7,5,6],[712270371248000000000,5,6,8],[42877296287520000000,32,8,100,997,9970,5],[16856031920000000,1,0],[16856031920000000,1,1],[16856031920000000,1,2],[16856031920000000,1,3],[16856031920000000,1,4],[16856031920000000,1,5],[16856031920000000,1,6],[16856031920000000,1,7],[16856031920000000,1,8]]⟩
def wire : List Int := (([9,7,-41179398335383,25,0,0,0,4302900057480,0,0,1,1,0,4301214454288,0,1,0,1685603192,2,1,0,4301214454288,0,1,0,1685603192,3,2,1,4299528851096,0,2,2,3371206384,1,3371206384,5,2,1,4299528851096,0,1,1,3371206384,7,3,1,4297843247904] ++ [0,2,5,5056809576,3,5056809576,11,3,1,6252863619152,0,1,3,-5860004304168,15,4,1,6251178015960,0,2,11,6742412768,7,-7813339072224,21,3,1,4297843247904,0,1,5,5056809576,23,4,1,4296157644712,0,2,21,6742412768,7,6742412768,31,5,1,6249492412768,0,2]) ++ ([23,-9766673840280,15,8428015960,47,5,1,6742412768,0,1,15,31222178015960,63,6,1,5056809576,0,2,47,10113619152,31,37466613619152,75,4,1,9826637273464,0,1,11,-14295094617248,79,5,1,9824951670272,0,2,75,8428015960,15,-17868868271560,95,6,1,9823266067080,0,2,79,10113619152] ++ ([31,-21442641925872,111,6,1,3580516067080,0,2,79,37466613619152,47,-21442641925872,127,7,1,3578830463888,0,3,111,11799222344,95,43711049222344,63,-25016415580184,149,4,1,4296157644712,0,1,21,6742412768,151,5,1,4294472041520,0,2,149,8428015960,23,8428015960,159,6,1,6247806809576,0,2] ++ [151,-11720008608336,31,10113619152,191,7,1,3371206384,0,2,159,43711049222344,63,11799222344,223,7,1,9821580463888,0,2,159,-25016415580184,95,11799222344,255,8,1,3577144860696,0,3,223,49955484825536,191,-28590189234496,127,13484825536,511,9,1,0,0,1,255,32194303746264])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,511],25,511,-41179398335383,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4302900057480,0,27044979916152,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,511]⟩] [⟨1,4301214454288,0,27043294312960,[(0, 1685603192)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,4301214454288,0,27043294312960,[(0, 1685603192)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,4299528851096,0,27039923106576,[(2, 3371206384),(1, 3371206384)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4299528851096,0,27039923106576,[(1, 3371206384)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4297843247904,0,27034866297000,[(5, 5056809576),(3, 5056809576)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6252863619152,0,34854947781992,[(3, -5860004304168)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6251178015960,0,34848205369224,[(11, 6742412768),(7, -7813339072224)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4297843247904,0,31322595925752,[(5, 5056809576)],[21,23,31,63,95,127,149,151,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4296157644712,0,31315853512984,[(21, 6742412768),(7, 6742412768)],[23,31,63,95,127,151,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6249492412768,0,41082527353264,[(23, -9766673840280),(15, 8428015960)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6742412768,0,3626027353264,[(15, 31222178015960)],[47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5056809576,0,3615913734112,[(47, 10113619152),(31, 37466613619152)],[63,127,191,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,9826637273464,0,69694629429256,[(11, -14295094617248)],[75,79,95,111,127,223,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,9824951670272,0,69686201413296,[(75, 8428015960),(15, -17868868271560)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,9823266067080,0,75918837794144,[(79, 10113619152),(31, -21442641925872)],[95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3580516067080,0,32219587794144,[(79, 37466613619152),(47, -21442641925872)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,3578830463888,0,32207788571800,[(111, 11799222344),(95, 43711049222344),(63, -25016415580184)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨18,4296157644712,0,35603583141736,[(21, 6742412768)],[149,151,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4294472041520,0,35595155125776,[(149, 8428015960),(23, 8428015960)],[151,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,6247806809576,0,47315163734112,[(151, -11720008608336),(31, 10113619152)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3371206384,0,3604114511768,[(159, 43711049222344),(63, 11799222344)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,9821580463888,0,82149788571800,[(159, -25016415580184),(95, 11799222344)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,3577144860696,0,32194303746264,[(223, 49955484825536),(191, -28590189234496),(127, 13484825536)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨24,0,0,0,[(255, 32194303746264)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255]⟩
def initial : Sparse.Cells := [(24, 100, 162959796702500),(23, 100, -3056470577923900),(22, 30, -2149578654280690),(21, 28, -289157416522948),(20, 14, -708957394601778),(19, 5, -205770571437515),(18, 1, -41162542303463),(17, 42, -1316440115992966),(16, 12, -382828546835380),(15, 16, -1090580229113840),(14, 7, -452989444420105),(13, 2, -122658880894446),(12, 14, -192319900146802),(11, 5, -84892188119979),(10, 9, -444677802694951),(9, 4, -164650169213852),(8, 1, -41169284716231),(7, 5, -241003078199779),(6, 2, -94068691659950),(5, 3, -123507854148693),(4, 1, -41174341525807),(3, 2, -82348683051614),(2, 1, -41177712732191),(1, 1, -41177712732191),(0, 1, -41179398335383)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,84,[]⟩]
def batchB001 : List Choice := [⟨5,70,[]⟩]
def batchB002 : List Choice := [⟨7,49,[]⟩,⟨11,37,[]⟩]
def batchB004 : List Choice := [⟨15,30,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,4,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩]
def batchB019 : List Choice := [⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB019)))⟩
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB019)))
end NOTTKernel.R09176

namespace NOTTKernel.R09176
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09176
