import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,77],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061094670960,[],[[6901898657600000,4,5,6],[388371579413000000000,5,3,6],[771670263313000000000,5,6,7],[4545145881768000,12,4,6],[211289664446500000000,25,7,20,173],[76368338700000000,1,0],[76368338700000000,1,1],[76368338700000000,1,2],[76368338700000000,1,3],[76368338700000000,1,4],[76368338700000000,1,5],[76368338700000000,1,6],[76368338700000000,1,7]]⟩
def wire : List Int := (([8,4,-30681979176992,28,0,0,0,4286887959888,0,0,1,1,1,4667622705431,0,1,0,-380734745543,2,1,1,4279251126018,0,1,0,7636833870,3,2,1,4659985871561,0,2,2,-761469491086,1,15273667740,5,2,1,4659985871561,0,1,1,15273667740,7,3,1,4657373619914] ++ ([0,2,5,7836754941,3,7836754941,9,2,1,4659937558271,0,1,1,15370294320,11,3,1,4652300724401,0,2,9,22910501610,3,23055441480,13,3,1,4652300724401,0,2,9,22910501610,5,23055441480,15,4,1,4649688472754,0,3,13,10449006588,11,10449006588,7,30740588640,23,4] ++ [1,104590904276,0,1,7,18211130862552,31,5,1,96905757116,0,2,23,38425735800,15,22763913578190,39,4,1,4575693217246,0,1,7,326721610672,47,5,1,4568008070086,0,2,39,38425735800,15,408402013340,55,5,1,22910501608,0,2,39,22763913578190,23,408402013340,63,6,1,15225354448])) ++ ([0,3,55,46110882960,47,27316696293828,31,490082416008,73,3,1,8106472063310,0,1,9,-10339603515117,75,4,1,8098835229440,0,2,73,30547335480,11,-13786138020156,77,4,1,8098835229440,0,2,73,30547335480,13,-13786138020156,79,5,1,8096222977793,0,3,77,13061258235,75,13061258235,15,-17232672525195] ++ ([95,6,1,3543440262155,0,2,79,27316696293828,31,-20679207030234,111,6,1,8014542575125,0,2,79,490082416008,47,-20679207030234,127,7,1,3461759859487,0,3,111,31869479009466,95,571762818676,63,-24125741535273,205,5,1,4637075369953,0,1,77,17308799297435,207,6,1,4634463118306,0,2,205,15673509882] ++ [79,20770559156922,223,7,1,81680402668,0,2,207,31869479009466,95,24232319016409,239,7,1,4552782715638,0,2,207,571762818676,111,24232319016409,255,8,1,0,0,3,239,36422261725104,223,653443221344,127,27694078875896])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255],28,255,-30681979176992,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4286887959888,0,21487985197200,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4667622705431,0,22257091522156,[(0, -380734745543)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] [⟨2,4279251126018,0,21480348363330,[(0, 7636833870)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4659985871561,0,22241817854416,[(2, -761469491086),(1, 15273667740)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4659985871561,0,22241817854416,[(1, 15273667740)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4657373619914,0,22233981099475,[(5, 7836754941),(3, 7836754941)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4659937558271,0,26855692843019,[(1, 15370294320)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4652300724401,0,26832782341409,[(9, 22910501610),(3, 23055441480)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4652300724401,0,26832782341409,[(9, 22910501610),(5, 23055441480)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4649688472754,0,26822333334821,[(13, 10449006588),(11, 10449006588),(7, 30740588640)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,104590904276,0,4022850236923,[(7, 18211130862552)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,96905757116,0,4058419756631,[(23, 38425735800),(15, 22763913578190)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4575693217246,0,26378361801773,[(7, 326721610672)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4568008070086,0,30885033634451,[(39, 38425735800),(15, 408402013340)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,22910501608,0,3614448223583,[(39, 22763913578190),(23, 408402013340)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,15225354448,0,3568337340623,[(55, 46110882960),(47, 27316696293828),(31, 490082416008)],[63,127,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨16,8106472063310,0,49877942373607,[(9, -10339603515117)],[73,75,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,8098835229440,0,52215519789816,[(73, 30547335480),(11, -13786138020156)],[75,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,8098835229440,0,49847395038127,[(73, 30547335480),(13, -13786138020156)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,8096222977793,0,52202458531581,[(77, 13061258235),(75, 13061258235),(15, -17232672525195)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3543440262155,0,24885762237753,[(79, 27316696293828),(31, -20679207030234)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,8014542575125,0,59563557885362,[(79, 490082416008),(47, -20679207030234)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3461759859487,0,27694078875896,[(111, 31869479009466),(95, 571762818676),(63, -24125741535273)],[127,255]⟩])) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨23,4637075369953,0,32538595740692,[(77, 17308799297435)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4634463118306,0,32522922230810,[(205, 15673509882),(79, 20770559156922)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,81680402668,0,653443221344,[(207, 31869479009466),(95, 24232319016409)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,4552782715638,0,36422261725104,[(207, 571762818676),(111, 24232319016409)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 36422261725104),(223, 653443221344),(127, 27694078875896)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(27, 168, 999130567397998),(26, 44, -1072845217298777),(25, 44, 125410202577183),(24, 18, -461242628947953),(23, 3, -79051095895779),(22, 80, -1900291745595800),(21, 26, -1251934613513626),(20, 26, -617038085071886),(19, 15, -693796940935650),(18, 3, -130977493788084),(17, 4, -176176388200968),(16, 1, -41386947143332),(15, 28, -199270571554336),(14, 6, -61883859963688),(13, 11, -338017631485522),(12, 3, -92527017246959),(11, 11, -105520311211082),(10, 3, -38873789491319),(9, 8, -248873107552683),(8, 2, -62048817939920),(7, 3, -93461574332648),(6, 1, -31047343628215),(5, 3, -93507182078975),(4, 1, -31047440254795),(3, 2, -62483252089003),(2, 1, -30674342343122),(1, 1, -31062713922535),(0, 1, -30681979176992)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,27,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,24,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R01034

namespace NOTTKernel.R01034
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,77],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01034
