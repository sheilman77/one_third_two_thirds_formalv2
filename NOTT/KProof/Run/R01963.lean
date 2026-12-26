import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,31],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000717903775,[],[[194775142737100000,0,1,2],[362407837068900000,0,2,3],[419869616849100000,0,3,4],[2295765911320000000,1,6],[1025576820000000,1,0],[1025576820000000,1,1],[1025576820000000,1,2],[1025576820000000,1,3],[1025576820000000,1,4],[1025576820000000,1,5]]⟩
def wire : List Int := (([7,2,-5182675408910,23,0,0,0,230191937224,0,0,1,1,0,230089379542,0,1,0,102557682,2,1,1,230089379542,0,1,0,102557682,3,2,1,229986821860,0,2,2,205115364,1,205115364,5,2,1,229986821860,0,1,1,1947956542735,7,3,1,229884264178] ++ [0,2,5,307673046,3,307673046,9,2,1,229986821860,0,1,1,3624283486053,11,3,1,229884264178,0,2,9,307673046,3,3624386043735,13,3,1,229884264178,0,2,9,1948059100417,5,307673046,15,4,1,229781706496,0,3,13,410230728,11,410230728,7,410230728,18,2]) ++ ([1,229986821860,0,1,2,4198901283855,19,3,1,229884264178,0,2,18,307673046,3,4199003841537,23,4,1,229781706496,0,2,19,410230728,7,4199106399219,27,4,1,229781706496,0,2,19,3624488601417,11,410230728,31,5,1,229679148814,0,3,27,512788410,23,512788410,15,512788410] ++ ([37,3,1,229884264178,0,1,5,307673046,39,4,1,229781706496,0,2,37,410230728,7,410230728,45,4,1,229781706496,0,2,37,410230728,13,410230728,47,5,1,229679148814,0,3,45,512788410,39,512788410,15,512788410,55,5,1,229679148814,0,2,39,4199208956901] ++ [23,512788410,63,6,1,229576591132,0,3,55,615346092,47,615346092,31,615346092,95,6,1,102557682,0,1,31,1377459546792,127,7,1,0,0,2,95,717903774,63,1607036137924])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95,127],23,127,-5182675408910,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,230191937224,0,1379715815796,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95,127]⟩] [⟨1,230089379542,0,1379613258114,[(0, 102557682)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,230089379542,0,1379613258114,[(0, 102557682)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,95,127]⟩] (HAppend.hAppend [⟨3,229986821860,0,1379408142750,[(2, 205115364),(1, 205115364)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,229986821860,0,1379408142750,[(1, 1947956542735)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,229884264178,0,1379100469704,[(5, 307673046),(3, 307673046)],[7,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,229986821860,0,1379408142750,[(1, 3624283486053)],[9,11,13,15,27,31,45,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,229884264178,0,1379100469704,[(9, 307673046),(3, 3624386043735)],[11,15,27,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,229884264178,0,1379100469704,[(9, 1948059100417),(5, 307673046)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,229781706496,0,1378690238976,[(13, 410230728),(11, 410230728),(7, 410230728)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,229986821860,0,1379408142750,[(2, 4198901283855)],[18,19,23,27,31,55,63,95,127]⟩] (HAppend.hAppend [⟨11,229884264178,0,1379100469704,[(18, 307673046),(3, 4199003841537)],[19,23,27,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,229781706496,0,1378690238976,[(19, 410230728),(7, 4199106399219)],[23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,229781706496,0,1378690238976,[(19, 3624488601417),(11, 410230728)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,229679148814,0,1378177450566,[(27, 512788410),(23, 512788410),(15, 512788410)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,229884264178,0,1608574503154,[(5, 307673046)],[37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,229781706496,0,1608164272426,[(37, 410230728),(7, 410230728)],[39,47,55,63,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,229781706496,0,1608164272426,[(37, 410230728),(13, 410230728)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,229679148814,0,1607651484016,[(45, 512788410),(39, 512788410),(15, 512788410)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,229679148814,0,1607651484016,[(39, 4199208956901),(23, 512788410)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,229576591132,0,1607036137924,[(55, 615346092),(47, 615346092),(31, 615346092)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,102557682,0,717903774,[(31, 1377459546792)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 717903774),(63, 1607036137924)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,95]⟩
def initial : Sparse.Cells := [(22, 65, 8306687057862),(21, 20, 5746504995033),(20, 45, -69770802219231),(19, 10, -3981154469777),(18, 15, -44014652382787),(17, 3, -6077616843468),(16, 4, -16831096473618),(15, 1, -3234308635447),(14, 20, -21802685940807),(13, 6, 3250659737067),(12, 6, -3949970554223),(11, 3, -2950091682981),(10, 1, -983671567373),(9, 8, -21113630891851),(8, 2, -2844538900205),(7, 3, -4673945076387),(6, 1, -1558289365175),(5, 3, -13598428761083),(4, 1, -3234616308493),(3, 2, -10364735471728),(2, 1, -5182572851228),(1, 1, -5182572851228),(0, 1, -5182675408910)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,84,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩]
def batchB002 : List Choice := [⟨5,66,[31,32,38,45,46]⟩,⟨7,21,[10,11,20]⟩,⟨9,6,[]⟩]
def batchB005 : List Choice := [⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩,⟨39,6,[]⟩,⟨45,8,[1,5]⟩,⟨47,4,[1]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R01963

namespace NOTTKernel.R01963
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,31],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01963
