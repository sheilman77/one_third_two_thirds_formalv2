import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10054663741020,[],[[305858641273900000,3,1,2,1],[28164727892800000,4,1,2],[33195326166660000,7,4,5],[15870587239100000000,1,6],[1740282998616000000,27,7958],[20701075001000000,21],[78091058600000000,1,0],[78091058600000000,1,1],[78091058600000000,1,2],[78091058600000000,1,3],[78091058600000000,1,4],[78091058600000000,1,5]]⟩
def wire : List Int := (([7,6,-24866465957303,24,0,0,0,3720550965976,-10441697991696,0,1,1,0,3712544707021,-10441697991696,1,0,8006258955,2,1,1,46854635158,0,1,0,3673696330818,3,2,1,38848376203,0,2,2,16012517910,1,7347392661636,5,2,1,7849535202796,-10441697991696,1,1,-8273980991550,7,3,1,4175838871978] ++ [0,2,5,11021088992454,3,-12410971487325,9,2,1,3704735601161,-10441697991696,1,1,15618211720,11,3,1,31039270343,0,2,9,11021088992454,3,23427317580,13,3,1,7841726096936,-10441697991696,2,9,-12410971487325,5,23427317580,15,4,1,4168029766118,0,3,13,14694785323272,11,-16547961983100,7,31236423440,21,3]) ++ ([1,3697123648398,-10441697991696,1,5,12457234663194,23,4,1,23427317580,0,2,21,14694785323272,7,16609646217592,29,4,1,3689314542538,-10441697991696,2,21,31236423440,13,16609646217592,31,5,1,15618211720,0,3,29,18368481654090,23,39045529300,15,20762057771990,37,3,1,11161258713602,-10441697991696,1,5,-9935170532418,39,4] ++ ([1,7487562382784,0,2,37,14694785323272,7,-13246894043224,45,4,1,11153449607742,-10441697991696,2,37,31236423440,13,-13246894043224,47,5,1,7479753276924,0,3,45,18368481654090,39,39045529300,15,-16558617554030,53,4,1,7008847159204,-10441697991696,2,37,16609646217592,21,-13246894043224,55,5,1,3335150828386,0,3,53,18368481654090] ++ [39,20762057771990,23,-16558617554030,61,5,1,7001038053344,-10441697991696,3,53,39045529300,45,20762057771990,29,-16558617554030,63,6,1,3327341722526,0,4,61,22042177984908,55,46854635160,47,24914469326388,31,-19870341064836,111,6,1,4152411554398,0,1,47,19964050335156,127,7,1,0,0,2,111,29066880880786,63,23291392057682])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127],24,127,-24866465957303,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3720550965976,-10441697991696,11348282948044,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩] [⟨1,3712544707021,-10441697991696,15005966760952,[(0, 8006258955)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩]) (HAppend.hAppend [⟨2,46854635158,0,7674586617226,[(0, 3673696330818)],[2,3,7,11,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,38848376203,0,7658574099316,[(2, 16012517910),(1, 7347392661636)],[3,7,11,15,23,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7849535202796,-10441697991696,30612116508612,[(1, -8273980991550)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4175838871978,0,20069742739738,[(5, 11021088992454),(3, -12410971487325)],[7,15,23,31,39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3704735601161,-10441697991696,18656235774190,[(1, 15618211720)],[9,11,13,15,29,31,45,47,61,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,31039270343,0,7635146781736,[(9, 11021088992454),(3, 23427317580)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,7841726096936,-10441697991696,38399178864528,[(9, -12410971487325),(5, 23427317580)],[13,15,29,31,45,47,61,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4168029766118,0,24183108764836,[(13, 14694785323272),(11, -16547961983100),(7, 31236423440)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3697123648398,-10441697991696,18154881845418,[(5, 12457234663194)],[21,23,29,31,53,55,61,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,23427317580,0,3460096522146,[(21, 14694785323272),(7, 16609646217592)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3689314542538,-10441697991696,21789532646936,[(21, 31236423440),(13, 16609646217592)],[29,31,61,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,15618211720,0,3421050992846,[(29, 18368481654090),(23, 39045529300),(15, 20762057771990)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,11161258713602,-10441697991696,58316374564524,[(5, -9935170532418)],[37,39,45,47,53,55,61,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,7487562382784,0,44100304464832,[(37, 14694785323272),(7, -13246894043224)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,11153449607742,-10441697991696,66095627814580,[(37, 31236423440),(13, -13246894043224)],[45,47,61,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7479753276924,0,48205861384070,[(45, 18368481654090),(39, 39045529300),(15, -16558617554030)],[47,63,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7008847159204,-10441697991696,41706728346932,[(37, 16609646217592),(21, -13246894043224)],[53,55,61,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3335150828386,0,23338246692842,[(53, 18368481654090),(39, 20762057771990),(23, -16558617554030)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,7001038053344,-10441697991696,45333570042590,[(53, 39045529300),(45, 20762057771990),(29, -16558617554030)],[61,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨21,3327341722526,0,23291392057682,[(61, 22042177984908),(55, 46854635160),(47, 24914469326388),(31, -19870341064836)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,4152411554398,0,29066880880786,[(47, 19964050335156)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 29066880880786),(63, 23291392057682)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,111]⟩
def initial : Sparse.Cells := [(23, 63, 352516272856037),(22, 15, -299981447603511),(21, 48, -901492311520978),(20, 8, -328905730041686),(19, 10, -202336568608766),(18, 2, -81263461058044),(17, 15, -599442202630851),(16, 3, -171218083206683),(15, 4, -153734626846097),(14, 1, -53509309214012),(13, 15, -106809288327387),(12, 3, -89112597489439),(11, 4, -41772600868037),(10, 1, -31116904018400),(9, 8, -228607273200389),(8, 2, -91246222329663),(7, 3, -52462722004301),(6, 1, -35284539478324),(5, 3, -85621118817381),(4, 1, -43574138681594),(3, 2, -38687824145287),(2, 1, -21192769626485),(1, 1, -35300157690044),(0, 1, -35308163948999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,76,[]⟩]
def batchB001 : List Choice := [⟨3,25,[]⟩,⟨5,24,[]⟩,⟨7,8,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩]
def batchB008 : List Choice := [⟨21,14,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R03371

namespace NOTTKernel.R03371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03371
