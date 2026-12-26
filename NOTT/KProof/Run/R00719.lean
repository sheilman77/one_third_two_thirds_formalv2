import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002799228796,[],[[660843053936700000,0,2,3],[267730054681800000,0,5,6],[9669031988000000,4,5,6],[30878929696750000000,25,6,20,157],[3998898280000000,1,0],[3998898280000000,1,1],[3998898280000000,1,2],[3998898280000000,1,3],[3998898280000000,1,4],[3998898280000000,1,5],[3998898280000000,1,6]]⟩
def wire : List Int := (([7,4,-7924041436798,21,0,0,0,620377822729,0,0,1,1,1,619977932901,0,1,0,399889828,2,1,1,619977932901,0,1,0,399889828,3,2,1,619578043073,0,2,2,799779656,1,799779656,5,2,1,619578043073,0,1,1,799779656,7,3,1,619178153245] ++ [0,2,5,1199669484,3,1199669484,9,2,1,619578043073,0,1,1,6609230319023,11,3,1,619178153245,0,2,9,1199669484,3,6609630208851,13,3,1,619178153245,0,2,9,1199669484,5,1199669484,15,4,1,625817318705,0,3,13,-26556661840,11,-26556661840,7,-26556661840,19,3]) ++ ([1,626217208533,0,1,3,-19917496380,23,4,1,625817318705,0,2,19,1599559312,7,-26556661840,27,4,1,625817318705,0,2,19,6610030098679,11,-26556661840,31,5,1,632456484165,0,3,27,-33195827300,23,-33195827300,15,-33195827300,47,5,1,521688053710,0,1,15,520646324975,63,6] ++ ([1,528327219170,0,2,47,-39834992760,31,624775589970,83,4,1,97889989363,0,1,19,4790609423498,87,5,1,97490099535,0,2,83,1999449140,23,5318936642668,91,5,1,97490099535,0,2,83,6610429988507,27,5318936642668,95,6,1,104129264995,0,3,91,-39834992760,87,-39834992760,31,5847263861838] ++ [127,7,1,0,0,2,95,728904854965,63,3698290534190])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127],21,127,-7924041436798,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,620377822729,0,4154944543533,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨1,619977932901,0,4154544653705,[(0, 399889828)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,619977932901,0,4154544653705,[(0, 399889828)],[2,3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨3,619578043073,0,4153744874049,[(2, 799779656),(1, 799779656)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,619578043073,0,4153744874049,[(1, 799779656)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,619178153245,0,4152545204565,[(5, 1199669484),(3, 1199669484)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,619578043073,0,4153744874049,[(1, 6609230319023)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,619178153245,0,4152545204565,[(9, 1199669484),(3, 6609630208851)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,619178153245,0,4152545204565,[(9, 1199669484),(5, 1199669484)],[13,15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,625817318705,0,4179101866405,[(13, -26556661840),(11, -26556661840),(7, -26556661840)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,626217208533,0,4291469856172,[(3, -19917496380)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,625817318705,0,4289870296860,[(19, 1599559312),(7, -26556661840)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,625817318705,0,4289870296860,[(19, 6610030098679),(11, -26556661840)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,632456484165,0,4323066124160,[(27, -33195827300),(23, -33195827300),(15, -33195827300)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,521688053710,0,3658455541430,[(15, 520646324975)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,528327219170,0,3698290534190,[(47, -39834992760),(31, 624775589970)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨16,97889989363,0,691069311345,[(19, 4790609423498)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,97490099535,0,689069862205,[(83, 1999449140),(23, 5318936642668)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,97490099535,0,689069862205,[(83, 6610429988507),(27, 5318936642668)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,104129264995,0,728904854965,[(91, -39834992760),(87, -39834992760),(31, 5847263861838)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 728904854965),(63, 3698290534190)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(20, 58, 41185956502019),(19, 32, 27925935386916),(18, 7, 26826480519023),(17, 7, -19432533256546),(16, 2, -6304299680392),(15, 26, -106220488132717),(14, 8, -32986697320092),(13, 18, -84161071490005),(12, 5, -6684762990939),(11, 5, -39726915687774),(10, 2, -15885518527388),(9, 8, -37151867919892),(8, 2, -9234853656293),(7, 3, -3939634675389),(6, 1, -1314411227947),(5, 3, -23764926293490),(4, 1, -7922841767314),(3, 2, -15845683534628),(2, 1, -7923641546970),(1, 1, -7923641546970),(0, 1, -7924041436798)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[51,55,56,57,58,60,61,62,63,64]⟩]
def batchB001 : List Choice := [⟨2,58,[42,46,47,48,49,53,54,55,56,57]⟩]
def batchB002 : List Choice := [⟨3,46,[30,34,35,36,37,41,42,43,44,45]⟩,⟨5,32,[27,28,29,30,31]⟩]
def batchB004 : List Choice := [⟨7,19,[14,15,16,17,18]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,30,[13,17,18,19,20,21,23,24,25,26,27]⟩,⟨23,13,[6,7,8,9,10]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB015 : List Choice := [⟨83,30,[1,2,6,7,8,9,10,14,15,16,17,18,19,23,24,25,26,27,28,29]⟩,⟨87,9,[1,2,3,4,5,6]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB015)))⟩
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB015)))
end NOTTKernel.R00719

namespace NOTTKernel.R00719
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00719
