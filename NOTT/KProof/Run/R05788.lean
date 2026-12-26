import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048202994136,[],[[50000000000000000,7,4,5],[1362136416301000000000,5,5,7],[3637863583699000000,27,8688],[60253742670000000,1,0],[60253742670000000,1,1],[60253742670000000,1,2],[60253742670000000,1,3],[60253742670000000,1,4],[60253742670000000,1,5],[60253742670000000,1,6],[60253742670000000,1,7]]⟩
def wire : List Int := (([8,6,-30222478370863,22,0,0,0,3686066577835,-21827181502194,0,1,1,0,3680041203568,-21827181502194,1,0,6025374267,2,1,1,3680041203568,0,1,0,6025374267,3,2,1,3674015829301,0,2,2,12050748534,1,12050748534,5,2,1,3674015829301,-21827181502194,1,1,12050748534,7,3,1,6272876871335] ++ [0,2,5,-7796583126102,3,-7796583126102,9,2,1,3674015829301,-21827181502194,1,1,12050748534,11,3,1,3667990455034,0,2,9,18076122801,3,18076122801,13,3,1,3667990455034,-21827181502194,2,9,18076122801,5,18076122801,15,4,1,6266851497068,0,3,13,-10395444168136,11,-10395444168136,7,24101497068,23,4]) ++ ([1,24101497068,0,1,7,24995101497068,31,5,1,18076122801,0,2,23,30126871335,15,31243876871335,39,4,1,8542578664466,0,1,7,-9078807172524,47,5,1,8536553290199,0,2,39,30126871335,15,-11348508965655,55,5,1,2293803290199,0,2,39,31243876871335,23,-11348508965655,63,6,1,2287777915932] ++ ([0,3,55,36152245602,47,37492652245602,31,-13618210758786,79,5,1,6260826122801,0,1,15,30126871335,95,6,1,12050748534,0,2,79,37492652245602,31,36152245602,111,6,1,8530527915932,0,2,79,-13618210758786,47,36152245602,127,7,1,2281752541665,0,3,111,43741427619869,95,-15887912551917,63,42177619869] ++ [239,7,1,6248775374267,0,1,111,15972267791655,255,8,1,0,0,2,239,49990202994136,127,18254020333320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255],22,255,-30222478370863,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3686066577835,-21827181502194,19648981392107,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,3680041203568,-21827181502194,19642956017840,[(0, 6025374267)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,3680041203568,0,19642956017840,[(0, 6025374267)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,3674015829301,0,19630905269306,[(2, 12050748534),(1, 12050748534)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3674015829301,-21827181502194,19630905269306,[(1, 12050748534)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6272876871335,0,27427488395408,[(5, -7796583126102),(3, -7796583126102)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3674015829301,-21827181502194,23268768853005,[(1, 12050748534)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3667990455034,0,23250692730204,[(9, 18076122801),(3, 18076122801)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3667990455034,-21827181502194,23250692730204,[(9, 18076122801),(5, 18076122801)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6266851497068,0,33646136898340,[(13, -10395444168136),(11, -10395444168136),(7, 24101497068)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,24101497068,0,2432386898340,[(7, 24995101497068)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,18076122801,0,2402260027005,[(23, 30126871335),(15, 31243876871335)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,8542578664466,0,49576227070126,[(7, -9078807172524)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,8536553290199,0,55788850198791,[(39, 30126871335),(15, -11348508965655)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2293803290199,0,18332350198791,[(39, 31243876871335),(23, -11348508965655)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2287777915932,0,18296197953189,[(55, 36152245602),(47, 37492652245602),(31, -13618210758786)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6260826122801,0,39858760027005,[(15, 30126871335)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,12050748534,0,2366107781403,[(79, 37492652245602),(31, 36152245602)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,8530527915932,0,61995447953189,[(79, -13618210758786),(47, 36152245602)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2281752541665,0,18254020333320,[(111, 43741427619869),(95, -15887912551917),(63, 42177619869)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,6248775374267,0,49990202994136,[(111, 15972267791655)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 49990202994136),(127, 18254020333320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 85, 406201062558704),(20, 19, -670449983304386),(19, 66, -1077928153024614),(18, 19, -973923071345831),(17, 19, -122075354606031),(16, 8, -316598488127593),(15, 28, -512327486720172),(14, 6, -120570925554312),(13, 11, -548776571849572),(12, 3, -141239377640064),(11, 11, -105815759144876),(10, 3, -39017651631288),(9, 8, -316839503098273),(8, 2, -104027015254910),(7, 3, -90558978375783),(6, 1, -52031583750256),(5, 3, -114002956122492),(4, 1, -52031583750256),(3, 2, -60408804496124),(2, 1, -30216452996596),(1, 1, -52043634498790),(0, 1, -52049659873057)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,40,[]⟩,⟨3,23,[]⟩]
def batchB002 : List Choice := [⟨5,57,[]⟩,⟨7,16,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,7,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩,⟨23,18,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩]
def batchB016 : List Choice := [⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB016))
end NOTTKernel.R05788

namespace NOTTKernel.R05788
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05788
