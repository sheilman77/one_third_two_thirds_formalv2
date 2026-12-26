import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,21,151],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020056702159,[],[[29411309704840000,7,5,6],[337934436624300000,4,6,7],[36795246632740000000,32,8,100,997,9970,5],[22285224620000000,1,0],[22285224620000000,1,1],[22285224620000000,1,2],[22285224620000000,1,3],[22285224620000000,1,4],[22285224620000000,1,5],[22285224620000000,1,6],[22285224620000000,1,7],[22285224620000000,1,8]]⟩
def wire : List Int := (([9,7,-34518356721739,29,0,0,0,3699581365429,0,0,1,1,0,3697352842967,0,1,0,2228522462,2,1,0,3697352842967,0,1,0,2228522462,3,2,1,3695124320505,0,2,2,4457044924,1,4457044924,5,2,1,3695124320505,0,1,1,4457044924,7,3,1,3692895798043] ++ ([0,2,5,6685567386,3,6685567386,11,3,1,4669930170620,0,1,3,-2924417550345,15,4,1,4667701648158,0,2,11,8914089848,7,-3899223400460,21,3,1,3938912067906,0,1,5,-731363242203,23,4,1,3936683545444,0,2,21,8914089848,7,-975150989604,31,5,1,4911489395559,0,2] ++ [23,-4874029250575,15,-1218938737005,47,5,1,993324052499,0,1,15,18371887978295,63,6,1,1237111799900,0,2,47,-1462726484406,31,22046265573954,75,4,1,3983471982537,0,1,11,2745832752332,79,5,1,3981243460075,0,2,75,11142612310,15,3432290940415,95,6,1,4225031207476,0,2,79,-1462726484406])) ++ ([31,4118749128498,111,6,1,306865864416,0,2,79,22046265573954,47,4118749128498,127,7,1,550653611817,0,3,111,-1706514231807,95,25720643169613,63,4805207316581,149,4,1,7070011641825,0,1,21,-12524398295676,151,5,1,7067783119363,0,2,149,11142612310,23,-15655497869595,159,6,1,8042588969478,0,2] ++ ([151,-5848835100690,31,-18786597443514,191,7,1,4368211373819,0,2,159,25720643169613,63,-21917697017433,223,7,1,7356130781395,0,2,159,4805207316581,95,-21917697017433,255,8,1,3681753185736,0,3,223,29395020765272,191,5491665504664,127,-25048796591352,407,6,1,3386029933627,0,1,151,22090519114416,415,7,1,4360835783742] ++ [0,2,407,-6823640950805,159,25772272300152,447,8,1,686458188083,0,2,415,29395020765272,191,29454025485888,479,8,1,3674377595659,0,2,415,5491665504664,223,29454025485888,511,9,1,0,0,3,479,33069398360931,447,6178123692747,255,33135778671624])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511],29,511,-34518356721739,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3699581365429,0,24985252689570,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3697352842967,0,24983024167108,[(0, 2228522462)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩] [⟨2,3697352842967,0,24983024167108,[(0, 2228522462)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3695124320505,0,24978567122184,[(2, 4457044924),(1, 4457044924)],[3,7,11,15,23,31,47,63,75,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3695124320505,0,24978567122184,[(1, 4457044924)],[5,7,15,21,23,31,47,63,79,95,111,127,149,151,159,191,223,255,407,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3692895798043,0,24971881554798,[(5, 6685567386),(3, 6685567386)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,407,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4669930170620,0,28880019045106,[(3, -2924417550345)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4667701648158,0,28871104955258,[(11, 8914089848),(7, -3899223400460)],[15,31,47,63,79,95,111,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3938912067906,0,30073339810080,[(5, -731363242203)],[21,23,31,63,95,127,149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3936683545444,0,30064425720232,[(21, 8914089848),(7, -975150989604)],[23,31,63,95,127,151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4911489395559,0,34938454970807,[(23, -4874029250575),(15, -1218938737005)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,993324052499,0,10499216976963,[(15, 18371887978295)],[47,63,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1237111799900,0,12892189396853,[(47, -1462726484406),(31, 22046265573954)],[63,127,191,255,447,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3983471982537,0,28437876034729,[(11, 2745832752332)],[75,79,95,111,127,223,255,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3981243460075,0,28426733422419,[(75, 11142612310),(15, 3432290940415)],[79,95,111,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4225031207476,0,33807625249885,[(79, -1462726484406),(31, 4118749128498)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,306865864416,0,6380467848465,[(79, 22046265573954),(47, 4118749128498)],[111,127,255,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,550653611817,0,8086982080272,[(111, -1706514231807),(95, 25720643169613),(63, 4805207316581)],[127,255,511]⟩] (List.replicate 21 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7070011641825,0,50851165233940,[(21, -12524398295676)],[149,151,159,191,223,255,407,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,7067783119363,0,50840022621630,[(149, 11142612310),(23, -15655497869595)],[151,159,191,223,255,407,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,8042588969478,0,61345416758171,[(151, -5848835100690),(31, -18786597443514)],[159,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4368211373819,0,35632149178635,[(159, 25720643169613),(63, -21917697017433)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,7356130781395,0,62523423846819,[(159, 4805207316581),(95, -21917697017433)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3681753185736,0,33135778671624,[(223, 29395020765272),(191, 5491665504664),(127, -25048796591352)],[255,511]⟩] (List.replicate 151 (default : Site))) (HAppend.hAppend [⟨24,3386029933627,0,28749503507214,[(151, 22090519114416)],[407,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,4360835783742,0,35573144458019,[(407, -6823640950805),(159, 25772272300152)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,686458188083,0,6178123692747,[(415, 29395020765272),(191, 29454025485888)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3674377595659,0,33069398360931,[(415, 5491665504664),(223, 29454025485888)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 33069398360931),(447, 6178123692747),(255, 33135778671624)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,149,151,159,191,223,255,407,415,447,479]⟩
def initial : Sparse.Cells := [(28, 196, 423856038530156),(27, 49, -1298538219587235),(26, 47, -258301711782717),(25, 19, -622615289580066),(24, 5, -141600216022643),(23, 100, -3243654230507020),(22, 30, -1663885339172425),(21, 28, -1018904530347683),(20, 14, -807708681005526),(19, 5, -252052811594723),(18, 1, -47767432692232),(17, 42, -544432161238880),(16, 12, -165553679810356),(15, 16, -572766408320105),(14, 7, -242263748170018),(13, 2, -69380511904732),(12, 14, -264437095472677),(11, 5, -98207536300506),(10, 9, -357332316915727),(9, 4, -141674530036421),(8, 1, -35243034396556),(7, 5, -190066976191981),(6, 2, -74872177409396),(5, 3, -103514956760901),(4, 1, -34511671154353),(3, 2, -69023342308706),(2, 1, -34516128199277),(1, 1, -34516128199277),(0, 1, -34518356721739)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,24,[]⟩,⟨5,33,[]⟩,⟨7,25,[]⟩]
def batchB003 : List Choice := [⟨11,16,[]⟩,⟨15,18,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨75,7,[]⟩,⟨79,6,[]⟩,⟨95,2,[]⟩]
def batchB013 : List Choice := [⟨111,4,[]⟩,⟨127,1,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R09172

namespace NOTTKernel.R09172
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,21,151],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09172
