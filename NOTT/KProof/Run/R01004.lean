import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002566254944,[],[[549664809995200000,0,1,2],[97530112857400000,0,4,5],[302974326030400000,0,5,6],[24915375558500000000,25,7,20,173],[3207818680000000,1,0],[3207818680000000,1,1],[3207818680000000,1,2],[3207818680000000,1,3],[3207818680000000,1,4],[3207818680000000,1,5],[3207818680000000,1,6],[3207818680000000,1,7]]⟩
def wire : List Int := (([8,4,-7496113019118,22,0,0,0,500873766114,0,0,1,1,1,500552984246,0,1,0,320781868,2,1,1,500552984246,0,1,0,320781868,3,2,1,500232202378,0,2,2,641563736,1,641563736,5,2,1,500232202378,0,1,1,5497289663688,7,3,1,499911420510] ++ [0,2,5,962345604,3,962345604,9,2,1,500232202378,0,1,1,641563736,11,3,1,499911420510,0,2,9,962345604,3,962345604,13,3,1,499911420510,0,2,9,5497610445556,5,962345604,15,4,1,499590638642,0,3,13,1283127472,11,1283127472,7,1283127472,23,4]) ++ ([1,499590638642,0,1,7,1283127472,31,5,1,499269856774,0,2,23,1603909340,15,1603909340,37,3,1,499911420510,0,1,5,976263474178,39,4,1,499590638642,0,2,37,1283127472,7,976584256046,45,4,1,499590638642,0,2,37,1283127472,13,976584256046,47,5,1,499269856774] ++ ([0,3,45,1603909340,39,1603909340,15,976905037914,55,5,1,499269856774,0,2,39,1603909340,23,1603909340,63,6,1,498949074906,0,3,55,1924691208,47,1924691208,31,1924691208,95,6,1,498949074906,0,1,31,3031667951512,127,7,1,498628293038,0,2,95,2245473076,63,2245473076] ++ [223,7,1,320781868,0,1,95,3490398051266,255,8,1,0,0,2,223,2566254944,127,3989026344304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255],22,255,-7496113019118,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,500873766114,0,3998008236608,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] [⟨1,500552984246,0,3997687454740,[(0, 320781868)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,500552984246,0,3997687454740,[(0, 320781868)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,500232202378,0,3997045891004,[(2, 641563736),(1, 641563736)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,500232202378,0,3997045891004,[(1, 5497289663688)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,499911420510,0,3996083545400,[(5, 962345604),(3, 962345604)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,500232202378,0,3997045891004,[(1, 641563736)],[9,11,13,15,31,45,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,499911420510,0,3996083545400,[(9, 962345604),(3, 962345604)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,499911420510,0,3996083545400,[(9, 5497610445556),(5, 962345604)],[13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,499590638642,0,3994800417928,[(13, 1283127472),(11, 1283127472),(7, 1283127472)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,499590638642,0,3994800417928,[(7, 1283127472)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,499269856774,0,3993196508588,[(23, 1603909340),(15, 1603909340)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,499911420510,0,3996083545400,[(5, 976263474178)],[37,39,45,47,55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,499590638642,0,3994800417928,[(37, 1283127472),(7, 976584256046)],[39,47,55,63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,499590638642,0,3994800417928,[(37, 1283127472),(13, 976584256046)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,499269856774,0,3993196508588,[(45, 1603909340),(39, 1603909340),(15, 976905037914)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,499269856774,0,3993196508588,[(39, 1603909340),(23, 1603909340)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,498949074906,0,3991271817380,[(55, 1924691208),(47, 1924691208),(31, 1924691208)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,498949074906,0,3492964306210,[(31, 3031667951512)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,498628293038,0,3989026344304,[(95, 2245473076),(63, 2245473076)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,320781868,0,2566254944,[(95, 3490398051266)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2566254944),(127, 3989026344304)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(21, 55, 13730833807570),(20, 11, 11325004228288),(19, 44, -173139558374478),(18, 11, -27069374335638),(17, 33, -146168984854184),(16, 7, -32047960223534),(15, 15, -53766817638244),(14, 3, -3062867915736),(13, 4, -15077120087552),(12, 1, -1022239099384),(11, 11, -60417721802270),(10, 3, -16982067501362),(9, 8, -43453297303648),(8, 2, -3995080455916),(7, 3, -22482564983730),(6, 1, -7495150673514),(5, 3, -16985916883778),(4, 1, -1998502573562),(3, 2, -14990301347028),(2, 1, -7495792237250),(1, 1, -7495792237250),(0, 1, -7496113019118)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩]
def batchB001 : List Choice := [⟨2,81,[]⟩]
def batchB002 : List Choice := [⟨3,33,[]⟩,⟨5,6,[]⟩,⟨7,8,[]⟩,⟨9,10,[]⟩,⟨11,10,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB017))⟩
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB017))
end NOTTKernel.R01004

namespace NOTTKernel.R01004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01004
