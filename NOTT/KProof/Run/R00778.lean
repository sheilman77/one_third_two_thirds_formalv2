import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,21],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007659871570,[],[[256393555121900000,0,1,2],[350637656692200000,0,3,4],[169839367634500000,4,1,2],[12483193521100000,4,3,4],[40806859395900000,4,5,6],[84919683817250000000,25,6,20,157],[10942673670000000,1,0],[10942673670000000,1,1],[10942673670000000,1,2],[10942673670000000,1,3],[10942673670000000,1,4],[10942673670000000,1,5],[10942673670000000,1,6]]⟩
def wire : List Int := (([7,4,-14531360118225,30,0,0,0,1829696607546,0,0,1,1,1,1961333164701,0,1,0,-131636557155,2,1,1,6565604197,0,1,0,1823131003349,3,2,1,138202161352,0,2,2,-263273114310,1,3646262006698,5,2,1,3573784672567,0,1,1,-660967464513,7,3,1,1750653669218] ++ ([0,2,5,5469393010047,3,-4837354523598,9,2,1,1826319197240,0,1,1,270027934922,11,3,1,3188193891,0,2,9,5469393010047,3,405041902383,13,3,1,3438770705106,0,2,9,-2273418972379,5,405041902383,15,4,1,1615639701757,0,3,13,7292524013396,11,-6449806031464,7,540055869844,21,3] ++ [1,3718141969169,0,1,5,3073304677116,23,4,1,1895010965820,0,2,21,7292524013396,7,2928947380514,29,4,1,3583128001708,0,2,21,540055869844,13,-577429186408,31,5,1,1759996998359,0,3,29,9115655016745,23,675069837305,15,-721786483010,37,3,1,3134914417601,0,1,5,1316610764898,39,4])) ++ (([1,1311783414252,0,2,37,7292524013396,7,1755481019864,45,4,1,2999900450140,0,2,37,540055869844,13,1755481019864,47,5,1,1176769446791,0,3,45,9115655016745,39,675069837305,15,2194351274830,53,4,1,3279271714203,0,2,37,2928947380514,21,1755481019864,55,5,1,1456140710854,0,3,53,9115655016745] ++ [39,2784590083912,23,2194351274830,61,5,1,3144257746742,0,3,53,675069837305,45,-721786483010,29,2194351274830,63,6,1,1321126743393,0,4,61,10938786020094,55,810083804766,47,-866143779612,31,2633221529796,85,4,1,2397015225776,0,1,21,5284506973572,87,5,1,573884222427,0,2,85,9115655016745,23,6605633716965]) ++ ([93,5,1,2262001258315,0,2,85,675069837305,29,6605633716965,95,6,1,438870254966,0,3,93,10938786020094,87,810083804766,31,7926760460358,117,5,1,1958144970810,0,2,85,2194351274830,53,6605633716965,119,6,1,135013967461,0,3,117,10938786020094,87,2633221529796,55,7926760460358,125,6,1,1823131003349] ++ [0,3,117,810083804766,93,2633221529796,61,7926760460358,127,7,1,0,0,4,125,12761917023443,119,945097772227,95,3072091784762,63,9247887203751])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127],30,127,-14531360118225,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1829696607546,0,5792159522068,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (HAppend.hAppend [⟨1,1961333164701,0,7878563639727,[(0, -131636557155)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] [⟨2,6565604197,0,3969028518719,[(0, 1823131003349)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,138202161352,0,4232301633029,[(2, -263273114310),(1, 3646262006698)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3573784672567,0,16281687291355,[(1, -660967464513)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1750653669218,0,10812294281308,[(5, 5469393010047),(3, -4837354523598)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1826319197240,0,9296652740693,[(1, 270027934922)],[9,11,13,15,29,31,45,47,61,63,93,95,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3188193891,0,3827259730646,[(9, 5469393010047),(3, 405041902383)],[11,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3438770705106,0,17569589775506,[(9, -2273418972379),(5, 405041902383)],[13,15,29,31,45,47,61,63,93,95,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1615639701757,0,10277065762110,[(13, 7292524013396),(11, -6449806031464),(7, 540055869844)],[15,31,47,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3718141969169,0,17476477032384,[(5, 3073304677116)],[21,23,29,31,53,55,61,63,85,87,93,95,117,119,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,1895010965820,0,10183953018988,[(21, 7292524013396),(7, 2928947380514)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3583128001708,0,20114507261865,[(21, 540055869844),(13, -577429186408)],[29,31,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1759996998359,0,10998852245120,[(29, 9115655016745),(23, 675069837305),(15, -721786483010)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,3134914417601,0,16349337274840,[(5, 1316610764898)],[37,39,45,47,53,55,61,63,117,119,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1311783414252,0,9056813261444,[(37, 7292524013396),(7, 1755481019864)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,2999900450140,0,17497398440884,[(37, 540055869844),(13, 1755481019864)],[45,47,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1176769446791,0,8381743424139,[(45, 9115655016745),(39, 675069837305),(15, 2194351274830)],[47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3279271714203,0,17987513249330,[(37, 2928947380514),(21, 1755481019864)],[53,55,61,63,117,119,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1456140710854,0,8871858232585,[(53, 9115655016745),(39, 2784590083912),(23, 2194351274830)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3144257746742,0,20186673223845,[(53, 675069837305),(45, -721786483010),(29, 2194351274830)],[61,63,125,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1321126743393,0,9247887203751,[(61, 10938786020094),(55, 810083804766),(47, -866143779612),(31, 2633221529796)],[63,127]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨22,2397015225776,0,12693974318768,[(21, 5284506973572)],[85,87,93,95,117,119,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,573884222427,0,3578319302023,[(85, 9115655016745),(23, 6605633716965)],[87,95,119,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2262001258315,0,14010877804856,[(85, 675069837305),(29, 6605633716965)],[93,95,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,438870254966,0,3072091784762,[(93, 10938786020094),(87, 810083804766),(31, 7926760460358)],[95,127]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,1958144970810,0,11883883792321,[(85, 2194351274830),(53, 6605633716965)],[117,119,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,135013967461,0,945097772227,[(117, 10938786020094),(87, 2633221529796),(55, 7926760460358)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨28,1823131003349,0,12761917023443,[(117, 810083804766),(93, 2633221529796),(61, 7926760460358)],[125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨29,0,0,0,[(125, 12761917023443),(119, 945097772227),(95, 3072091784762),(63, 9247887203751)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,85,87,93,95,117,119,125]⟩
def initial : Sparse.Cells := [(29, 105, 276725359083795),(28, 15, -69480018137784),(27, 18, 32917956379052),(26, 3, -13134118217839),(25, 24, -45550144465182),(24, 4, -30924953417101),(23, 5, -11116772987349),(22, 1, -6966152489205),(21, 48, -367231738558358),(20, 8, -101798167719190),(19, 10, -68081222728602),(18, 2, -21573584437394),(17, 15, -149254252501430),(16, 3, -41541645415770),(15, 4, -44965903376917),(14, 1, -14007353374995),(13, 15, -170215388070308),(12, 3, -44450771916096),(11, 4, -39688810382749),(10, 1, -12250659462777),(9, 8, -110348758306838),(8, 2, -31585309950347),(7, 3, -32101728823513),(6, 1, -14392968740458),(5, 3, -43517517074910),(4, 1, -15323964139893),(3, 2, -23988236897868),(2, 1, -12708229114876),(1, 1, -14662996675380),(0, 1, -14531360118225)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,22,[]⟩,⟨2,59,[]⟩]
def batchB002 : List Choice := [⟨3,22,[]⟩,⟨5,2,[]⟩,⟨7,4,[]⟩,⟨9,6,[]⟩,⟨11,7,[]⟩,⟨13,2,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,2,[]⟩,⟨45,0,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00778

namespace NOTTKernel.R00778
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,21],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00778
