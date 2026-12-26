import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072886209227,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[15385088771960000000,32,8,200,1849,9245,3],[80984676920000000,1,0],[80984676920000000,1,1],[80984676920000000,1,2],[80984676920000000,1,3],[80984676920000000,1,4],[80984676920000000,1,5],[80984676920000000,1,6],[80984676920000000,1,7],[80984676920000000,1,8]]⟩
def wire : List Int := (([9,7,-25803079501473,27,0,0,0,3149903963618,0,0,1,1,0,3141805495926,0,1,0,8098467692,2,1,0,3141805495926,0,1,0,8098467692,3,2,1,3133707028234,0,2,2,16196935384,1,16196935384,5,2,1,3133707028234,0,1,1,16196935384,7,3,1,3125608560542] ++ ([0,2,5,24295403076,3,24295403076,15,4,1,4838217329997,0,1,7,-6850435077820,23,4,1,3117510092850,0,1,7,32393870768,31,5,1,4830118862305,0,2,23,-8563043847275,15,40492338460,47,5,1,4830118862305,0,1,15,40492338460,63,6,1,4822020394613,0,2,47,48590806152] ++ [31,48590806152,127,7,1,12042961415,0,1,63,33669842032386,143,5,1,4834272836274,0,1,15,19722468615,159,6,1,4826174368582,0,2,143,48590806152,31,23666962338,175,6,1,4826174368582,0,2,143,48590806152,47,23666962338,191,7,1,4818075900890,0,3,175,56689273844,159,56689273844])) ++ ([63,27611456061,255,8,1,8098467692,0,2,191,38479819465584,127,31555949784,271,5,1,4830118862305,0,1,15,40492338460,287,6,1,4822020394613,0,2,271,48590806152,31,48590806152,303,6,1,4822020394613,0,2,271,48590806152,47,48590806152,319,7,1,4813921926921,0,3,303,56689273844] ++ ([287,56689273844,63,56689273844,383,8,1,3944493723,0,2,319,38479819465584,127,64787741536,399,6,1,4826174368582,0,2,271,23666962338,143,48590806152,415,7,1,4818075900890,0,3,399,56689273844,287,27611456061,159,56689273844,431,7,1,4818075900890,0,3,399,56689273844,303,27611456061,175,56689273844] ++ [447,8,1,4809977433198,0,4,431,64787741536,415,64787741536,319,31555949784,191,64787741536,511,9,1,0,0,3,447,43289796898782,383,35500443507,255,72886209228])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511],27,511,-25803079501473,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3149903963618,0,25336661853226,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend [⟨1,3141805495926,0,25328563385534,[(0, 8098467692)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] [⟨2,3141805495926,0,25328563385534,[(0, 8098467692)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩])) (HAppend.hAppend [⟨3,3133707028234,0,25312366450150,[(2, 16196935384),(1, 16196935384)],[3,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3133707028234,0,25312366450150,[(1, 16196935384)],[5,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3125608560542,0,25288071047074,[(5, 24295403076),(3, 24295403076)],[7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4838217329997,0,33859213362041,[(7, -6850435077820)],[15,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3117510092850,0,25255677176306,[(7, 32393870768)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4830118862305,0,33818721023581,[(23, -8563043847275),(15, 40492338460)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4830118862305,0,33818721023581,[(15, 40492338460)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4822020394613,0,33770130217429,[(47, 48590806152),(31, 48590806152)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨11,12042961415,0,100288185043,[(63, 33669842032386)],[127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4834272836274,0,38657985754808,[(15, 19722468615)],[143,159,175,191,255,399,415,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4826174368582,0,38609394948656,[(143, 48590806152),(31, 23666962338)],[159,191,255,415,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4826174368582,0,38609394948656,[(143, 48590806152),(47, 23666962338)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,4818075900890,0,38552705674812,[(175, 56689273844),(159, 56689273844),(63, 27611456061)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,8098467692,0,72886209228,[(191, 38479819465584),(127, 31555949784)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4830118862305,0,38620599989087,[(15, 40492338460)],[271,287,303,319,383,399,415,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4822020394613,0,38572009182935,[(271, 48590806152),(31, 48590806152)],[287,319,383,415,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,4822020394613,0,38572009182935,[(271, 48590806152),(47, 48590806152)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4813921926921,0,38515319909091,[(303, 56689273844),(287, 56689273844),(63, 56689273844)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,3944493723,0,35500443507,[(319, 38479819465584),(127, 64787741536)],[383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4826174368582,0,43411273914162,[(271, 23666962338),(143, 48590806152)],[399,415,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4818075900890,0,43354584640318,[(399, 56689273844),(287, 27611456061),(159, 56689273844)],[415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,4818075900890,0,43354584640318,[(399, 56689273844),(303, 27611456061),(175, 56689273844)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4809977433198,0,43289796898782,[(431, 64787741536),(415, 64787741536),(319, 31555949784),(191, 64787741536)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 43289796898782),(383, 35500443507),(255, 72886209228)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,271,287,303,319,383,399,415,431,447]⟩
def initial : Sparse.Cells := [(26, 156, 1229773387813362),(25, 90, -2948932915989642),(24, 18, -584713353572982),(23, 24, -789954510108765),(22, 6, -195232124912151),(21, 33, 139978771835790),(20, 24, -789343875935322),(19, 6, -195095043771174),(18, 9, -297804687368202),(17, 3, -97693294304043),(16, 33, 139069051536579),(15, 24, -789954510108765),(14, 6, -195232124912151),(13, 9, -298016540040621),(12, 3, -97755603913578),(11, 9, 5223890923272),(10, 9, -297804687368202),(9, 3, -97693294304043),(8, 6, -200548710319527),(7, 3, -77166284473659),(6, 3, -97814771319423),(5, 3, -77263466085963),(4, 1, -25778784098397),(3, 2, -51557568196794),(2, 1, -25794981033781),(1, 1, -25794981033781),(0, 1, -25803079501473)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10445

namespace NOTTKernel.R10445
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10445
