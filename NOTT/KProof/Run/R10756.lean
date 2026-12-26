import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039562008741,[],[[38820305860090000,7,6,7],[31960239492900000,7,7,8],[292194546470100000,6,8],[43957787490000000,1,0],[43957787490000000,1,1],[43957787490000000,1,2],[43957787490000000,1,3],[43957787490000000,1,4],[43957787490000000,1,5],[43957787490000000,1,6],[43957787490000000,1,7],[43957787490000000,1,8]]⟩
def wire : List Int := (([9,7,-27656439330649,22,0,0,0,2961507473440,0,0,1,1,0,2957111694691,0,1,0,4395778749,2,1,0,2957111694691,0,1,0,4395778749,3,2,1,2952715915942,0,2,2,8791557498,1,8791557498,5,2,1,4018828596756,0,1,1,-2123433804130,7,3,1,4014432818007] ++ [0,2,5,13187336247,3,-3185150706195,15,4,1,4010037039258,0,1,7,17583114996,31,5,1,4970519962662,0,1,15,-4802414617020,63,6,1,4966124183913,0,1,31,26374672494,127,7,1,114819117003,0,1,63,33959135468370,159,6,1,4857759068036,0,1,31,676565367756,191,7]) ++ ([1,4853363289287,0,2,159,30770451243,63,789326262382,255,8,1,2058222377,0,2,191,38810440535280,127,902087157008,261,3,1,4016770374379,0,1,5,6174667131,263,4,1,4012374595630,0,2,261,17583114996,7,8232889508,271,5,1,4007978816881,0,2,263,21978893745,15,10291111885,287,6] ++ ([1,4968461740285,0,2,271,-5762897540424,31,12349334262,319,7,1,4964065961536,0,2,287,30770451243,63,14407556639,383,8,1,112760894626,0,2,319,38810440535280,127,16465779016,415,7,1,4855700845659,0,2,287,789326262382,159,14407556639,447,8,1,4851305066910,0,3,415,35166229992,319,902087157008] ++ [191,16465779016,511,9,1,0,0,3,447,43661745602190,383,1014848051634,255,18524001393])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,159,191,255,261,263,271,287,319,383,415,447,511],22,511,-27656439330649,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2961507473440,0,26949326427293,[],[0,1,2,3,5,7,15,31,63,127,159,191,255,261,263,271,287,319,383,415,447,511]⟩] [⟨1,2957111694691,0,26944930648544,[(0, 4395778749)],[1,3,5,7,15,31,63,127,159,191,255,261,263,271,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,2957111694691,0,26944930648544,[(0, 4395778749)],[2,3,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,2952715915942,0,26936139091046,[(2, 8791557498),(1, 8791557498)],[3,7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4018828596756,0,30134477133488,[(1, -2123433804130)],[5,7,15,31,63,127,159,191,255,261,263,271,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4014432818007,0,30121289797241,[(5, 13187336247),(3, -3185150706195)],[7,15,31,63,127,159,191,255,263,271,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4010037039258,0,30103706682245,[(7, 17583114996)],[15,31,63,127,159,191,255,271,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4970519962662,0,34906121299265,[(15, -4802414617020)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,4966124183913,0,34879746626771,[(31, 26374672494)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,114819117003,0,920611158401,[(63, 33959135468370)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4857759068036,0,38859734987916,[(31, 676565367756)],[159,191,255,415,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,4853363289287,0,38828964536673,[(159, 30770451243),(63, 789326262382)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,2058222377,0,18524001393,[(191, 38810440535280),(127, 902087157008)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,4016770374379,0,34132723506474,[(5, 6174667131)],[261,263,271,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4012374595630,0,34115140391478,[(261, 17583114996),(7, 8232889508)],[263,271,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4007978816881,0,34093161497733,[(263, 21978893745),(15, 10291111885)],[271,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4968461740285,0,39856059038157,[(271, -5762897540424),(31, 12349334262)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,4964065961536,0,39825288586914,[(287, 30770451243),(63, 14407556639)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,112760894626,0,1014848051634,[(319, 38810440535280),(127, 16465779016)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4855700845659,0,43696911832182,[(287, 789326262382),(159, 14407556639)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,4851305066910,0,43661745602190,[(415, 35166229992),(319, 902087157008),(191, 16465779016)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 43661745602190),(383, 1014848051634),(255, 18524001393)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,127,159,191,255,261,263,271,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(21, 57, 362521023017082),(20, 32, -1112786924542523),(19, 13, -454277906728985),(18, 16, 36954027865070),(17, 13, -463814036926161),(16, 10, -358470498198941),(15, 7, -212393673491710),(14, 4, -121146116326356),(13, 1, -29769302688899),(12, 9, 24773775585774),(11, 6, -206978069592473),(10, 3, -103743893823781),(9, 3, -3817059504457),(8, 3, -105694465909567),(7, 3, -105773589927049),(6, 3, -91366346075989),(5, 3, -91419095420977),(4, 1, -29775477356030),(3, 2, -55286503988804),(2, 1, -27652043551900),(1, 1, -27652043551900),(0, 1, -27656439330649)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10756

namespace NOTTKernel.R10756
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10756
