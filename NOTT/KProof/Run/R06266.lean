import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,5],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043250528034,[],[[51252318803170000,7,7,8],[487476811968300000,6,8],[48056142260000000,1,0],[48056142260000000,1,1],[48056142260000000,1,2],[48056142260000000,1,3],[48056142260000000,1,4],[48056142260000000,1,5],[48056142260000000,1,6],[48056142260000000,1,7],[48056142260000000,1,8]]⟩
def wire : List Int := (([9,6,-48589513203349,32,0,0,0,4918018647715,0,0,1,1,0,4913213033489,0,1,0,4805614226,2,1,1,4913213033489,0,1,0,4805614226,3,2,1,4908407419263,0,2,2,9611228452,1,9611228452,5,2,1,6635637238247,0,1,1,-3444848409516,7,3,1,6630831624021] ++ ([0,2,5,14416842678,3,-5167272614274,9,2,1,4908407419263,0,1,1,9611228452,11,3,1,4903601805037,0,2,9,14416842678,3,14416842678,13,3,1,6630831624021,0,2,9,-5167272614274,5,14416842678,15,4,1,6626026009795,0,3,13,19222456904,11,-6889696819032,7,19222456904,23,4] ++ [1,6626026009795,0,1,7,19222456904,31,5,1,6621220395569,0,2,23,24028071130,15,24028071130,39,4,1,6626026009795,0,1,7,19222456904,47,5,1,6621220395569,0,2,39,24028071130,15,24028071130,55,5,1,6621220395569,0,2,39,24028071130,23,24028071130,63,6,1,6616414781343])) ++ (([0,3,55,28833685356,47,28833685356,31,28833685356,95,6,1,6616414781343,0,1,31,28833685356,127,7,1,6611609167117,0,2,95,33639299582,63,33639299582,255,8,1,207695288722,0,1,127,51231311027160,261,3,1,6427941949525,0,1,5,623085866166,263,4,1,6423136335299,0,2] ++ [261,19222456904,7,830781154888,269,4,1,6423136335299,0,2,261,19222456904,13,830781154888,271,5,1,6418330721073,0,3,269,24028071130,263,24028071130,15,1038476443610,279,5,1,6418330721073,0,2,263,24028071130,23,1038476443610,287,6,1,6413525106847,0,3,279,28833685356,271,28833685356,31,1246171732332]) ++ ([295,5,1,6418330721073,0,2,263,24028071130,39,1038476443610,303,6,1,6413525106847,0,3,295,28833685356,271,28833685356,47,1246171732332,311,6,1,6413525106847,0,3,295,28833685356,279,28833685356,55,1246171732332,319,7,1,6408719492621,0,4,311,33639299582,303,33639299582,287,33639299582,63,1453867021054] ++ [351,7,1,6408719492621,0,2,287,33639299582,95,1453867021054,383,8,1,6403913878395,0,3,351,38444913808,319,38444913808,127,1661562309776,511,9,1,0,0,2,383,57635224905555,255,1869257598498])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,261,263,269,271,279,287,295,303,311,319,351,383,511],32,511,-48589513203349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4918018647715,0,46326206548050,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,261,263,269,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4913213033489,0,46321400933824,[(0, 4805614226)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,261,263,269,271,279,287,295,303,311,319,351,383,511]⟩] [⟨2,4913213033489,0,46321400933824,[(0, 4805614226)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4908407419263,0,46311789705372,[(2, 9611228452),(1, 9611228452)],[3,7,11,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6635637238247,0,53220708981308,[(1, -3444848409516)],[5,7,13,15,23,31,39,47,55,63,95,127,255,261,263,269,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6630831624021,0,53206292138630,[(5, 14416842678),(3, -5167272614274)],[7,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4908407419263,0,46311789705372,[(1, 9611228452)],[9,11,13,15,31,47,63,95,127,255,269,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4903601805037,0,46297372862694,[(9, 14416842678),(3, 14416842678)],[11,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,6630831624021,0,53206292138630,[(9, -5167272614274),(5, 14416842678)],[13,15,31,47,63,95,127,255,269,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6626026009795,0,53187069681726,[(13, 19222456904),(11, -6889696819032),(7, 19222456904)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6626026009795,0,53187069681726,[(7, 19222456904)],[23,31,55,63,95,127,255,279,287,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6621220395569,0,53163041610596,[(23, 24028071130),(15, 24028071130)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6626026009795,0,53187069681726,[(7, 19222456904)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6621220395569,0,53163041610596,[(39, 24028071130),(15, 24028071130)],[47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6621220395569,0,53163041610596,[(39, 24028071130),(23, 24028071130)],[55,63,127,255,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6616414781343,0,53134207925240,[(55, 28833685356),(47, 28833685356),(31, 28833685356)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6616414781343,0,53134207925240,[(31, 28833685356)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6611609167117,0,53100568625658,[(95, 33639299582),(63, 33639299582)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,207695288722,0,1869257598498,[(127, 51231311027160)],[255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨19,6427941949525,0,57779393332335,[(5, 623085866166)],[261,263,269,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6423136335299,0,57760170875431,[(261, 19222456904),(7, 830781154888)],[263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨21,6423136335299,0,57760170875431,[(261, 19222456904),(13, 830781154888)],[269,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6418330721073,0,57736142804301,[(269, 24028071130),(263, 24028071130),(15, 1038476443610)],[271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6418330721073,0,57736142804301,[(263, 24028071130),(23, 1038476443610)],[279,287,311,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6413525106847,0,57707309118945,[(279, 28833685356),(271, 28833685356),(31, 1246171732332)],[287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6418330721073,0,57736142804301,[(263, 24028071130),(39, 1038476443610)],[295,303,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6413525106847,0,57707309118945,[(295, 28833685356),(271, 28833685356),(47, 1246171732332)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6413525106847,0,57707309118945,[(295, 28833685356),(279, 28833685356),(55, 1246171732332)],[311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6408719492621,0,57673669819363,[(311, 33639299582),(303, 33639299582),(287, 33639299582),(63, 1453867021054)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,6408719492621,0,57673669819363,[(287, 33639299582),(95, 1453867021054)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,6403913878395,0,57635224905555,[(351, 38444913808),(319, 38444913808),(127, 1661562309776)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,0,0,0,[(383, 57635224905555),(255, 1869257598498)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,261,263,269,271,279,287,295,303,311,319,351,383]⟩
def initial : Sparse.Cells := [(31, 236, 1066430406133865),(30, 197, -10270256363282153),(29, 44, -2301158389208364),(28, 114, -5951598487157738),(27, 20, -1040110447927612),(26, 33, -1727887890949059),(25, 7, -364625449436545),(24, 33, -1727887890949059),(23, 7, -364625449436545),(22, 15, -786914368729977),(21, 3, -155483193496699),(20, 4, -208394781316756),(19, 1, -51406470132473),(18, 39, -90353583319739),(17, 39, -2088374713378979),(16, 11, -590373132377105),(15, 28, -1499313513685572),(14, 6, -318740251043498),(13, 11, -590690302916021),(12, 3, -159442209735139),(11, 11, -590690302916021),(10, 3, -159442209735139),(9, 8, -431512401963312),(8, 2, -105757508130906),(7, 3, -145682038553979),(6, 1, -48575096360671),(5, 3, -159499877105851),(4, 1, -52029555998639),(3, 2, -97150192721342),(2, 1, -48584707589123),(1, 1, -48584707589123),(0, 1, -48589513203349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,2,[1]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06266

namespace NOTTKernel.R06266
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,5],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06266
