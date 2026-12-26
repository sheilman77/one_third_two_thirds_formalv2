import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003190135848,[],[[789807976953800000,0,3,4],[75021881475300000,0,5,6],[5715827127980000,7,6,7],[39005935145550000000,25,7,20,173],[3987669810000000,1,0],[3987669810000000,1,1],[3987669810000000,1,2],[3987669810000000,1,3],[3987669810000000,1,4],[3987669810000000,1,5],[3987669810000000,1,6],[3987669810000000,1,7]]⟩
def wire : List Int := (([8,1,-9462235443062,22,0,0,0,783308838758,0,0,1,1,1,782910071777,0,1,0,398766981,2,1,1,782910071777,0,1,0,398766981,3,2,1,782511304796,0,2,2,797533962,1,797533962,5,2,1,782511304796,0,1,1,797533962,7,3,1,782112537815] ++ [0,2,5,1196300943,3,1196300943,11,3,1,782112537815,0,1,3,1196300943,15,4,1,781713770834,0,2,11,1595067924,7,1595067924,21,3,1,782112537815,0,1,5,7899276070481,23,4,1,923780654100,0,2,21,-566672465140,7,7331407304398,31,5,1,923381887119,0,2]) ++ ([23,1993834905,15,-708340581425,47,5,1,781315003853,0,1,15,1993834905,63,6,1,922983120138,0,2,47,-850008697710,31,2392601886,87,5,1,209732291056,0,1,23,4320460629973,95,6,1,209333524075,0,2,87,2392601886,31,5034508993017,127,7,1,208934757094,0,2,95,2791368867] ++ ([63,4998338541308,151,5,1,714845897006,0,1,23,1044673785470,159,6,1,714447130025,0,2,151,2392601886,31,1253608542564,191,7,1,714048363044,0,2,159,2791368867,63,1462543299658,215,6,1,797533962,0,2,151,5034508993017,87,1253608542564,223,7,1,398766981,0,3,215,2791368867] ++ [159,5748557356061,95,1462543299658,255,8,1,0,0,3,223,3190135848,191,5712386904352,127,1671478056752])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,151,159,191,215,223,255],22,255,-9462235443062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,783308838758,0,5795889516908,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] [⟨1,782910071777,0,5795490749927,[(0, 398766981)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,782910071777,0,5795490749927,[(0, 398766981)],[2,3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,782511304796,0,5794693215965,[(2, 797533962),(1, 797533962)],[3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,782511304796,0,5794693215965,[(1, 797533962)],[5,7,15,21,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,782112537815,0,5793496915022,[(5, 1196300943),(3, 1196300943)],[7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,782112537815,0,5793496915022,[(3, 1196300943)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,781713770834,0,5791901847098,[(11, 1595067924),(7, 1595067924)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,782112537815,0,5013378212112,[(5, 7899276070481)],[21,23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,923780654100,0,5580050677252,[(21, -566672465140),(7, 7331407304398)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,923381887119,0,6500242428523,[(23, 1993834905),(15, -708340581425)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,781315003853,0,5819807900350,[(15, 1993834905)],[47,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,922983120138,0,6669816598060,[(47, -850008697710),(31, 2392601886)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,209732291056,0,1259590047279,[(23, 4320460629973)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,209333524075,0,1465733435506,[(87, 2392601886),(31, 5034508993017)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,208934757094,0,1671478056752,[(95, 2791368867),(63, 4998338541308)],[127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,714845897006,0,5040490497732,[(23, 1044673785470)],[151,159,191,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,714447130025,0,5715178273219,[(151, 2392601886),(31, 1253608542564)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,714048363044,0,5712386904352,[(159, 2791368867),(63, 1462543299658)],[191,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,797533962,0,5981504715,[(151, 5034508993017),(87, 1253608542564)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,398766981,0,3190135848,[(215, 2791368867),(159, 5748557356061),(95, 1462543299658)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 3190135848),(191, 5712386904352),(127, 1671478056752)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(21, 88, 76388595911707),(20, 34, 65719997826266),(19, 8, 29585523509872),(18, 27, -142718302649194),(17, 13, -52381708295489),(16, 4, -4335047005232),(15, 27, -46085917834005),(14, 13, -5250456863400),(13, 4, 8768100372780),(12, 14, -110848488344188),(11, 5, -47281269691735),(10, 9, -59338708580877),(9, 4, -8513742147112),(8, 1, -1561763071638),(7, 5, -47291238866260),(6, 2, -18919685682352),(5, 3, -28379528523528),(4, 1, -9461039142119),(3, 2, -18922078284238),(2, 1, -9461836676081),(1, 1, -9461836676081),(0, 1, -9462235443062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,31,[]⟩,⟨3,23,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,11,[]⟩,⟨11,27,[1,8,10,16,19,22,26]⟩,⟨15,11,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,7,[6]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07213

namespace NOTTKernel.R07213
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07213
