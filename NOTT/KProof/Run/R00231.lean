import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017598131697,[],[[55634109229200000,4,3,4],[32357945527410000,7,4,5],[30589022126670000,7,5,6],[314896214229900000,6,6],[25140188140000000,1,0],[25140188140000000,1,1],[25140188140000000,1,2],[25140188140000000,1,3],[25140188140000000,1,4],[25140188140000000,1,5],[25140188140000000,1,6]]⟩
def wire : List Int := (([7,3,-23953082694915,32,0,0,0,4219703898186,0,0,1,1,1,4257691510891,0,1,0,-37987612705,2,1,1,4217189879372,0,1,0,2514018814,3,2,1,4255177492077,0,2,2,-75975225410,1,5028037628,5,2,1,4255177492077,0,1,1,5028037628,7,3,1,5097421840866] ++ ([0,2,5,-2526733046367,3,-2526733046367,9,2,1,3658334768267,0,1,1,1198713485248,11,3,1,3655820749453,0,2,9,7542056442,3,1798070227872,13,3,1,3655820749453,0,2,9,7542056442,5,1798070227872,15,4,1,4498065098242,0,3,13,-3368977395156,11,-3368977395156,7,2397426970496,23,4] ++ [1,1570695994001,0,1,7,14106903387460,31,5,1,971339251377,0,2,23,2996783713120,15,17633629234325,39,4,1,4511510017168,0,1,7,2343647294792,47,5,1,3912153274544,0,2,39,2996783713120,15,2929559118490,55,5,1,984784170303,0,2,39,17633629234325,23,2929559118490,63,6,1,385427427679])) ++ (([0,3,55,3596140455744,47,21160355081190,31,3515470942188,64,1,1,3834276470507,0,1,0,385427427679,65,2,1,3872264083212,0,2,64,-75975225410,1,770854855358,66,2,1,3831762451693,0,2,64,5028037628,2,770854855358,67,3,1,3869750064398,0,3,66,-113962838115,65,7542056442,3,1156282283037] ++ [69,3,1,3869750064398,0,2,65,7542056442,5,1156282283037,71,4,1,4711994413187,0,3,69,-3368977395156,67,-3368977395156,7,1541709710716,73,3,1,3272907340588,0,2,65,1798070227872,9,1156282283037,75,4,1,3270393321774,0,3,73,10056075256,67,2397426970496,11,1541709710716,77,4,1,3270393321774]) ++ ([0,3,73,10056075256,69,2397426970496,13,1541709710716,79,5,1,4112637670563,0,4,77,-4211221743945,75,-4211221743945,71,2996783713120,15,1927137138395,87,5,1,1185268566322,0,2,71,17633629234325,23,1927137138395,95,6,1,585911823698,0,3,87,3596140455744,79,21160355081190,31,2312564566074,103,5,1,4126082589489] ++ [0,2,71,2929559118490,39,1927137138395,111,6,1,3526725846865,0,3,103,3596140455744,79,3515470942188,47,2312564566074,119,6,1,599356742624,0,3,103,21160355081190,87,3515470942188,55,2312564566074,127,7,1,0,0,4,119,4195497198368,111,24687080928055,95,4101382765886,63,2697991993753])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127],32,127,-23953082694915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4219703898186,0,20716955783558,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,4257691510891,0,20795445027782,[(0, -37987612705)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] [⟨2,4217189879372,0,20714441764744,[(0, 2514018814)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4255177492077,0,20790416990154,[(2, -75975225410),(1, 5028037628)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4255177492077,0,20790416990154,[(1, 5028037628)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5097421840866,0,23317150036521,[(5, -2526733046367),(3, -2526733046367)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3658334768267,0,20485656831552,[(1, 1198713485248)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3655820749453,0,20478114775110,[(9, 7542056442),(3, 1798070227872)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3655820749453,0,20478114775110,[(9, 7542056442),(5, 1798070227872)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4498065098242,0,23847092170266,[(13, -3368977395156),(11, -3368977395156),(7, 2397426970496)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1570695994001,0,9210246649061,[(7, 14106903387460)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,971339251377,0,6213462935941,[(23, 2996783713120),(15, 17633629234325)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4511510017168,0,23927761683822,[(7, 2343647294792)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3912153274544,0,23858347074943,[(39, 2996783713120),(15, 2929559118490)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,984784170303,0,6294132449497,[(39, 17633629234325),(23, 2929559118490)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,385427427679,0,2697991993753,[(55, 3596140455744),(47, 21160355081190),(31, 3515470942188)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3834276470507,0,21853240260312,[(0, 385427427679)],[64,65,66,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨17,3872264083212,0,21969717117241,[(64, -75975225410),(1, 770854855358)],[65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] [⟨18,3831762451693,0,21848212222684,[(64, 5028037628),(2, 770854855358)],[66,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨19,3869750064398,0,21962175060799,[(66, -113962838115),(65, 7542056442),(3, 1156282283037)],[67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,3869750064398,0,21962175060799,[(65, 7542056442),(5, 1156282283037)],[69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,4711994413187,0,25331152455955,[(69, -3368977395156),(67, -3368977395156),(7, 1541709710716)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3272907340588,0,21060572178387,[(65, 1798070227872),(9, 1156282283037)],[73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,3270393321774,0,21050516103131,[(73, 10056075256),(67, 2397426970496),(11, 1541709710716)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,3270393321774,0,21050516103131,[(73, 10056075256),(69, 2397426970496),(13, 1541709710716)],[77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,4112637670563,0,25261737847076,[(77, -4211221743945),(75, -4211221743945),(71, 2996783713120),(15, 1927137138395)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,1185268566322,0,7697523221630,[(71, 17633629234325),(23, 1927137138395)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,585911823698,0,4101382765886,[(87, 3596140455744),(79, 21160355081190),(31, 2312564566074)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,4126082589489,0,25355852279558,[(71, 2929559118490),(39, 1927137138395)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3526725846865,0,24687080928055,[(103, 3596140455744),(79, 3515470942188),(47, 2312564566074)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,599356742624,0,4195497198368,[(103, 21160355081190),(87, 3515470942188),(55, 2312564566074)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(119, 4195497198368),(111, 24687080928055),(95, 4101382765886),(63, 2697991993753)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,64,65,66,67,69,71,73,75,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(31, 196, 290971299183404),(30, 36, -144532714334893),(29, 66, -1338168152367055),(28, 15, -346083831847020),(27, 66, -267711847934267),(26, 15, -134345222178996),(25, 40, -970556932726962),(24, 8, -169249220096840),(23, 12, -252584231493330),(22, 3, -64903780028499),(21, 12, -314472066987865),(20, 3, -69678521818979),(19, 6, -139519050164034),(18, 2, -46742341050351),(17, 2, -46863845944908),(16, 1, -23567655267236),(15, 28, -85236264946819),(14, 6, -48116438055991),(13, 11, -241526542543567),(12, 3, -72547885696220),(11, 11, -88604213338883),(10, 3, -37258117418216),(9, 8, -201405480934627),(8, 2, -44972786808050),(7, 3, -67201260481689),(6, 1, -22792356822372),(5, 3, -79578827580596),(4, 1, -23986042269992),(3, 2, -48012586171503),(2, 1, -23950568676101),(1, 1, -23991070307620),(0, 1, -23953082694915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[4]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨64,0,[]⟩,⟨65,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00231

namespace NOTTKernel.R00231
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00231
