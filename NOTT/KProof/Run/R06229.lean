import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,127,127,767],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048075525784,[],[[50000000000000000,7,8,9],[2152203173923000000000,5,9,10],[2847796826077000000,27,10840],[43705023440000000,1,0],[43705023440000000,1,1],[43705023440000000,1,2],[43705023440000000,1,3],[43705023440000000,1,4],[43705023440000000,1,5],[43705023440000000,1,6],[43705023440000000,1,7],[43705023440000000,1,8],[43705023440000000,1,9],[43705023440000000,1,10]]⟩
def wire : List Int := (([11,6,-29558203474493,30,0,0,0,2895872351861,-25630171434693,0,1,1,0,2891501849517,-25630171434693,1,0,4370502344,2,1,1,2891501849517,0,1,0,4370502344,3,2,1,2887131347173,0,2,2,8741004688,1,8741004688,5,2,1,2887131347173,-25630171434693,1,1,8741004688,7,3,1,2882760844829] ++ ([0,2,5,13111507032,3,13111507032,9,2,1,2887131347173,-25630171434693,1,1,8741004688,11,3,1,2882760844829,0,2,9,13111507032,3,13111507032,13,3,1,2882760844829,-25630171434693,2,9,13111507032,5,13111507032,15,4,1,2878390342485,0,3,13,17482009376,11,17482009376,7,17482009376,23,4] ++ [1,2878390342485,0,1,7,17482009376,31,5,1,2874019840141,0,2,23,21852511720,15,21852511720,39,4,1,2878390342485,0,1,7,17482009376,47,5,1,2874019840141,0,2,39,21852511720,15,21852511720,55,5,1,2874019840141,0,2,39,21852511720,23,21852511720,63,6,1,2869649337797])) ++ ([0,3,55,26223014064,47,26223014064,31,26223014064,95,6,1,2869649337797,0,1,31,26223014064,127,7,1,6260232009376,0,2,95,-23734078701053,63,-23734078701053,159,6,1,2869649337797,0,1,31,26223014064,191,7,1,2865278835453,0,2,159,30593516408,63,30593516408,223,7,1,2865278835453] ++ ([0,2,159,30593516408,95,30593516408,255,8,1,6255861507032,0,3,223,-27124661372632,191,-27124661372632,127,34964018752,383,8,1,13111507032,0,1,127,49976964018752,511,9,1,8741004688,0,2,383,39334521096,255,56224084521096,639,8,1,6951455159186,0,1,127,-5529785198480,767,9,1,6947084656842] ++ [0,2,639,39334521096,255,-6221008348290,895,9,1,704334656842,0,2,639,56224084521096,383,-6221008348290,1023,10,1,699964154498,0,3,895,43705023440,767,62471205023440,511,-6912231498100,1791,10,1,6247120502344,0,1,767,6999641544980,2047,11,1,0,0,2,1791,68718325525784,1023,7699605699478])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047],30,2047,-29558203474493,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2895872351861,-25630171434693,27161374589397,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (HAppend.hAppend [⟨1,2891501849517,-25630171434693,27157004087053,[(0, 4370502344)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] [⟨2,2891501849517,0,27157004087053,[(0, 4370502344)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2887131347173,0,27148263082365,[(2, 8741004688),(1, 8741004688)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2887131347173,-25630171434693,27148263082365,[(1, 8741004688)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2882760844829,0,27135151575333,[(5, 13111507032),(3, 13111507032)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2887131347173,-25630171434693,27148263082365,[(1, 8741004688)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2882760844829,0,27135151575333,[(9, 13111507032),(3, 13111507032)],[11,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2882760844829,-25630171434693,27135151575333,[(9, 13111507032),(5, 13111507032)],[13,15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2878390342485,0,27117669565957,[(13, 17482009376),(11, 17482009376),(7, 17482009376)],[15,31,47,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2878390342485,0,27117669565957,[(7, 17482009376)],[23,31,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2874019840141,0,27095817054237,[(23, 21852511720),(15, 21852511720)],[31,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2878390342485,0,27117669565957,[(7, 17482009376)],[39,47,55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2874019840141,0,27095817054237,[(39, 21852511720),(15, 21852511720)],[47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2874019840141,0,27095817054237,[(39, 21852511720),(23, 21852511720)],[55,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2869649337797,0,27069594040173,[(55, 26223014064),(47, 26223014064),(31, 26223014064)],[63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,2869649337797,0,27069594040173,[(31, 26223014064)],[95,127,223,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,6260232009376,0,50803672741226,[(95, -23734078701053),(63, -23734078701053)],[127,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,2869649337797,0,29917390866250,[(31, 26223014064)],[159,191,223,255,511,767,1023,1791,2047]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2865278835453,0,29886797349842,[(159, 30593516408),(63, 30593516408)],[191,255,511,767,1023,1791,2047]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,2865278835453,0,29886797349842,[(159, 30593516408),(95, 30593516408)],[223,255,511,767,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6255861507032,0,57011458722474,[(223, -27124661372632),(191, -27124661372632),(127, 34964018752)],[255,511,767,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,13111507032,0,826708722474,[(127, 49976964018752)],[383,511,895,1023,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) (HAppend.hAppend [⟨23,8741004688,0,787374201378,[(383, 39334521096),(255, 56224084521096)],[511,1023,2047]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,6951455159186,0,63967395244014,[(127, -5529785198480)],[639,767,895,1023,1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨25,6947084656842,0,70170810722918,[(639, 39334521096),(255, -6221008348290)],[767,1023,1791,2047]⟩] (List.replicate 127 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,704334656842,0,7743310722918,[(639, 56224084521096),(383, -6221008348290)],[895,1023,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,699964154498,0,7699605699478,[(895, 43705023440),(767, 62471205023440),(511, -6912231498100)],[1023,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 767 (default : Site)) [⟨28,6247120502344,0,68718325525784,[(767, 6999641544980)],[1791,2047]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨29,0,0,0,[(1791, 68718325525784),(1023, 7699605699478)],[2047]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,383,511,639,767,895,1023,1791]⟩
def initial : Sparse.Cells := [(29, 495, 3631075050869007),(28, 139, -7461743704287617),(27, 356, -1200088121941520),(26, 78, -466079182123074),(25, 139, -8434693879039837),(24, 39, -2290481186167278),(23, 139, -25421372629189),(22, 39, -125717966695230),(21, 100, -5523645904366303),(20, 22, -647588246994942),(19, 39, -1147997346945579),(18, 11, -324130652177959),(17, 39, -2074819563426558),(16, 11, -324130652177959),(15, 28, -825059841907532),(14, 6, -176955875635998),(13, 11, -324419105332663),(12, 3, -88543495353159),(11, 11, -324419105332663),(10, 3, -88543495353159),(9, 8, -236115987608424),(8, 2, -110324303790244),(7, 3, -88595941381287),(6, 1, -55175263402154),(5, 3, -88595941381287),(4, 1, -55175263402154),(3, 2, -59090183934922),(2, 1, -29553832972149),(1, 1, -55184004406842),(0, 1, -55188374909186)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,31,[]⟩,⟨7,0,[]⟩,⟨9,26,[]⟩,⟨11,0,[]⟩,⟨13,14,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,4,[]⟩]
def batchB021 : List Choice := [⟨511,0,[]⟩,⟨639,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1791,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R06229

namespace NOTTKernel.R06229
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,127,127,767],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06229
