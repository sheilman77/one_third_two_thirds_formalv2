import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,119],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001067767592,[],[[734471175473900000,0,1,2],[225084785940800000,0,3,4],[404440385853000000,27,8688],[1334709490000000,1,0],[1334709490000000,1,1],[1334709490000000,1,2],[1334709490000000,1,3],[1334709490000000,1,4],[1334709490000000,1,5],[1334709490000000,1,6],[1334709490000000,1,7]]⟩
def wire : List Int := (([8,6,-6722073443622,22,0,0,0,405508153445,-2426642315118,0,1,1,0,405374682496,-2426642315118,1,0,133470949,2,1,1,405374682496,0,1,0,133470949,3,2,1,405241211547,0,2,2,266941898,1,266941898,5,2,1,405241211547,-2426642315118,1,1,7344978696637,7,3,1,405107740598] ++ [0,2,5,400412847,3,400412847,9,2,1,405241211547,-2426642315118,1,1,266941898,11,3,1,405107740598,0,2,9,400412847,3,400412847,13,3,1,405107740598,-2426642315118,2,9,7345112167586,5,400412847,15,4,1,404974269649,0,3,13,533883796,11,533883796,7,533883796,23,4]) ++ ([1,404974269649,0,1,7,2251381743204,31,5,1,404840798700,0,2,23,667354745,15,667354745,39,4,1,404974269649,0,1,7,533883796,47,5,1,404840798700,0,2,39,667354745,15,667354745,55,5,1,404840798700,0,2,39,2251515214153,23,667354745,63,6,1,404707327751] ++ ([0,3,55,800825694,47,800825694,31,800825694,87,5,1,404840798700,0,1,23,667354745,95,6,1,404707327751,0,2,87,800825694,31,800825694,119,6,1,404707327751,0,2,87,800825694,55,800825694,127,7,1,404573856802,0,3,119,934296643,95,934296643,63,934296643] ++ [247,7,1,133470949,0,1,119,2832016997614,255,8,1,0,0,2,247,1067767592,127,3236590854416])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255],22,255,-6722073443622,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,405508153445,-2426642315118,3240328040988,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] [⟨1,405374682496,-2426642315118,3240194570039,[(0, 133470949)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,405374682496,0,3240194570039,[(0, 133470949)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,405241211547,0,3239927628141,[(2, 266941898),(1, 266941898)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,405241211547,-2426642315118,3239927628141,[(1, 7344978696637)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,405107740598,0,3239527215294,[(5, 400412847),(3, 400412847)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,405241211547,-2426642315118,3239927628141,[(1, 266941898)],[9,11,13,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,405107740598,0,3239527215294,[(9, 400412847),(3, 400412847)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,405107740598,-2426642315118,3239527215294,[(9, 7345112167586),(5, 400412847)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,404974269649,0,3238993331498,[(13, 533883796),(11, 533883796),(7, 533883796)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,404974269649,0,2834552945645,[(7, 2251381743204)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,404840798700,0,3238325976753,[(23, 667354745),(15, 667354745)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,404974269649,0,3238993331498,[(7, 533883796)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,404840798700,0,3238325976753,[(39, 667354745),(15, 667354745)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,404840798700,0,2833885590900,[(39, 2251515214153),(23, 667354745)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,404707327751,0,3237525151059,[(55, 800825694),(47, 800825694),(31, 800825694)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,404840798700,0,2833885590900,[(23, 667354745)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,404707327751,0,3237525151059,[(87, 800825694),(31, 800825694)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,404707327751,0,2833084765206,[(87, 800825694),(55, 800825694)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,404573856802,0,3236590854416,[(119, 934296643),(95, 934296643),(63, 934296643)],[127,255]⟩] (List.replicate 119 (default : Site))) (HAppend.hAppend [⟨20,133470949,0,1067767592,[(119, 2832016997614)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(247, 1067767592),(127, 3236590854416)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(21, 60, 15972238579266),(20, 9, 7306483994178),(19, 51, -156409988898456),(18, 9, -18181668984348),(17, 14, -43841141821559),(16, 3, -6062958805198),(15, 28, -94434827221342),(14, 6, -12125917610396),(13, 11, -44541938154301),(12, 3, -12817504447657),(11, 11, -37789394576077),(10, 3, -6064960869433),(9, 8, -31731774608839),(8, 2, -3606406356614),(7, 3, -20163817853784),(6, 1, -9148315345893),(5, 3, -12819106099045),(4, 1, -1803603591154),(3, 2, -13443346061550),(2, 1, -6721939972673),(1, 1, -9148582287791),(0, 1, -9148715758740)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,103,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,21,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,3,[]⟩,⟨15,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1065621260951285393998770062507332980178545605052365909080341078762554820287971226466888159500963387775482582899881963913634873325059422894837183689856330978149760654785847258818061194442902770646549079624481363853232838299984882324657555328571045561052878089382844674265784538677335131632689768480321576106230224621125075920435286152692146389684681244507951448882525950228744720732357988056334829440739224177972467159634960038508281979557901375457516852685282368487369324430036144164987757113438621510091851055329925269910238953282843466062220167020188705079364534392101371925)] 13 517460565204643504947289322652249006020610)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1065621260951285393998770062507332980178545605052365909080341078762554820287971226466888159500963387775482582899881963913634873325059422894837183689856330978149760654785847258818061194442902770646549079624481363853232838299984882324657555328571045561052878089382844674265784538677335131632689768480321576106230224621125075920435286152692146389684681244507951448882525950228744720732357988056334829440739224177972467159634960038508281979557901375457516852685282368487369324430036144164987757113438621510091851055329925269910238953282843466062220167020188705079364534392101371925)] 7 7012898362130643892255)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 103 :=
  Sparse.segment view sB000P00000_1 96 [] [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R06027

namespace NOTTKernel.R06027
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,119],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06027
