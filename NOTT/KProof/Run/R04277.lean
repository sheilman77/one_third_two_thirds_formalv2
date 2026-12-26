import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,9,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032624364272,[],[[29072870645320000,7,4,5],[280949771486200000,4,5,6],[840107793893000000000,5,3,6],[19734679665040000000,1,7],[1473717505743000000000,5,6,7],[40780455340000000,1,0],[40780455340000000,1,1],[40780455340000000,1,2],[40780455340000000,1,3],[40780455340000000,1,4],[40780455340000000,1,5],[40780455340000000,1,6]]⟩
def wire : List Int := (([8,2,-16563492098088,28,0,0,0,2002014285239,0,0,1,1,0,2838044033598,0,1,0,-836029748359,2,1,1,1997936239705,0,1,0,4078045534,3,2,1,3761103621596,0,2,2,-3526334763782,1,-1846119175996,5,2,1,2833965988064,0,1,1,8156091068,7,3,1,3757025576062] ++ ([0,2,5,-2769178763994,3,12234136602,9,2,1,2831999339663,0,1,1,12089387870,11,3,1,3755058927661,0,2,9,-2769178763994,3,18134081805,13,3,1,2827921294129,0,2,9,12234136602,5,18134081805,15,4,1,3750980882127,0,3,13,-3692238351992,11,16312182136,7,24178775740,23,4] ++ [1,123054266107,0,1,7,14535885239820,31,5,1,117009572172,0,2,23,30223469675,15,18169856549775,35,3,1,3650283492091,0,1,3,332460388515,39,4,1,3646205446557,0,2,35,16312182136,7,443280518020,43,4,1,3644238798156,0,2,35,24178775740,11,443280518020,47,5,1,3640160752622])) ++ ([0,3,43,20390227670,39,30223469675,15,554100647525,55,5,1,12234136602,0,2,39,18169856549775,23,554100647525,63,6,1,6189442667,0,3,55,36268163610,47,21803827859730,31,664920777030,73,3,1,3325560357757,0,1,9,-1480683054282,75,4,1,4248619945755,0,2,73,-3692238351992,11,-1974244072376] ++ ([77,4,1,3321482312223,0,2,73,16312182136,13,-1974244072376,79,5,1,4244541900221,0,3,77,-4615297939990,75,20390227670,15,-2467805090470,95,6,1,610570590266,0,2,79,21803827859730,31,-2961366108564,107,5,1,4137799816250,0,2,75,554100647525,43,-2467805090470,111,6,1,4133721770716,0,3] ++ [107,24468273204,79,664920777030,47,-2961366108564,127,7,1,499750460761,0,3,111,25437799169685,95,775740906535,63,-3454927126658,223,7,1,110820129505,0,1,95,3498253225327,255,8,1,0,0,2,223,886561036040,127,3998003686088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,223,255],28,255,-16563492098088,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2002014285239,0,12072278189100,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2838044033598,0,12908307937459,[(0, -836029748359)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,223,255]⟩] [⟨2,1997936239705,0,12155229983205,[(0, 4078045534)],[2,3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩])) (HAppend.hAppend [⟨3,3761103621596,0,15681564746987,[(2, -3526334763782),(1, -1846119175996)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2833965988064,0,12900151846391,[(1, 8156091068)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3757025576062,0,15669330610385,[(5, -2769178763994),(3, 12234136602)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2831999339663,0,15697849670845,[(1, 12089387870)],[9,11,13,15,31,43,47,63,73,75,77,79,95,107,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3755058927661,0,19394166068371,[(9, -2769178763994),(3, 18134081805)],[11,15,31,43,47,63,75,79,95,107,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2827921294129,0,15685615534243,[(9, 12234136602),(5, 18134081805)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3750980882127,0,19377853886235,[(13, -3692238351992),(11, 16312182136),(7, 24178775740)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,123054266107,0,1133445370565,[(7, 14535885239820)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,117009572172,0,1207997336460,[(23, 30223469675),(15, 18169856549775)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3650283492091,0,18765513454951,[(3, 332460388515)],[35,39,43,47,55,63,107,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3646205446557,0,18749201272815,[(35, 16312182136),(7, 443280518020)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3644238798156,0,22367294646830,[(35, 24178775740),(11, 443280518020)],[43,47,63,107,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,3640160752622,0,22346904419160,[(43, 20390227670),(39, 30223469675),(15, 554100647525)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,12234136602,0,579344723040,[(39, 18169856549775),(23, 554100647525)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,6189442667,0,543076559430,[(55, 36268163610),(47, 21803827859730),(31, 664920777030)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨18,3325560357757,0,21589656363243,[(9, -1480683054282)],[73,75,77,79,95,107,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4248619945755,0,26209032348767,[(73, -3692238351992),(11, -1974244072376)],[75,79,95,107,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,3321482312223,0,21573344181107,[(73, 16312182136),(13, -1974244072376)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4244541900221,0,26188642121097,[(77, -4615297939990),(75, 20390227670),(15, -2467805090470)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,610570590266,0,4384814261367,[(79, 21803827859730),(31, -2961366108564)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,4137799816250,0,29460271128977,[(75, 554100647525),(43, -2467805090470)],[107,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4133721770716,0,29435802855773,[(107, 24468273204),(79, 664920777030),(47, -2961366108564)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,499750460761,0,3998003686088,[(111, 25437799169685),(95, 775740906535),(63, -3454927126658)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨26,110820129505,0,886561036040,[(95, 3498253225327)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 886561036040),(127, 3998003686088)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,73,75,77,79,95,107,111,127,223]⟩
def initial : Sparse.Cells := [(27, 131, 412232271916081),(26, 26, 14175107301006),(25, 105, -44783809361205),(24, 42, -927585186652152),(23, 9, -194797444695918),(22, 26, -76779476557496),(21, 15, -339920946892386),(20, 3, -57548721471024),(19, 4, -87934818979719),(18, 1, -18868115512859),(17, 37, -1143671161891),(16, 8, -20119694902403),(15, 18, -349756231223982),(14, 5, -96740002853949),(13, 5, -96771469228365),(12, 2, -38666469061749),(11, 11, -31340920366856),(10, 3, -15859810365488),(9, 8, -160930632808593),(8, 2, -34748429995549),(7, 3, -59451732897740),(6, 1, -17387432458577),(5, 3, -59467466084948),(4, 1, -17391365755379),(3, 2, -39331389838779),(2, 1, -16559414052554),(1, 1, -17399521846447),(0, 1, -16563492098088)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,19,[]⟩,⟨7,18,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,32,[1]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04277

namespace NOTTKernel.R04277
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,9,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04277
