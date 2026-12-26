import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,11,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048894476960,[],[[399785615452300000,4,5,6],[1149065059156000000000,5,3,6],[2004287690954000000000,5,6,7],[2848791095367000000,27,8688],[61118096200000000,1,0],[61118096200000000,1,1],[61118096200000000,1,2],[61118096200000000,1,3],[61118096200000000,1,4],[61118096200000000,1,5],[61118096200000000,1,6],[61118096200000000,1,7]]⟩
def wire : List Int := (([8,6,-23482052423089,20,0,0,0,2897685572325,-17092746572202,0,1,1,0,4040638821861,-17092746572202,1,0,-1142953249536,2,1,1,2891573762705,0,1,0,6111809620,3,2,1,4034527012241,0,2,2,-2285906499072,1,12223619240,5,2,1,4034527012241,-17092746572202,1,1,12223619240,7,3,1,4028415202621] ++ [0,2,5,18335428860,3,18335428860,9,2,1,1736396893929,-17092746572202,1,1,4608483855864,11,3,1,4025616703313,0,2,9,-6867659428152,3,26730926784,13,3,1,1730285084309,-17092746572202,2,9,18335428860,5,6912725783796,15,4,1,4019504893693,0,3,13,-9156879237536,11,24447238480,7,35641235712,23,4]) ++ ([1,4313347321051,0,1,7,-1139728473720,31,5,1,4304437012123,0,2,23,44551544640,15,-1424660592150,55,5,1,18335428859,0,1,23,21475059460960,63,6,1,9425119931,0,2,55,53461853568,31,25770071353152,75,4,1,4866806797415,0,1,11,-3364760376408,79,5,1,4860694987795,0,2] ++ [75,30559048100,15,-4205950470510,95,6,1,5145627106225,0,2,79,-1709592710580,31,-5047140564612,127,7,1,850615214033,0,2,95,30065083245344,63,-5888330658714,223,7,1,4295011892192,0,1,95,5954306498231,255,8,1,0,0,2,223,34360095137536,127,6804921712264]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,223,255],20,255,-23482052423089,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2897685572325,-17092746572202,19043924633766,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,223,255]⟩] [⟨1,4040638821861,-17092746572202,20731941861740,[(0, -1142953249536)],[1,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,2891573762705,0,19037812824146,[(0, 6111809620)],[2,3,7,11,15,23,31,55,63,75,79,95,127,223,255]⟩] [⟨3,4034527012241,0,21323719323218,[(2, -2285906499072),(1, 12223619240)],[3,7,11,15,23,31,55,63,75,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4034527012241,-17092746572202,21323719323218,[(1, 12223619240)],[5,7,13,15,23,31,55,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4028415202621,0,21305383894358,[(5, 18335428860),(3, 18335428860)],[7,15,23,31,55,63,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1736396893929,-17092746572202,16123458005876,[(1, 4608483855864)],[9,11,13,15,31,63,75,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4025616703313,0,25286449053032,[(9, -6867659428152),(3, 26730926784)],[11,15,31,63,75,79,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1730285084309,-17092746572202,16105122577016,[(9, 18335428860),(5, 6912725783796)],[13,15,31,63,79,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4019504893693,0,25262001814552,[(13, -9156879237536),(11, 24447238480),(7, 35641235712)],[15,31,63,79,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4313347321051,0,22445112368078,[(7, -1139728473720)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4304437012123,0,26686662406702,[(23, 44551544640),(15, -1424660592150)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,18335428859,0,970052907118,[(23, 21475059460960)],[55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,9425119931,0,916591053550,[(55, 53461853568),(31, 25770071353152)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,4866806797415,0,35190971295128,[(11, -3364760376408)],[75,79,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4860694987795,0,35160412247028,[(75, 30559048100),(15, -4205950470510)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5145627106225,0,36870004957608,[(79, -1709592710580),(31, -5047140564612)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,850615214033,0,6804921712264,[(95, 30065083245344),(63, -5888330658714)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,4295011892192,0,34360095137536,[(95, 5954306498231)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 34360095137536),(127, 6804921712264)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,223]⟩
def initial : Sparse.Cells := [(19, 58, 281541626240088),(18, 22, -569739078229452),(17, 36, -149618570197756),(16, 22, -700733821190534),(15, 11, -328825045506263),(14, 3, -87299629686495),(13, 14, -27879951182794),(12, 3, -13926411971011),(11, 11, -297584709657159),(10, 3, -78351590353891),(9, 8, -207969489199988),(8, 2, -71883735801894),(7, 3, -77205348557271),(6, 1, -37109268388963),(5, 3, -74932404932731),(4, 1, -41705528625587),(3, 2, -50374629165926),(2, 1, -23475940613469),(1, 1, -41717752244827),(0, 1, -40574798995291)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,12,[]⟩,⟨7,5,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06389

namespace NOTTKernel.R06389
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,11,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06389
