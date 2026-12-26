import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003831509008,[],[[357508097885500000,0,3,4],[121092108887100000,0,5,6],[448052531517600000,0,6,7],[36673630854900000000,25,7,20,173],[4789386260000000,1,0],[4789386260000000,1,1],[4789386260000000,1,2],[4789386260000000,1,3],[4789386260000000,1,4],[4789386260000000,1,5],[4789386260000000,1,6],[4789386260000000,1,7]]⟩
def wire : List Int := (([8,1,-9459230978363,23,0,0,0,737304126106,0,0,1,1,1,736825187480,0,1,0,478938626,2,1,1,736825187480,0,1,0,478938626,3,2,1,736346248854,0,2,2,957877252,1,957877252,5,2,1,736346248854,0,1,1,957877252,7,3,1,735867310228] ++ [0,2,5,1436815878,3,1436815878,11,3,1,735867310228,0,1,3,1436815878,15,4,1,735388371602,0,2,11,1915754504,7,1915754504,21,3,1,735867310228,0,1,5,3576517794733,23,4,1,735388371602,0,2,21,1915754504,7,3576996733359,31,5,1,734909432976,0,2]) ++ ([23,2394693130,15,2394693130,47,5,1,734909432976,0,1,15,2394693130,63,6,1,734430494350,0,2,47,2873631756,31,2873631756,85,4,1,735388371602,0,1,21,1212836843375,87,5,1,734909432976,0,2,85,2394693130,23,1213315782001,95,6,1,734430494350,0,2,87,2873631756] ++ ([31,1213794720627,127,7,1,733951555724,0,2,95,3352570382,63,3352570382,151,5,1,1436815878,0,1,23,8150283093796,159,6,1,957877252,0,2,151,2873631756,31,8884234649520,191,7,1,478938626,0,2,159,3352570382,63,9618186205244,215,6,1,957877252,0,2,151,1213794720627] ++ [87,4403709334344,223,7,1,478938626,0,3,215,3352570382,159,1214273659253,95,5137660890068,255,8,1,0,0,3,223,3831509008,191,3831509008,127,5871612445792])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,151,159,191,215,223,255],23,255,-9459230978363,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,737304126106,0,5885022727320,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,151,159,191,215,223,255]⟩] [⟨1,736825187480,0,5884543788694,[(0, 478938626)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,151,159,191,215,223,255]⟩]) (HAppend.hAppend [⟨2,736825187480,0,5884543788694,[(0, 478938626)],[2,3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨3,736346248854,0,5883585911442,[(2, 957877252),(1, 957877252)],[3,7,11,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,736346248854,0,5883585911442,[(1, 957877252)],[5,7,15,21,23,31,47,63,85,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,735867310228,0,5882149095564,[(5, 1436815878),(3, 1436815878)],[7,15,23,31,47,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,735867310228,0,5882149095564,[(3, 1436815878)],[11,15,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,735388371602,0,5880233341060,[(11, 1915754504),(7, 1915754504)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,735867310228,0,5626124950239,[(5, 3576517794733)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,735388371602,0,5624209195735,[(21, 1915754504),(7, 3576996733359)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,734909432976,0,5877838647930,[(23, 2394693130),(15, 2394693130)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,734909432976,0,5877838647930,[(15, 2394693130)],[47,63,127,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,734430494350,0,5874965016174,[(47, 2873631756),(31, 2873631756)],[63,127,191,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,735388371602,0,4413288106864,[(21, 1212836843375)],[85,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,734909432976,0,4410893413734,[(85, 2394693130),(23, 1213315782001)],[87,95,127,215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,734430494350,0,5141492399076,[(87, 2873631756),(31, 1213794720627)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,733951555724,0,5871612445792,[(95, 3352570382),(63, 3352570382)],[127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1436815878,0,10057711146,[(23, 8150283093796)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,957877252,0,7184079390,[(151, 2873631756),(31, 8884234649520)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,478938626,0,3831509008,[(159, 3352570382),(63, 9618186205244)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,957877252,0,7184079390,[(151, 1213794720627),(87, 4403709334344)],[215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,478938626,0,3831509008,[(215, 3352570382),(159, 1214273659253),(95, 5137660890068)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3831509008),(191, 3831509008),(127, 5871612445792)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(22, 91, 34083359507206),(21, 36, 35495570917274),(20, 9, 12627191320185),(19, 27, 34995286582323),(18, 13, 18285198119559),(17, 4, 9083689922192),(16, 28, -201054031542071),(15, 14, -83159801687149),(14, 5, -23330224156235),(13, 1, -4668439524377),(12, 14, -117988101825618),(11, 5, -47260234494865),(10, 9, -70768098175337),(9, 4, -23517442452992),(8, 1, -5881276367752),(7, 5, -47272207960515),(6, 2, -18912714693214),(5, 3, -28369072039821),(4, 1, -9457794162485),(3, 2, -18915588324970),(2, 1, -9458752039737),(1, 1, -9458752039737),(0, 1, -9459230978363)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,57,[]⟩]
def batchB001 : List Choice := [⟨2,51,[]⟩,⟨3,41,[]⟩]
def batchB003 : List Choice := [⟨5,30,[]⟩,⟨7,19,[]⟩,⟨11,26,[22,25]⟩,⟨15,16,[15]⟩]
def batchB007 : List Choice := [⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,7,[6]⟩,⟨63,3,[2]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07179

namespace NOTTKernel.R07179
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07179
