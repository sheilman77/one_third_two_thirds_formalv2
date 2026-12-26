import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012532683919,[],[[99071144537600000,4,1,2],[39035228186070000,7,2,3],[1730330287039000000000,5,3,5],[17386931207050000,7,5,6],[163674232827300000,6,6],[17903834170000000,1,0],[17903834170000000,1,1],[17903834170000000,1,2],[17903834170000000,1,3],[17903834170000000,1,4],[17903834170000000,1,5],[17903834170000000,1,6]]⟩
def wire : List Int := (([7,3,-11674966500915,26,0,0,0,1721398805413,0,0,1,1,1,5076652310505,0,1,0,-3355253505092,2,1,1,656773183397,0,1,0,1064625622016,3,2,1,4012026688489,0,2,2,-6710507010184,1,2129251244032,5,2,1,1119706164069,0,1,1,7913892292872,7,3,1,55080542053] ++ ([0,2,5,3193876866048,3,11870838439308,9,2,1,5517724171617,0,1,1,-882143722224,11,3,1,4453098549601,0,2,9,3193876866048,3,-1323215583336,13,3,1,1560778025181,0,2,9,11870838439308,5,-1323215583336,15,4,1,496152403165,0,3,13,4258502488064,11,15827784585744,7,-1764287444448,23,4] ++ [1,53290158636,0,1,7,7161533668,31,5,1,494362019748,0,2,23,-2205359305560,15,8951917085,47,5,1,53847010931,0,1,15,2211526961170,63,6,1,52056627514,0,2,47,10742300502,31,2653832353404,65,2,1,5024595682991,0,1,1,104113255028,67,3,1,3959970060975,0,2])) ++ ([65,3193876866048,3,156169882542,69,3,1,1067649536555,0,2,65,11870838439308,5,156169882542,71,4,1,3023914539,0,3,69,4258502488064,67,15827784585744,7,208226510056,73,3,1,5465667544103,0,2,65,-1323215583336,9,156169882542,75,4,1,4401041922087,0,3,73,4258502488064,67,-1764287444448,11,208226510056] ++ ([77,4,1,1508721397667,0,3,73,15827784585744,69,-1764287444448,13,208226510056,79,5,1,444095775651,0,4,77,5323128110080,75,19784730732180,71,-2205359305560,15,260283137570,87,5,1,1233531122,0,2,71,8951917085,23,260283137570,95,6,1,442305392234,0,3,87,-2646431166672,79,10742300502,31,312339765084] ++ [111,6,1,1790383417,0,2,79,2653832353404,47,312339765084,127,7,1,0,0,3,111,12532683919,95,3096137745638,63,364396392598])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,47,63,65,67,69,71,73,75,77,79,87,95,111,127],26,127,-11674966500915,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1721398805413,0,6891842057247,[],[0,1,2,3,5,7,9,11,13,15,23,31,47,63,65,67,69,71,73,75,77,79,87,95,111,127]⟩] (HAppend.hAppend [⟨1,5076652310505,0,11774654165027,[(0, -3355253505092)],[1,3,5,7,9,11,13,15,23,31,47,63,65,67,69,71,73,75,77,79,87,95,111,127]⟩] [⟨2,656773183397,0,5827216435231,[(0, 1064625622016)],[2,3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩])) (HAppend.hAppend [⟨3,4012026688489,0,12537723445415,[(2, -6710507010184),(1, 2129251244032)],[3,7,11,15,23,31,47,63,67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1119706164069,0,3860761872155,[(1, 7913892292872)],[5,7,13,15,23,31,47,63,69,71,77,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,55080542053,0,666885006107,[(5, 3193876866048),(3, 11870838439308)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5517724171617,0,18665740337545,[(1, -882143722224)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4453098549601,0,18364183995917,[(9, 3193876866048),(3, -1323215583336)],[11,15,31,47,63,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1560778025181,0,6794901898237,[(9, 11870838439308),(5, -1323215583336)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,496152403165,0,2536399410173,[(13, 4258502488064),(11, 15827784585744),(7, -1764287444448)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,53290158636,0,709989716536,[(7, 7161533668)],[23,31,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,494362019748,0,3018228746002,[(23, -2205359305560),(15, 8951917085)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,53847010931,0,324872449003,[(15, 2211526961170)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,52056627514,0,364396392598,[(47, 10742300502),(31, 2653832353404)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5024595682991,0,16587999423423,[(1, 104113255028)],[65,67,69,71,73,75,77,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3959970060975,0,16286443081795,[(65, 3193876866048),(3, 156169882542)],[67,71,75,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,1067649536555,0,4717160984115,[(65, 11870838439308),(5, 156169882542)],[69,71,77,79,87,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3023914539,0,458658496051,[(69, 4258502488064),(67, 15827784585744),(7, 208226510056)],[71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,5465667544103,0,23817277733147,[(65, -1323215583336),(9, 156169882542)],[73,75,77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4401041922087,0,22451095769503,[(73, 4258502488064),(67, -1764287444448),(11, 208226510056)],[75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,1508721397667,0,7989493147403,[(73, 15827784585744),(69, -1764287444448),(13, 208226510056)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,444095775651,0,2666365037323,[(77, 5323128110080),(75, 19784730732180),(71, -2205359305560),(15, 260283137570)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1233531122,0,449706578966,[(71, 8951917085),(23, 260283137570)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,442305392234,0,3096137745638,[(87, -2646431166672),(79, 10742300502),(31, 312339765084)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1790383417,0,12532683919,[(79, 2653832353404),(47, 312339765084)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(111, 12532683919),(95, 3096137745638),(63, 364396392598)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,47,63,65,67,69,71,73,75,77,79,87,95,111]⟩
def initial : Sparse.Cells := [(25, 109, 190185807251753),(24, 38, 92157730284514),(23, 52, -64889805666876),(22, 11, -14963326538305),(21, 30, 10114723357182),(20, 6, -25958563604958),(19, 8, -115385135457870),(18, 2, -32005516180004),(17, 8, -5434685269170),(16, 2, -10015426142264),(15, 3, -41641706770905),(14, 1, -14926106750979),(13, 19, -5481053587345),(12, 8, -70681795460),(11, 11, -34688466083345),(10, 3, -10381106018525),(9, 8, -17762897484820),(8, 2, -12481068585394),(7, 3, -45586734679913),(6, 1, -15912363728231),(5, 3, -10402590619529),(4, 1, -7116327713135),(3, 2, -30221816651058),(2, 1, -10610340878899),(1, 1, -15030220006007),(0, 1, -11674966500915)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,27,[]⟩,⟨3,19,[]⟩]
def batchB003 : List Choice := [⟨5,67,[52]⟩]
def batchB004 : List Choice := [⟨7,63,[1,2,23,26,40,47,54]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,13,[1,8]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,5,[]⟩]
def batchB016 : List Choice := [⟨71,4,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB004 batchB016))⟩
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB004 passB016))
end NOTTKernel.R01256

namespace NOTTKernel.R01256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01256
