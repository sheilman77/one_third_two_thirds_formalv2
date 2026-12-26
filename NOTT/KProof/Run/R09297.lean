import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,31,159],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10023626688410,[],[[27170152809500000,7,5,6],[364149235952500000,4,6,7],[133824844213000000000,5,4,7],[35076675153130000000,32,8,100,953,9530,5],[26251876010000000,1,0],[26251876010000000,1,1],[26251876010000000,1,2],[26251876010000000,1,3],[26251876010000000,1,4],[26251876010000000,1,5],[26251876010000000,1,6],[26251876010000000,1,7],[26251876010000000,1,8]]⟩
def wire : List Int := (([9,7,-31256987149770,25,0,0,0,3531294203720,0,0,1,1,0,3528669016119,0,1,0,2625187601,2,1,0,3528669016119,0,1,0,2625187601,3,2,1,3526043828518,0,2,2,5250375202,1,5250375202,5,2,1,3659868672731,0,1,1,-262399313224,7,3,1,3657243485130] ++ [0,2,5,7875562803,3,-393598969836,11,3,1,3523418640917,0,1,3,7875562803,15,4,1,4595033089383,0,2,11,-4286457793864,7,-3751158417012,21,3,1,3389593796704,0,1,5,810824628081,23,4,1,3386968609103,0,2,21,10500750404,7,1081099504108,31,5,1,4589858857130,0,2]) ++ ([23,-6014451240135,15,25871161265,47,5,1,1200078472752,0,1,15,16974773083155,63,6,1,1194904240499,0,2,47,31045393518,31,20369727699786,79,5,1,3402830179434,0,1,15,5961014549745,95,6,1,3397655947181,0,2,79,31045393518,31,7153217459694,111,6,1,7875562803,0,2,79,20369727699786] ++ ([47,7153217459694,127,7,1,2701330550,0,3,111,36219625771,95,23764682316417,63,8345420369643,159,6,1,8097450229494,0,1,31,-21045548234184,191,7,1,4702495612863,0,2,159,23764682316417,63,-24553139606548,223,7,1,6905247319545,0,2,159,8345420369643,95,-24553139606548,255,8,1,3510292702914,0,3] ++ [223,27159636933048,191,9537623279592,127,-28060730978912,415,7,1,4587157526580,0,1,159,24572048920398,447,8,1,1192202909949,0,2,415,27159636933048,191,28082341623312,479,8,1,3394954616631,0,2,415,9537623279592,223,28082341623312,511,9,1,0,0,3,479,30554591549679,447,10729826189541,255,31592634326226])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511],25,511,-31256987149770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3531294203720,0,23425406847676,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] [⟨1,3528669016119,0,23422781660075,[(0, 2625187601)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,3528669016119,0,23422781660075,[(0, 2625187601)],[2,3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨3,3526043828518,0,23417531284873,[(2, 5250375202),(1, 5250375202)],[3,7,11,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3659868672731,0,23952830661725,[(1, -262399313224)],[5,7,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3657243485130,0,23944955098922,[(5, 7875562803),(3, -393598969836)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3523418640917,0,23409655722070,[(3, 7875562803)],[11,15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4595033089383,0,27696113515934,[(11, -4286457793864),(7, -3751158417012)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3389593796704,0,26243100927012,[(5, 810824628081)],[21,23,31,63,95,127,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3386968609103,0,26232600176608,[(21, 10500750404),(7, 1081099504108)],[23,31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4589858857130,0,32247051416743,[(23, -6014451240135),(15, 25871161265)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1200078472752,0,10721340432779,[(15, 16974773083155)],[47,63,111,127,191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1194904240499,0,11877323716957,[(47, 31045393518),(31, 20369727699786)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3402830179434,0,23937850672871,[(15, 5961014549745)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3397655947181,0,27296585663731,[(79, 31045393518),(31, 7153217459694)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,7875562803,0,3568122973085,[(79, 20369727699786),(47, 7153217459694)],[111,127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2701330550,0,3531903347314,[(111, 36219625771),(95, 23764682316417),(63, 8345420369643)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨17,8097450229494,0,62461512042987,[(31, -21045548234184)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,4702495612863,0,38812167812853,[(159, 23764682316417),(63, -24553139606548)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,6905247319545,0,58636933172991,[(159, 8345420369643),(95, -24553139606548)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,3510292702914,0,31592634326226,[(223, 27159636933048),(191, 9537623279592),(127, -28060730978912)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨21,4587157526580,0,37889463122589,[(159, 24572048920398)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1192202909949,0,10729826189541,[(415, 27159636933048),(191, 28082341623312)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,3394954616631,0,30554591549679,[(415, 9537623279592),(223, 28082341623312)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(479, 30554591549679),(447, 10729826189541),(255, 31592634326226)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(24, 148, 377641100423570),(23, 32, -747172234338687),(22, 32, -275783369108739),(21, 9, -291539556902357),(20, 84, -2574285947187028),(19, 23, -1187365144288834),(18, 23, -874574401939990),(17, 9, -512687997185939),(16, 38, -290075608650268),(15, 10, -101912675464676),(14, 14, -406041975938010),(13, 5, -147298096964563),(12, 14, -232024591110132),(11, 5, -92229304297513),(10, 9, -323278063078283),(9, 4, -122246444210780),(8, 1, -30705936647312),(7, 5, -177103169713288),(6, 2, -62482472048328),(5, 3, -94794306826196),(4, 1, -31516761275393),(3, 2, -62498223173934),(2, 1, -31254361962169),(1, 1, -31254361962169),(0, 1, -31256987149770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,22,[]⟩,⟨7,20,[]⟩,⟨11,19,[]⟩]
def batchB004 : List Choice := [⟨15,18,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,18,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09297

namespace NOTTKernel.R09297
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,31,159],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09297
