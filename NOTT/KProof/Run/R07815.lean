import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014955832421,[],[[33333333333330000,7,3,4],[166666666666650000,2,6,7],[166666666666650000000,26,8,20,177],[16617591580000000,1,0],[16617591580000000,1,1],[16617591580000000,1,2],[16617591580000000,1,3],[16617591580000000,1,4],[16617591580000000,1,5],[16617591580000000,1,6],[16617591580000000,1,7],[16617591580000000,1,8]]⟩
def wire : List Int := ([9,1,-26269119104217,16,0,0,0,3348289165754,0,0,1,1,1,3346627406596,0,1,0,1661759158,2,1,1,3346627406596,0,1,0,1661759158,3,2,1,3344965647438,0,2,2,3323518316,1,3323518316,5,2,1,3344965647438,0,1,1,3323518316,7,3,1,4171803888280] ++ ([0,2,5,-2480514722526,3,-2480514722526,15,4,1,8308795790,0,1,7,16653980369960,23,4,1,7503475462455,0,1,7,-13326686296700,31,5,1,3339980369965,0,2,23,20817475462450,15,-16658357870875,47,5,1,6647036632,0,1,15,8308795790,63,6,1,3338318610807,0,2,47,-19990029445050] ++ [31,9970554948,95,6,1,4985277474,0,1,31,20009970554946,127,7,1,3323518316,0,2,95,11632314106,63,23344965647437,191,7,1,6669990184982,0,1,63,-23321701019225,255,8,1,3334995092491,0,2,191,26679960739928,127,-26653372593400,511,9,1,0,0,1,255,30014955832419]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,511],16,511,-26269119104217,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3348289165754,0,20903279162104,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend [⟨1,3346627406596,0,20901617402946,[(0, 1661759158)],[1,3,5,7,15,23,31,47,63,95,127,191,255,511]⟩] [⟨2,3346627406596,0,20901617402946,[(0, 1661759158)],[2,3,7,15,23,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3344965647438,0,20898293884630,[(2, 3323518316),(1, 3323518316)],[3,7,15,23,31,47,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3344965647438,0,20898293884630,[(1, 3323518316)],[5,7,15,23,31,47,63,95,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4171803888280,0,23378808607156,[(5, -2480514722526),(3, -2480514722526)],[7,15,23,31,47,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8308795790,0,6724828237196,[(7, 16653980369960)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,7503475462455,0,44200661570521,[(7, -13326686296700)],[23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3339980369965,0,23383186108071,[(23, 20817475462450),(15, -16658357870875)],[31,63,95,127,191,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6647036632,0,6716519441406,[(15, 8308795790)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3338318610807,0,26706548886456,[(47, -19990029445050),(31, 9970554948)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,4985277474,0,3373215553125,[(31, 20009970554946)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3323518316,0,3361583239019,[(95, 11632314106),(63, 23344965647437)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,6669990184982,0,56694916572347,[(63, -23321701019225)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,3334995092491,0,30014955832419,[(191, 26679960739928),(127, -26653372593400)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨15,0,0,0,[(255, 30014955832419)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(15, 24, 38676341389263),(14, 24, -681682598588793),(13, 9, -456061308630153),(12, 15, -65940347716992),(11, 6, -29948832971433),(10, 9, -246165999457128),(9, 3, -36247078150557),(8, 6, -150008656301109),(7, 3, -126214004537907),(6, 3, -36272004537927),(5, 3, -86233945647807),(4, 1, -26264133826743),(3, 2, -52528267653486),(2, 1, -26267457345059),(1, 1, -26267457345059),(0, 1, -26269119104217)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,10,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07815

namespace NOTTKernel.R07815
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07815
