import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021584841712,[],[[10596208629500000,4,5,6],[4894037913705000,12,4,6],[250000000000000000000,25,7,20,173],[26981052140000000,1,0],[26981052140000000,1,1],[26981052140000000,1,2],[26981052140000000,1,3],[26981052140000000,1,4],[26981052140000000,1,5],[26981052140000000,1,6],[26981052140000000,1,7]]⟩
def wire : List Int := (([8,4,-36656874390052,22,0,0,0,5021584841710,0,0,1,1,1,5018886736496,0,1,0,2698105214,2,1,1,5018886736496,0,1,0,2698105214,3,2,1,5016188631282,0,2,2,5396210428,1,5396210428,5,2,1,5016188631282,0,1,1,5396210428,7,3,1,5021204565951] ++ [0,2,5,-15047804007,3,-15047804007,9,2,1,5016188631282,0,1,1,5396210428,11,3,1,5013490526068,0,2,9,8094315642,3,8094315642,13,3,1,5021204565951,0,2,9,-15047804007,5,-15047804007,15,4,1,5026220500620,0,3,13,-20063738676,11,-50919898208,7,-20063738676,23,4]) ++ ([1,124468547032,0,1,7,19586944075676,31,5,1,129484481701,0,2,23,-25079673345,15,24483680094595,39,4,1,4904830334560,0,1,7,465496925564,47,5,1,4909846269229,0,2,39,-25079673345,15,581871156955,55,5,1,8094315641,0,2,39,24483680094595,23,581871156955,63,6,1,13110250310] ++ ([0,3,55,-30095608014,47,29380416113514,31,698245388346,77,4,1,10010792420855,0,1,13,-19958351419616,79,5,1,10015808355524,0,2,77,-25079673345,15,-24947939274520,95,6,1,5119072336605,0,2,79,29380416113514,31,-29937527129424,111,6,1,9899434124133,0,2,79,698245388346,47,-29937527129424,127,7] ++ [1,5002698105214,0,3,111,34277152132433,95,814619619737,63,-34927114984328,255,8,1,0,0,1,127,40021584841712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255],22,255,-36656874390052,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5021584841710,0,25226235993636,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] [⟨1,5018886736496,0,25223537888422,[(0, 2698105214)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,5018886736496,0,25223537888422,[(0, 2698105214)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,5016188631282,0,25218141677994,[(2, 5396210428),(1, 5396210428)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5016188631282,0,25218141677994,[(1, 5396210428)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5021204565951,0,25233189482001,[(5, -15047804007),(3, -15047804007)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5016188631282,0,30233569757759,[(1, 5396210428)],[9,11,13,15,31,47,63,77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5013490526068,0,30225475442117,[(9, 8094315642),(3, 8094315642)],[11,15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5021204565951,0,30256331601649,[(9, -15047804007),(5, -15047804007)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5026220500620,0,30276395340325,[(13, -20063738676),(11, -50919898208),(7, -20063738676)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,124468547032,0,5646245406325,[(7, 19586944075676)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,129484481701,0,5792715245730,[(23, -25079673345),(15, 24483680094595)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4904830334560,0,29548054343965,[(7, 465496925564)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,4909846269229,0,34474885970898,[(39, -25079673345),(15, 581871156955)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,8094315641,0,5064374249370,[(39, 24483680094595),(23, 581871156955)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,13110250310,0,5094469857384,[(55, -30095608014),(47, 29380416113514),(31, 698245388346)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,10010792420855,0,70191540901618,[(13, -19958351419616)],[77,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,10015808355524,0,70216620574963,[(77, -25079673345),(15, -24947939274520)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5119072336605,0,40836204461449,[(79, 29380416113514),(31, -29937527129424)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9899434124133,0,74298736974145,[(79, 698245388346),(47, -29937527129424)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,5002698105214,0,40021584841712,[(111, 34277152132433),(95, 814619619737),(63, -34927114984328)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 40021584841712)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(21, 70, 143070517480648),(20, 70, -2658440421439192),(19, 21, -1326212189414860),(18, 21, -790811669211724),(17, 10, -606372307195309),(16, 2, -113244358596066),(15, 28, -300384550046994),(14, 6, -84628990512132),(13, 11, -397509537679347),(12, 3, -108594992858559),(11, 11, -148930724727891),(10, 3, -51230651408223),(9, 8, -293494275056393),(8, 2, -73327655756834),(7, 3, -109922057276304),(6, 1, -36648780074410),(5, 3, -109991483635251),(4, 1, -36648780074410),(3, 2, -73297560148820),(2, 1, -36654176284838),(1, 1, -36654176284838),(0, 1, -36656874390052)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,95,[]⟩]
def batchB001 : List Choice := [⟨2,76,[]⟩]
def batchB002 : List Choice := [⟨3,58,[]⟩]
def batchB003 : List Choice := [⟨5,59,[]⟩]
def batchB004 : List Choice := [⟨7,42,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB009)))⟩
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB009)))
end NOTTKernel.R01078

namespace NOTTKernel.R01078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01078
