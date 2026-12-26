import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003015573604,[],[[356830253630100000,0,2,3],[509199520066700000,0,3,4],[81763122163900000,0,5,6],[5225018376230000000,1,6],[4307962290000000,1,0],[4307962290000000,1,1],[4307962290000000,1,2],[4307962290000000,1,3],[4307962290000000,1,4],[4307962290000000,1,5]]⟩
def wire : List Int := (([7,2,-7543462284057,30,0,0,0,525086614997,0,0,1,1,0,524655818768,0,1,0,430796229,2,1,1,524655818768,0,1,0,430796229,3,2,1,524225022539,0,2,2,861592458,1,861592458,5,2,1,524225022539,0,1,1,861592458,7,3,1,523794226310] ++ ([0,2,5,1292388687,3,1292388687,9,2,1,524225022539,0,1,1,3569164128759,11,3,1,523794226310,0,2,9,1292388687,3,3569594924988,13,3,1,523794226310,0,2,9,1292388687,5,1292388687,15,4,1,523363430081,0,3,13,1723184916,11,1723184916,7,1723184916,19,3] ++ [1,523794226310,0,1,3,5093287589354,23,4,1,523363430081,0,2,19,1723184916,7,5093718385583,27,4,1,523363430081,0,2,19,3570025721217,11,1723184916,31,5,1,522932633852,0,3,27,2153981145,23,2153981145,15,2153981145,35,3,1,523794226310,0,1,3,1292388687,39,4])) ++ (([1,523363430081,0,2,35,1723184916,7,1723184916,43,4,1,523363430081,0,2,35,3570025721217,11,1723184916,47,5,1,522932633852,0,3,43,2153981145,39,2153981145,15,2153981145,51,4,1,523363430081,0,2,35,5093718385583,19,1723184916,55,5,1,522932633852,0,3,51,2153981145] ++ [39,5094149181812,23,2153981145,59,5,1,522932633852,0,3,51,3570456517446,43,2153981145,27,2153981145,63,6,1,522501837623,0,4,59,2584777374,55,2584777374,47,2584777374,31,2584777374,83,4,1,1292388687,0,1,19,2907638572131,87,5,1,861592458,0,2,83,2153981145,23,3430140409754]) ++ ([91,5,1,861592458,0,2,83,3570456517446,27,3430140409754,95,6,1,430796229,0,3,91,2584777374,87,2584777374,31,3952642247377,115,5,1,861592458,0,2,83,2153981145,51,2612509188115,119,6,1,430796229,0,3,115,2584777374,87,2584777374,55,3135011025738,123,6,1,430796229] ++ [0,3,115,3570887313675,91,2584777374,59,3135011025738,127,7,1,0,0,4,123,3015573603,119,3015573603,95,3015573603,63,3657512863361])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127],30,127,-7543462284057,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,525086614997,0,3666559584170,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (HAppend.hAppend [⟨1,524655818768,0,3666128787941,[(0, 430796229)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] [⟨2,524655818768,0,3666128787941,[(0, 430796229)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,524225022539,0,3665267195483,[(2, 861592458),(1, 861592458)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,524225022539,0,3665267195483,[(1, 861592458)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,523794226310,0,3663974806796,[(5, 1292388687),(3, 1292388687)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,524225022539,0,3143196154089,[(1, 3569164128759)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,523794226310,0,3141903765402,[(9, 1292388687),(3, 3569594924988)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,523794226310,0,3663974806796,[(9, 1292388687),(5, 1292388687)],[13,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,523363430081,0,3662251621880,[(13, 1723184916),(11, 1723184916),(7, 1723184916)],[15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,523794226310,0,2619832724008,[(3, 5093287589354)],[19,23,27,31,51,55,59,63,83,87,91,95,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,523363430081,0,3140180580486,[(19, 1723184916),(7, 5093718385583)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,523363430081,0,3140180580486,[(19, 3570025721217),(11, 1723184916)],[27,31,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,522932633852,0,3660097640735,[(27, 2153981145),(23, 2153981145),(15, 2153981145)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,523794226310,0,3663974806796,[(3, 1292388687)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,523363430081,0,3662251621880,[(35, 1723184916),(7, 1723184916)],[39,47,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,523363430081,0,3140180580486,[(35, 3570025721217),(11, 1723184916)],[43,47,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,522932633852,0,3660097640735,[(43, 2153981145),(39, 2153981145),(15, 2153981145)],[47,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,523363430081,0,2618109539092,[(35, 5093718385583),(19, 1723184916)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,522932633852,0,3138026599341,[(51, 2153981145),(39, 5094149181812),(23, 2153981145)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,522932633852,0,3138026599341,[(51, 3570456517446),(43, 2153981145),(27, 2153981145)],[59,63,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,522501837623,0,3657512863361,[(59, 2584777374),(55, 2584777374),(47, 2584777374),(31, 2584777374)],[63,127]⟩]) (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨22,1292388687,0,7754332122,[(19, 2907638572131)],[83,87,91,95,115,119,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,861592458,0,5600350977,[(83, 2153981145),(23, 3430140409754)],[87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,861592458,0,5600350977,[(83, 3570456517446),(27, 3430140409754)],[91,95,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,430796229,0,3015573603,[(91, 2584777374),(87, 2584777374),(31, 3952642247377)],[95,127]⟩] (List.replicate 19 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,861592458,0,5600350977,[(83, 2153981145),(51, 2612509188115)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,430796229,0,3015573603,[(115, 2584777374),(87, 2584777374),(55, 3135011025738)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,430796229,0,3015573603,[(115, 3570887313675),(91, 2584777374),(59, 3135011025738)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,0,0,0,[(123, 3015573603),(119, 3015573603),(95, 3015573603),(63, 3657512863361)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,83,87,91,95,115,119,123]⟩
def initial : Sparse.Cells := [(29, 150, 103018620267799),(28, 27, 57445853479984),(27, 27, 17113632207194),(26, 6, 1583220762580),(25, 32, 24652016463890),(24, 7, 15538859089896),(23, 7, 5836726937790),(22, 2, 917512532230),(21, 64, -230533044468231),(20, 14, -25009798056492),(19, 14, -34230071959370),(18, 4, -9788636484400),(17, 18, -103551283304487),(16, 5, -19854258927330),(15, 5, -37695771608835),(14, 2, -15081755013366),(13, 18, -67907316899818),(12, 5, -9670268525996),(11, 5, -12235795605500),(10, 2, -4897764612032),(9, 8, -46040024428932),(8, 2, -11513452477065),(7, 3, -11917724911146),(6, 1, -3973867359069),(5, 3, -22622632520049),(4, 1, -7542169895370),(3, 2, -15084339790740),(2, 1, -7543031487828),(1, 1, -7543031487828),(0, 1, -7543462284057)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,45,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,12,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩]
def batchB019 : List Choice := [⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB019))⟩
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB019))
end NOTTKernel.R02216

namespace NOTTKernel.R02216
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02216
