import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020006558199,[],[[75001386365350000,2,2,3],[85148193177000000,4,4,5],[38242451704610000,7,5,6],[23540104788520000000,1,7],[1472735511384000000000,5,6,7],[25008197750000000,1,0],[25008197750000000,1,1],[25008197750000000,1,2],[25008197750000000,1,3],[25008197750000000,1,4],[25008197750000000,1,5],[25008197750000000,1,6]]⟩
def wire : List Int := (([8,7,-19525186819274,22,0,0,0,2371516217274,0,0,1,1,0,2369015397499,0,1,0,2500819775,2,1,0,2369015397499,0,1,0,2500819775,3,2,1,2366514577724,0,2,2,5001639550,1,5001639550,5,2,1,928474735050,0,1,1,2881081324898,7,3,1,925973915275] ++ [0,2,5,7502459325,3,4321621987347,11,3,1,6349281018392,0,1,3,-11948299322004,15,4,1,4908740355943,0,2,11,5762162649796,7,-15931065762672,21,3,1,12504098873,0,1,5,2747911908531,23,4,1,10003279098,0,2,21,10003279100,7,3663882544708,31,5,1,3992769719766,0,2]) ++ ([23,-19913832203340,15,4579853180885,43,4,1,2361512938176,0,1,11,15951072320864,47,5,1,920972275727,0,2,43,7202703312245,15,19938840401080,63,6,1,5001639550,0,2,47,5495823817062,31,23926608481296,75,4,1,7225554346310,0,1,11,-3505093311672,79,5,1,5785013683861,0,2,75,7202703312245] ++ ([15,-4381366639590,95,6,1,4869043047684,0,2,79,5495823817062,31,-5257639967508,107,5,1,3237786266094,0,2,75,19938840401080,43,-4381366639590,111,6,1,1797245603645,0,3,107,8643243974694,79,23926608481296,47,-5257639967508,127,7,1,881274967468,0,3,111,6411794453239,95,27914376561512,63,-6133913295426,239,7] ++ [1,915970636177,0,1,111,6168924772276,255,8,1,0,0,2,239,7327765089416,127,7050199739744])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,239,255],22,255,-19525186819274,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2371516217274,0,10570560054578,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,239,255]⟩] [⟨1,2369015397499,0,10568059234803,[(0, 2500819775)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,2369015397499,0,12919568893879,[(0, 2500819775)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,239,255]⟩] (HAppend.hAppend [⟨3,2366514577724,0,12914567254329,[(2, 5001639550),(1, 5001639550)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,928474735050,0,7686977909905,[(1, 2881081324898)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,925973915275,0,8592945266982,[(5, 7502459325),(3, 4321621987347)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6349281018392,0,29565885894489,[(3, -11948299322004)],[11,15,31,43,47,63,75,79,95,107,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4908740355943,0,26350950662460,[(11, 5762162649796),(7, -15931065762672)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,12504098873,0,4939066001374,[(5, 2747911908531)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,10003279098,0,4929062722274,[(21, 10003279100),(7, 3663882544708)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3992769719766,0,24842894925614,[(23, -19913832203340),(15, 4579853180885)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨11,2361512938176,0,13614813573625,[(11, 15951072320864)],[43,47,63,107,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,920972275727,0,6412110261380,[(43, 7202703312245),(15, 19938840401080)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,5001639550,0,916286444318,[(47, 5495823817062),(31, 23926608481296)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,7225554346310,0,42044078568757,[(11, -3505093311672)],[75,79,95,107,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,5785013683861,0,37388602674279,[(75, 7202703312245),(15, -4381366639590)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4869043047684,0,34964576301256,[(79, 5495823817062),(31, -5257639967508)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨17,3237786266094,0,22105238167677,[(75, 19938840401080),(43, -4381366639590)],[107,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,1797245603645,0,13461994192983,[(107, 8643243974694),(79, 23926608481296),(47, -5257639967508)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,881274967468,0,7050199739744,[(111, 6411794453239),(95, 27914376561512),(63, -6133913295426)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,915970636177,0,7327765089416,[(111, 6168924772276)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 7327765089416),(127, 7050199739744)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,239]⟩
def initial : Sparse.Cells := [(21, 68, 128823241687986),(20, 18, -80388555068806),(19, 50, -275197961839896),(18, 18, -191429200969774),(17, 4, -69857029186448),(16, 16, -485420037896729),(15, 7, -223670646873520),(14, 2, -69942153987250),(13, 16, -62248435389071),(12, 7, -63157280405098),(11, 2, -31029822722178),(10, 9, -252901398035071),(9, 4, -49918268813326),(8, 1, -13893692766070),(7, 5, -146227066312810),(6, 2, -62931967363906),(5, 3, -47026226960480),(4, 1, -16641604674601),(3, 2, -39035368719898),(2, 1, -19522685999499),(1, 1, -19522685999499),(0, 1, -19525186819274)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,14,[]⟩,⟨5,31,[]⟩,⟨7,10,[]⟩,⟨11,0,[]⟩,⟨15,4,[]⟩,⟨21,11,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨43,5,[]⟩]
def batchB009 : List Choice := [⟨47,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R08643

namespace NOTTKernel.R08643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08643
