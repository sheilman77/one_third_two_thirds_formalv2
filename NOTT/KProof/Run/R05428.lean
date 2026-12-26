import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,127,95,735],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018163958120,[],[[140147554646100000,4,7,8],[42992622267700000,7,8,9],[30962912817730000000,1,10],[1204622213916000000000,5,9,10],[16512689200000000,1,0],[16512689200000000,1,1],[16512689200000000,1,2],[16512689200000000,1,3],[16512689200000000,1,4],[16512689200000000,1,5],[16512689200000000,1,6],[16512689200000000,1,7],[16512689200000000,1,8],[16512689200000000,1,9]]⟩
def wire : List Int := ((([11,2,-36406104249778,35,0,0,0,3112803970971,0,0,1,1,0,3111152702051,0,1,0,1651268920,2,1,1,3111152702051,0,1,0,1651268920,3,2,1,3109501433131,0,2,2,3302537840,1,3302537840,5,2,1,3109501433131,0,1,1,3302537840,7,3,1,3107850164211] ++ [0,2,5,4953806760,3,4953806760,9,2,1,3109501433131,0,1,1,3302537840,11,3,1,3107850164211,0,2,9,4953806760,3,4953806760,13,3,1,3107850164211,0,2,9,4953806760,5,4953806760,15,4,1,3106198895291,0,3,13,6605075680,11,6605075680,7,6605075680,23,4]) ++ ([1,3106198895291,0,1,7,6605075680,31,5,1,3206575046154,0,2,23,-501880754315,15,-501880754315,35,3,1,3107850164211,0,1,3,4953806760,39,4,1,3106198895291,0,2,35,6605075680,7,6605075680,43,4,1,3106198895291,0,2,35,6605075680,11,6605075680,47,5,1,3104547626371] ++ [0,3,43,8256344600,39,8256344600,15,8256344600,55,5,1,3104547626371,0,2,39,8256344600,23,8256344600,63,6,1,3204923777234,0,3,55,-602256905178,47,-602256905178,31,9907613520,95,6,1,5478127617614,0,1,31,-13629315428760,127,7,1,5578503768477,0,2,95,-702633056041,63,-16615059938701])) ++ (([159,6,1,1701420810991,0,1,31,9030925410978,191,7,1,1699769542071,0,2,159,11558882440,63,10536079646141,223,7,1,3972973382451,0,2,159,-15900868000220,95,10536079646141,255,8,1,4073349533314,0,3,223,-803009206904,191,-18988639929944,127,12041233881304,383,8,1,1508456773002,0,1,127,32560375963800] ++ [511,9,1,3302537839,0,2,383,13546388116467,255,36630422959275,607,7,1,7366494147632,0,1,95,-13218565710126,639,8,1,7466870298495,0,2,607,-803009206904,127,-15106932240144,735,8,1,5861339912469,0,2,607,12041233881304,223,-15106932240144,767,9,1,5961716063332,0,3,735,-903385357767,639,13546388116467]) ++ ([255,-16995298770162,895,9,1,3396823303020,0,2,639,36630422959275,383,-16995298770162,1023,10,1,1891669067857,0,3,895,15051542351630,767,40700469954750,511,-18883665300180,1759,9,1,3969670844612,0,1,735,17025021610713,1791,10,1,4070046995475,0,2,1759,-1003761508630,767,18916690678570,2047,11,1,0,0,2] ++ [1791,44770516950225,1023,20808359746427])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047],35,2047,-36406104249778,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3112803970971,0,28123593703881,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] [⟨1,3111152702051,0,28121942434961,[(0, 1651268920)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend [⟨2,3111152702051,0,28121942434961,[(0, 1651268920)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] [⟨3,3109501433131,0,28118639897121,[(2, 3302537840),(1, 3302537840)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3109501433131,0,28118639897121,[(1, 3302537840)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3107850164211,0,28113686090361,[(5, 4953806760),(3, 4953806760)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3109501433131,0,28118639897121,[(1, 3302537840)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3107850164211,0,28113686090361,[(9, 4953806760),(3, 4953806760)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3107850164211,0,28113686090361,[(9, 4953806760),(5, 4953806760)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3106198895291,0,28107081014681,[(13, 6605075680),(11, 6605075680),(7, 6605075680)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3106198895291,0,28107081014681,[(7, 6605075680)],[23,31,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3206575046154,0,28608961768996,[(23, -501880754315),(15, -501880754315)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3107850164211,0,29515161636821,[(3, 4953806760)],[35,39,43,47,55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3106198895291,0,29508556561141,[(35, 6605075680),(7, 6605075680)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3106198895291,0,29508556561141,[(35, 6605075680),(11, 6605075680)],[43,47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3104547626371,0,29500300216541,[(43, 8256344600),(39, 8256344600),(15, 8256344600)],[47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3104547626371,0,29500300216541,[(39, 8256344600),(23, 8256344600)],[55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3204923777234,0,30102557121719,[(55, -602256905178),(47, -602256905178),(31, 9907613520)],[63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5478127617614,0,47328825470473,[(31, -13629315428760)],[95,127,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,5578503768477,0,48031458526514,[(95, -702633056041),(63, -16615059938701)],[127,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,1701420810991,0,19578036358018,[(31, 9030925410978)],[159,191,223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,1699769542071,0,19566477475578,[(159, 11558882440),(63, 10536079646141)],[191,255,511,767,1023,1791,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,3972973382451,0,37752108198618,[(159, -15900868000220),(95, 10536079646141)],[223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,4073349533314,0,38555117405522,[(223, -803009206904),(191, -18988639929944),(127, 12041233881304)],[255,511,767,1023,1791,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1508456773002,0,15471082562714,[(127, 32560375963800)],[383,511,895,1023,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨25,3302537839,0,1924694446247,[(383, 13546388116467),(255, 36630422959275)],[511,1023,2047]⟩] (List.replicate 95 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,7366494147632,0,71687315850428,[(95, -13218565710126)],[607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,7466870298495,0,72490325057332,[(607, -803009206904),(127, -15106932240144)],[639,767,895,1023,1791,2047]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,5861339912469,0,60605444343410,[(607, 12041233881304),(223, -15106932240144)],[735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨29,5961716063332,0,61508829701177,[(735, -903385357767),(639, 13546388116467),(255, -16995298770162)],[767,1023,1791,2047]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,3396823303020,0,35859902098057,[(639, 36630422959275),(383, -16995298770162)],[895,1023,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨31,1891669067857,0,20808359746427,[(895, 15051542351630),(767, 40700469954750),(511, -18883665300180)],[1023,2047]⟩] (List.replicate 735 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3969670844612,0,43766755441595,[(735, 17025021610713)],[1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,4070046995475,0,44770516950225,[(1759, -1003761508630),(767, 18916690678570)],[1791,2047]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨34,0,0,0,[(1791, 44770516950225),(1023, 20808359746427)],[2047]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791]⟩
def initial : Sparse.Cells := [(34, 726, 1621330291275431),(33, 243, -9461485019823232),(32, 33, -1260413464444981),(31, 483, -9846858065330253),(30, 107, -3617750983690036),(29, 210, -12140452468093161),(28, 33, -1822239177598510),(27, 59, -3980584190188155),(26, 11, -701132887991569),(25, 166, -1111579895839086),(24, 48, -982587407131330),(23, 118, -5101609027492622),(22, 22, -921207353018117),(21, 48, -1283774528194167),(20, 11, -306466015943065),(19, 48, -2545485453393730),(18, 11, -555728665180183),(17, 37, -1367270606865159),(16, 8, -291050681727824),(15, 18, -654864033887604),(14, 5, -181947957802890),(13, 5, -181947957802890),(12, 2, -72792393272516),(11, 11, -405806195463823),(10, 3, -109168774681734),(9, 8, -291116732484624),(8, 2, -72792393272516),(7, 3, -109188589908774),(6, 1, -36401150443018),(5, 3, -109188589908774),(4, 1, -36401150443018),(3, 2, -72802300886036),(2, 1, -36404452980858),(1, 1, -36404452980858),(0, 1, -36406104249778)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,79,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,34,[]⟩]
def batchB004 : List Choice := [⟨9,49,[]⟩,⟨11,27,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,15,[]⟩,⟨23,12,[]⟩,⟨31,10,[]⟩,⟨35,13,[]⟩,⟨39,11,[]⟩]
def batchB012 : List Choice := [⟨43,10,[]⟩,⟨47,9,[]⟩,⟨55,9,[]⟩,⟨63,8,[]⟩,⟨95,6,[]⟩,⟨127,4,[]⟩,⟨159,5,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1759,0,[]⟩,⟨1791,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB006 batchB012)))⟩
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB004 (Sparse.both passB006 passB012)))
end NOTTKernel.R05428

namespace NOTTKernel.R05428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,127,95,735],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05428
