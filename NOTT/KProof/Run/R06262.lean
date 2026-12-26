import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003597023961,[],[[794514069520000000,0,5,6],[2054859304800000000,27,9418],[3996693290000000,1,0],[3996693290000000,1,1],[3996693290000000,1,2],[3996693290000000,1,3],[3996693290000000,1,4],[3996693290000000,1,5],[3996693290000000,1,6],[3996693290000000,1,7],[3996693290000000,1,8]]⟩
def wire : List Int := (([9,6,-22026835464991,22,0,0,0,2058456328761,-12329155828800,0,1,1,0,2058056659432,-12329155828800,1,0,399669329,2,1,1,2058056659432,0,1,0,399669329,3,2,1,2057656990103,0,2,2,799338658,1,799338658,5,2,1,2057656990103,-12329155828800,1,1,799338658,7,3,1,2057257320774] ++ [0,2,5,1199007987,3,1199007987,9,2,1,2057656990103,-12329155828800,1,1,799338658,11,3,1,2057257320774,0,2,9,1199007987,3,1199007987,13,3,1,2057257320774,-12329155828800,2,9,1199007987,5,1199007987,15,4,1,2056857651445,0,3,13,1598677316,11,1598677316,7,1598677316,23,4]) ++ ([1,2056857651445,0,1,7,1598677316,31,5,1,2056457982116,0,2,23,1998346645,15,1998346645,39,4,1,2056857651445,0,1,7,1598677316,47,5,1,2056457982116,0,2,39,1998346645,15,1998346645,55,5,1,2056457982116,0,2,39,1998346645,23,1998346645,63,6,1,2056058312787] ++ ([0,3,55,2398015974,47,2398015974,31,2398015974,95,6,1,2056058312787,0,1,31,7947538711174,127,7,1,2055658643458,0,2,95,2797685303,63,2797685303,223,7,1,2055658643458,0,1,95,2797685303,255,8,1,2055258974129,0,2,223,3197354632,127,3197354632,479,8,1,399669329] ++ [0,1,223,16442071793032,511,9,1,0,0,2,479,3597023961,255,18497330767161])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,479,511],22,511,-22026835464991,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2058456328761,-12329155828800,18511718863005,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩] [⟨1,2058056659432,-12329155828800,18511319193676,[(0, 399669329)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,2058056659432,0,18511319193676,[(0, 399669329)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩] (HAppend.hAppend [⟨3,2057656990103,0,18510519855018,[(2, 799338658),(1, 799338658)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2057656990103,-12329155828800,18510519855018,[(1, 799338658)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2057257320774,0,18509320847031,[(5, 1199007987),(3, 1199007987)],[7,15,23,31,39,47,55,63,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2057656990103,-12329155828800,18510519855018,[(1, 799338658)],[9,11,13,15,31,47,63,95,127,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2057257320774,0,18509320847031,[(9, 1199007987),(3, 1199007987)],[11,15,31,47,63,95,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2057257320774,-12329155828800,18509320847031,[(9, 1199007987),(5, 1199007987)],[13,15,31,47,63,95,127,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2056857651445,0,18507722169715,[(13, 1598677316),(11, 1598677316),(7, 1598677316)],[15,31,47,63,95,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2056857651445,0,18507722169715,[(7, 1598677316)],[23,31,55,63,95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2056457982116,0,18505723823070,[(23, 1998346645),(15, 1998346645)],[31,63,95,127,223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2056857651445,0,18507722169715,[(7, 1598677316)],[39,47,55,63,127,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,2056457982116,0,18505723823070,[(39, 1998346645),(15, 1998346645)],[47,63,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2056457982116,0,18505723823070,[(39, 1998346645),(23, 1998346645)],[55,63,127,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,2056058312787,0,18503325807096,[(55, 2398015974),(47, 2398015974),(31, 2398015974)],[63,127,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2056058312787,0,16448466502296,[(31, 7947538711174)],[95,127,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,2055658643458,0,18500528121793,[(95, 2797685303),(63, 2797685303)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨18,2055658643458,0,16445668816993,[(95, 2797685303)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2055258974129,0,18497330767161,[(223, 3197354632),(127, 3197354632)],[255,511]⟩] (List.replicate 223 (default : Site))) (HAppend.hAppend [⟨20,399669329,0,3597023961,[(223, 16442071793032)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(479, 3597023961),(255, 18497330767161)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,479]⟩
def initial : Sparse.Cells := [(21, 61, 25164077867654),(20, 11, 26087245408983),(19, 50, -925829273162950),(18, 11, -154775544314369),(17, 39, -771213596580181),(16, 11, -154806318852702),(15, 28, -616516387454296),(14, 6, -132125042550336),(13, 11, -242229244675616),(12, 3, -66068516315103),(11, 11, -242229244675616),(10, 3, -66068516315103),(9, 8, -176182710173608),(8, 2, -68707186555634),(7, 3, -66073312347051),(6, 1, -34354792285804),(5, 3, -66073312347051),(4, 1, -34354792285804),(3, 2, -44051272914008),(2, 1, -22026435795662),(1, 1, -34355591624462),(0, 1, -34355991293791)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,35,[]⟩,⟨7,8,[]⟩,⟨9,24,[]⟩]
def batchB005 : List Choice := [⟨11,5,[]⟩,⟨13,7,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨39,5,[]⟩,⟨47,3,[]⟩,⟨55,3,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06262

namespace NOTTKernel.R06262
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06262
