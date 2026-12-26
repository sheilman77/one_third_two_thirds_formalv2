import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004100166735,[],[[349862457853000000,0,2,3],[291114476346200000,0,3,4],[344386681014000000,0,4,5],[1469495859730000000,1,6],[5857381050000000,1,0],[5857381050000000,1,1],[5857381050000000,1,2],[5857381050000000,1,3],[5857381050000000,1,4],[5857381050000000,1,5]]⟩
def wire : List Int := (([7,2,-4533737055847,23,0,0,0,150464014603,0,0,1,1,0,149878276498,0,1,0,585738105,2,1,1,149878276498,0,1,0,585738105,3,2,1,149292538393,0,2,2,1171476210,1,1171476210,5,2,1,149292538393,0,1,1,1171476210,7,3,1,148706800288] ++ [0,2,5,1757214315,3,1757214315,9,2,1,149292538393,0,1,1,3499796054740,11,3,1,148706800288,0,2,9,1757214315,3,3500381792845,13,3,1,148706800288,0,2,9,1757214315,5,1757214315,15,4,1,148121062183,0,3,13,2342952420,11,2342952420,7,2342952420,18,2]) ++ ([1,149292538393,0,1,2,2912316239672,19,3,1,148706800288,0,2,18,1757214315,3,2912901977777,23,4,1,148121062183,0,2,19,2342952420,7,2913487715882,27,4,1,148121062183,0,2,19,3500967530950,11,2342952420,31,5,1,147535324078,0,3,27,2928690525,23,2928690525,15,2928690525] ++ ([37,3,1,148706800288,0,1,5,3445624024455,39,4,1,148121062183,0,2,37,2342952420,7,3446209762560,45,4,1,148121062183,0,2,37,2342952420,13,3446209762560,47,5,1,147535324078,0,3,45,2928690525,39,2928690525,15,3446795500665,55,5,1,147535324078,0,2,39,2914073453987] ++ [23,2928690525,63,6,1,146949585973,0,3,55,3514428630,47,3514428630,31,3514428630,119,6,1,585738105,0,1,55,881697515838,127,7,1,0,0,2,119,4100166735,63,1028647101811])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119,127],23,127,-4533737055847,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,150464014603,0,1040947602016,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119,127]⟩] [⟨1,149878276498,0,1040361863911,[(0, 585738105)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,149878276498,0,1040361863911,[(0, 585738105)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,149292538393,0,1039190387701,[(2, 1171476210),(1, 1171476210)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,149292538393,0,1039190387701,[(1, 1171476210)],[5,7,13,15,23,31,37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,148706800288,0,1037433173386,[(5, 1757214315),(3, 1757214315)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,149292538393,0,1039190387701,[(1, 3499796054740)],[9,11,13,15,27,31,45,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,148706800288,0,1037433173386,[(9, 1757214315),(3, 3500381792845)],[11,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,148706800288,0,1037433173386,[(9, 1757214315),(5, 1757214315)],[13,15,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,148121062183,0,1035090220966,[(13, 2342952420),(11, 2342952420),(7, 2342952420)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,149292538393,0,892826539833,[(2, 2912316239672)],[18,19,23,27,31,55,63,119,127]⟩] (HAppend.hAppend [⟨11,148706800288,0,891069325518,[(18, 1757214315),(3, 2912901977777)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,148121062183,0,888726373098,[(19, 2342952420),(7, 2913487715882)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,148121062183,0,1035090220966,[(19, 3500967530950),(11, 2342952420)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,147535324078,0,1032161530441,[(27, 2928690525),(23, 2928690525),(15, 2928690525)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,148706800288,0,1037433173386,[(5, 3445624024455)],[37,39,45,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,148121062183,0,1035090220966,[(37, 2342952420),(7, 3446209762560)],[39,47,55,63,119,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,148121062183,0,1035090220966,[(37, 2342952420),(13, 3446209762560)],[45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,147535324078,0,1032161530441,[(45, 2928690525),(39, 2928690525),(15, 3446795500665)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,147535324078,0,885797682573,[(39, 2914073453987),(23, 2928690525)],[55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,146949585973,0,1028647101811,[(55, 3514428630),(47, 3514428630),(31, 3514428630)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨21,585738105,0,4100166735,[(55, 881697515838)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,0,0,0,[(119, 4100166735),(63, 1028647101811)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,119]⟩
def initial : Sparse.Cells := [(22, 55, 22544445012183),(21, 10, 6454380190840),(20, 45, -30240056427502),(19, 10, -2362594967540),(18, 15, 1276860280670),(17, 3, 246585984559),(16, 4, -4336051458628),(15, 1, -1086355817077),(14, 20, -29312471028982),(13, 6, 2557903712784),(12, 6, -9700409468010),(11, 3, -4857233591265),(10, 1, -1620835078070),(9, 8, -22228539084256),(8, 2, -5561820675904),(7, 3, -3094794146061),(6, 1, -1033355263002),(5, 3, -13590667881651),(4, 1, -4531979841532),(3, 2, -9063959683064),(2, 1, -4533151317742),(1, 1, -4533151317742),(0, 1, -4533737055847)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[61,72]⟩]
def batchB001 : List Choice := [⟨3,40,[33]⟩]
def batchB002 : List Choice := [⟨5,80,[1,31,39,47,62,70,72,76,79]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨18,24,[1,2,7,11,15,16]⟩,⟨19,6,[1]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩]
def batchB012 : List Choice := [⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB012)))⟩
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB012)))
end NOTTKernel.R01968

namespace NOTTKernel.R01968
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01968
