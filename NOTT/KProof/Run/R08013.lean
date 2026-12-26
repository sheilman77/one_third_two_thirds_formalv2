import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066033656423,[],[[38459644912150000,7,6,7],[30770177543920000,7,7,8],[30770177543920000000,25,8,100,943],[73370729360000000,1,0],[73370729360000000,1,1],[73370729360000000,1,2],[73370729360000000,1,3],[73370729360000000,1,4],[73370729360000000,1,5],[73370729360000000,1,6],[73370729360000000,1,7],[73370729360000000,1,8]]⟩
def wire : List Int := (([9,1,-25207031558996,21,0,0,0,3143051410814,0,0,1,1,1,3135714337878,0,1,0,7337072936,2,1,1,3900507100733,0,1,0,-757455689919,3,2,1,3893170027797,0,2,2,14674145872,1,-1514911379838,5,2,1,3128377264942,0,1,1,14674145872,7,3,1,3885832954861] ++ [0,2,5,-2272367069757,3,22011218808,15,4,1,3878495881925,0,1,7,29348291744,31,5,1,3871158808989,0,1,15,36685364680,63,6,1,4819736210345,0,1,31,-5691464408136,127,7,1,10520171903,0,1,63,33664512269094,191,7,1,4816553111378,0,1,63,22281692769,255,8]) ++ ([1,7337072936,0,2,191,38473728307536,127,25464791736,258,2,1,3893170027797,0,1,2,14674145872,259,3,1,3885832954861,0,2,258,22011218808,3,22011218808,263,4,1,3878495881925,0,2,259,29348291744,7,29348291744,271,5,1,3871158808989,0,2,263,36685364680,15,36685364680,287,6] ++ ([1,3863821736053,0,2,271,44022437616,31,44022437616,319,7,1,4812399137409,0,2,287,-6640041809492,63,51359510552,383,8,1,3183098967,0,2,319,38473728307536,127,58696583488,447,8,1,4809216038442,0,2,319,25464791736,191,58696583488,511,9,1,0,0,3,447,43282944345978,383,28647890703] ++ [255,66033656424])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,258,259,263,271,287,319,383,447,511],21,511,-25207031558996,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3143051410814,0,25876070140624,[],[0,1,2,3,5,7,15,31,63,127,191,255,258,259,263,271,287,319,383,447,511]⟩] [⟨1,3135714337878,0,25868733067688,[(0, 7337072936)],[1,3,5,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,3900507100733,0,28163111356253,[(0, -757455689919)],[2,3,7,15,31,63,127,191,255,258,259,263,271,287,319,383,447,511]⟩] [⟨3,3893170027797,0,28148437210381,[(2, 14674145872),(1, -1514911379838)],[3,7,15,31,63,127,191,255,259,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3128377264942,0,25854058921816,[(1, 14674145872)],[5,7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3885832954861,0,28126425991573,[(5, -2272367069757),(3, 22011218808)],[7,15,31,63,127,191,255,263,271,287,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3878495881925,0,28097077699829,[(7, 29348291744)],[15,31,63,127,191,255,271,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3871158808989,0,28060392335149,[(15, 36685364680)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,4819736210345,0,33751856743285,[(31, -5691464408136)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,10520171903,0,87344474191,[(63, 33664512269094)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,4816553111378,0,38539761963960,[(63, 22281692769)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,7337072936,0,66033656424,[(191, 38473728307536),(127, 25464791736)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,3893170027797,0,31994401701595,[(2, 14674145872)],[258,259,263,271,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,3885832954861,0,31972390482787,[(258, 22011218808),(3, 22011218808)],[259,263,271,287,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,3878495881925,0,31943042191043,[(259, 29348291744),(7, 29348291744)],[263,271,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3871158808989,0,31906356826363,[(263, 36685364680),(15, 36685364680)],[271,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3863821736053,0,31862334388747,[(271, 44022437616),(31, 44022437616)],[287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,4812399137409,0,38502376198239,[(287, -6640041809492),(63, 51359510552)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3183098967,0,28647890703,[(319, 38473728307536),(127, 58696583488)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,4809216038442,0,43282944345978,[(319, 25464791736),(191, 58696583488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 43282944345978),(383, 28647890703),(255, 66033656424)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,258,259,263,271,287,319,383,447]⟩
def initial : Sparse.Cells := [(20, 42, 299764223493092),(19, 18, -590270545981139),(18, 18, 87380098484836),(17, 15, -493941376489544),(16, 12, -317460877110890),(15, 9, -238109463390284),(14, 6, -158449892606366),(13, 3, -78548198415560),(12, 1, -25949813103043),(11, 6, 22649808790593),(10, 3, -96887231118099),(9, 3, 4039460610876),(8, 3, -96954076196406),(7, 3, -79879682971998),(6, 3, -79989739066038),(5, 3, -80077783941270),(4, 1, -25185020340188),(3, 2, -52664418968941),(2, 1, -25964487248915),(1, 1, -25199694486060),(0, 1, -25207031558996)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08013

namespace NOTTKernel.R08013
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08013
