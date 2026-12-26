import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023655607216,[],[[355793445316600000,4,4,5],[28841310936680000,7,6,7],[177896722658300000000,25,7,20,173],[29569509020000000,1,0],[29569509020000000,1,1],[29569509020000000,1,2],[29569509020000000,1,3],[29569509020000000,1,4],[29569509020000000,1,5],[29569509020000000,1,6],[29569509020000000,1,7]]⟩
def wire : List Int := (([8,1,-27969461398693,21,0,0,0,3581590060379,0,0,1,1,1,3578633109477,0,1,0,2956950902,2,1,1,3578633109477,0,1,0,2956950902,3,2,1,3575676158575,0,2,2,5913901804,1,5913901804,5,2,1,3834693786766,0,1,1,-512121354578,7,3,1,3831736835864] ++ [0,2,5,8870852706,3,-768182031867,11,3,1,3572719207673,0,1,3,8870852706,15,4,1,4804648296485,0,2,11,-4927716355248,7,-3891645842484,21,3,1,14784754508,0,1,5,11459727096774,23,4,1,11827803606,0,2,21,11827803608,7,15279636129032,31,5,1,984739264227,0,2]) ++ ([23,-4864557303105,15,19099545161290,47,5,1,8100608170559,0,1,15,-16479799370370,63,6,1,4280699138301,0,2,47,22919454193548,31,-19775759244444,111,6,1,4496669342658,0,1,47,21623632967406,127,7,1,676760310400,0,2,111,26739363225806,63,25227571795307,143,5,1,4127887986085,0,1,15,3383801552000] ++ ([159,6,1,307978953827,0,2,143,22919454193548,31,4060561862400,175,6,1,7423847860159,0,2,143,-19775759244444,47,4060561862400,191,7,1,3603938827901,0,3,175,26739363225806,159,-23071719118518,63,4737322172800,239,7,1,3819909032258,0,2,175,25227571795307,111,4737322172800,255,8,1,0,0,3] ++ [239,30559272258064,191,28831510623208,127,5414082483200])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,143,159,175,191,239,255],21,255,-27969461398693,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3581590060379,0,15918186560691,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,143,159,175,191,239,255]⟩] [⟨1,3578633109477,0,15915229609789,[(0, 2956950902)],[1,3,5,7,11,15,21,23,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3578633109477,0,19473164062954,[(0, 2956950902)],[2,3,7,11,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩] [⟨3,3575676158575,0,19467250161150,[(2, 5913901804),(1, 5913901804)],[3,7,11,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3834693786766,0,16427350964367,[(1, -512121354578)],[5,7,15,21,23,31,47,63,111,127,143,159,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3831736835864,0,20235432193017,[(5, 8870852706),(3, -768182031867)],[7,15,23,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3572719207673,0,23992182173132,[(3, 8870852706)],[11,15,31,47,63,111,127,143,159,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4804648296485,0,28919898528380,[(11, -4927716355248),(7, -3891645842484)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,14784754508,0,4967623867593,[(5, 11459727096774)],[21,23,31,63,127,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,11827803606,0,4955796063985,[(21, 11827803608),(7, 15279636129032)],[23,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,984739264227,0,9820353367090,[(23, -4864557303105),(15, 19099545161290)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,8100608170559,0,53561108472055,[(15, -16479799370370)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4280699138301,0,30641654278507,[(47, 22919454193548),(31, -19775759244444)],[63,127,191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4496669342658,0,32153445709006,[(47, 21623632967406)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,676760310400,0,5414082483200,[(111, 26739363225806),(63, 25227571795307)],[127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4127887986085,0,28679245698238,[(15, 3383801552000)],[143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,307978953827,0,5759791504690,[(143, 22919454193548),(31, 4060561862400)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,7423847860159,0,55570873849014,[(143, -19775759244444),(47, 4060561862400)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3603938827901,0,28831510623208,[(175, 26739363225806),(159, -23071719118518),(63, 4737322172800)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨19,3819909032258,0,30559272258064,[(175, 25227571795307),(111, 4737322172800)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 30559272258064),(191, 28831510623208),(127, 5414082483200)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,143,159,175,191,239]⟩
def initial : Sparse.Cells := [(20, 72, 166730666282150),(19, 15, -332457808389463),(18, 38, -1053344715010578),(17, 10, -470778195461832),(16, 14, -139716849996654),(15, 5, -146442101969881),(14, 19, -104320865051473),(13, 5, -137641941744701),(12, 14, -453561744570100),(11, 5, -245760106581731),(10, 9, -144417075756113),(9, 4, -57095462620262),(8, 1, -17018898705595),(7, 5, -163361109729881),(6, 2, -55903439386562),(5, 3, -85927300105371),(4, 1, -28478625802369),(3, 2, -55921181091974),(2, 1, -27966504447791),(1, 1, -27966504447791),(0, 1, -27969461398693)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,67,[]⟩]
def batchB001 : List Choice := [⟨2,28,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,56,[]⟩,⟨7,18,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩]
def batchB007 : List Choice := [⟨21,48,[46]⟩,⟨23,15,[]⟩,⟨31,5,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨143,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07288

namespace NOTTKernel.R07288
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07288
