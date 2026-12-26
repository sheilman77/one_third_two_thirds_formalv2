import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,3,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000001,[],[[92451373041700000,3,4,5,4],[41852118134210000,7,5,6],[22813715673960000000,1,7],[2268871567396000000000,5,6,7],[352531321371000,28,4,6,5],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,7,-18667225440055,22,0,0,0,2368871567394,0,0,1,1,0,2356371567394,0,1,0,12500000000,2,1,0,2356371567394,0,1,0,12500000000,3,2,1,5652977531016,0,2,2,-6593211927244,1,-6593211927244,5,2,1,2343871567394,0,1,1,25000000000,7,3,1,5726457307945] ++ [0,2,5,-10147757221653,3,-220439330787,15,4,1,5713957307945,0,1,7,50000000000,23,4,1,4350932479229,0,1,7,5502099314864,31,5,1,4338432479229,0,2,23,62500000000,15,6877624143580,47,5,1,1400524828716,0,1,15,21567162396145,63,6,1,25000000000,0,2,47,8253148972296]) ++ ([31,25880594875374,67,3,1,5640477531016,0,1,3,37500000000,71,4,1,5713957307945,0,2,67,-293919107716,7,50000000000,79,5,1,5701457307945,0,2,71,62500000000,15,62500000000,87,5,1,4338432479229,0,2,71,6877624143580,23,62500000000,95,6,1,4325932479229,0,3,87,75000000000] ++ ([79,8253148972296,31,75000000000,111,6,1,1388024828716,0,2,79,25880594875374,47,75000000000,127,7,1,12500000000,0,3,111,9628673801012,95,30194027354603,63,87500000000,207,6,1,5688957307945,0,1,79,75000000000,223,7,1,4313432479229,0,2,207,9628673801012,95,87500000000,239,7,1,1375524828716] ++ [0,2,207,30194027354603,111,87500000000,255,8,1,0,0,3,239,11004198629728,223,34507459833832,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239,255],22,255,-18667225440055,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2368871567394,0,19947554146788,[],[0,1,2,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,2356371567394,0,19935054146788,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2356371567394,0,23244160110410,[(0, 12500000000)],[2,3,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,5652977531016,0,29837372037654,[(2, -6593211927244),(1, -6593211927244)],[3,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2343871567394,0,19910054146788,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5726457307945,0,30057811368441,[(5, -10147757221653),(3, -220439330787)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5713957307945,0,30007811368441,[(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4350932479229,0,26130594875374,[(7, 5502099314864)],[23,31,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4338432479229,0,26068094875374,[(23, 62500000000),(15, 6877624143580)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1400524828716,0,8440648972296,[(15, 21567162396145)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(47, 8253148972296),(31, 25880594875374)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,5640477531016,0,35377849568670,[(3, 37500000000)],[67,71,79,87,95,111,127,207,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5713957307945,0,35671768676386,[(67, -293919107716),(7, 50000000000)],[71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,5701457307945,0,35609268676386,[(71, 62500000000),(15, 62500000000)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4338432479229,0,30369027354603,[(71, 6877624143580),(23, 62500000000)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4325932479229,0,30294027354603,[(87, 75000000000),(79, 8253148972296),(31, 75000000000)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1388024828716,0,9728673801012,[(79, 25880594875374),(47, 75000000000)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,12500000000,0,100000000000,[(111, 9628673801012),(95, 30194027354603),(63, 87500000000)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,5688957307945,0,41198225984331,[(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4313432479229,0,34507459833832,[(207, 9628673801012),(95, 87500000000)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,1375524828716,0,11004198629728,[(207, 30194027354603),(111, 87500000000)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 11004198629728),(223, 34507459833832),(127, 100000000000)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,67,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 91, 1084199814538007),(20, 19, 16247358838791),(19, 30, -553801856088842),(18, 8, -209037185065790),(17, 42, 373250742808266),(16, 11, -17230174932243),(15, 22, -423719061431148),(14, 8, -159205266403298),(13, 8, -209637185065790),(12, 5, -130572949007910),(11, 2, -50420874734598),(10, 9, 43228465559259),(9, 3, -14862748869445),(8, 6, -121951801740428),(7, 3, -63207938113288),(6, 3, -79564236057880),(5, 3, -79714236057880),(4, 1, -18629725440055),(3, 2, -50495874734598),(2, 1, -18654725440055),(1, 1, -18654725440055),(0, 1, -18667225440055)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10195

namespace NOTTKernel.R10195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,3,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10195
