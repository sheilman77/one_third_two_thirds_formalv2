import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10075751511423,[],[[280705460656600000,4,1,2],[37575908259330000,7,5,6],[343535456750100000,6,6],[108216444890000000,1,0],[108216444890000000,1,1],[108216444890000000,1,2],[108216444890000000,1,3],[108216444890000000,1,4],[108216444890000000,1,5],[108216444890000000,1,6]]⟩
def wire : List Int := (([7,3,-26352270858826,28,0,0,0,3715459654279,0,0,1,1,1,5162428759713,0,1,0,-1446969105434,2,1,1,693229827866,0,1,0,3022229826413,3,2,1,2140198933300,0,2,2,-2893938210868,1,6044459652826,5,2,1,7754308146432,0,1,1,-5183758773438,7,3,1,4732078320019] ++ ([0,2,5,9066689479239,3,-7775638160157,9,2,1,5151607115224,0,1,1,21643288978,11,3,1,2129377288811,0,2,9,9066689479239,3,32464933467,13,3,1,7743486501943,0,2,9,-7775638160157,5,32464933467,15,4,1,4721256675530,0,3,13,12088919305652,11,-10367517546876,7,43286577956,21,3] ++ [1,7743486501943,0,1,5,32464933467,23,4,1,4721256675530,0,2,21,12088919305652,7,43286577956,29,4,1,7732664857454,0,2,21,43286577956,13,43286577956,31,5,1,4710435031041,0,3,29,15111149132065,23,54108222445,15,54108222445,63,6,1,8073360834,0,1,31,28214170021242,65,2])) ++ ([1,5154355398879,0,1,1,16146721668,67,3,1,2132125572466,0,2,65,9066689479239,3,24220082502,69,3,1,7746234785598,0,2,65,-7775638160157,5,24220082502,71,4,1,4724004959185,0,3,69,12088919305652,67,-10367517546876,7,32293443336,73,3,1,5143533754390,0,2,65,32464933467,9,24220082502] ++ ([75,4,1,2121303927977,0,3,73,12088919305652,67,43286577956,11,32293443336,77,4,1,7735413141109,0,3,73,-10367517546876,69,43286577956,13,32293443336,79,5,1,4713183314696,0,4,77,15111149132065,75,-12959396933595,71,54108222445,15,40366804170,85,4,1,7735413141109,0,2,69,43286577956,21,32293443336] ++ [87,5,1,4713183314696,0,3,85,15111149132065,71,54108222445,23,40366804170,93,5,1,7724591496620,0,3,85,54108222445,77,54108222445,29,40366804170,95,6,1,4702361670207,0,4,93,18133378958478,87,64929866934,79,64929866934,31,48440165004,127,7,1,0,0,2,95,32916531691449,63,56513525838])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,65,67,69,71,73,75,77,79,85,87,93,95,127],28,127,-26352270858826,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3715459654279,0,18118030771661,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,63,65,67,69,71,73,75,77,79,85,87,93,95,127]⟩] (HAppend.hAppend [⟨1,5162428759713,0,24034198808942,[(0, -1446969105434)],[1,3,5,7,9,11,13,15,21,23,29,31,63,65,67,69,71,73,75,77,79,85,87,93,95,127]⟩] [⟨2,693229827866,0,15095800945248,[(0, 3022229826413)],[2,3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩])) (HAppend.hAppend [⟨3,2140198933300,0,17989739156116,[(2, -2893938210868),(1, 6044459652826)],[3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7754308146432,0,37434767826720,[(1, -5183758773438)],[5,7,13,15,21,23,29,31,63,69,71,77,79,85,87,93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4732078320019,0,28368078347481,[(5, 9066689479239),(3, -7775638160157)],[7,15,23,31,63,71,79,87,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5151607115224,0,27023963701888,[(1, 21643288978)],[9,11,13,15,29,31,63,73,75,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2129377288811,0,17957274222649,[(9, 9066689479239),(3, 32464933467)],[11,15,31,63,75,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,7743486501943,0,40413711075177,[(9, -7775638160157),(5, 32464933467)],[13,15,29,31,63,77,79,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4721256675530,0,28324791769525,[(13, 12088919305652),(11, -10367517546876),(7, 43286577956)],[15,31,63,79,95,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,7743486501943,0,40413711075177,[(5, 32464933467)],[21,23,29,31,63,85,87,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,4721256675530,0,28324791769525,[(21, 12088919305652),(7, 43286577956)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,7732664857454,0,43381832679145,[(21, 43286577956),(13, 43286577956)],[29,31,63,93,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4710435031041,0,28270683547080,[(29, 15111149132065),(23, 54108222445),(15, 54108222445)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,8073360834,0,56513525838,[(31, 28214170021242)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,5154355398879,0,29132040681983,[(1, 16146721668)],[65,67,69,71,73,75,77,79,85,87,93,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,2132125572466,0,20065351202744,[(65, 9066689479239),(3, 24220082502)],[67,71,75,79,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7746234785598,0,45124489086480,[(65, -7775638160157),(5, 24220082502)],[69,71,77,79,85,87,93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,4724004959185,0,33035569780828,[(69, 12088919305652),(67, -10367517546876),(7, 32293443336)],[71,79,87,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5143533754390,0,32110983930440,[(65, 32464933467),(9, 24220082502)],[73,75,77,79,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨20,2121303927977,0,20022064624788,[(73, 12088919305652),(67, 43286577956),(11, 32293443336)],[75,79,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,7735413141109,0,48092610690448,[(73, -10367517546876),(69, 43286577956),(13, 32293443336)],[77,79,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4713183314696,0,32981461558383,[(77, 15111149132065),(75, -12959396933595),(71, 54108222445),(15, 40366804170)],[79,95,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨23,7735413141109,0,48092610690448,[(69, 43286577956),(21, 32293443336)],[85,87,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4713183314696,0,32981461558383,[(85, 15111149132065),(71, 54108222445),(23, 40366804170)],[87,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨25,7724591496620,0,51049910649927,[(85, 54108222445),(77, 54108222445),(29, 40366804170)],[93,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨26,4702361670207,0,32916531691449,[(93, 18133378958478),(87, 64929866934),(79, 64929866934),(31, 48440165004)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(95, 32916531691449),(63, 56513525838)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,63,65,67,69,71,73,75,77,79,85,87,93,95]⟩
def initial : Sparse.Cells := [(27, 87, 572767270593443),(26, 72, -1828393762901950),(25, 12, -415174704209134),(24, 15, -393037908812505),(23, 3, -101349177262928),(22, 30, -848540642374002),(21, 6, -213109158650688),(20, 8, -164370886263613),(19, 2, -55504004901905),(18, 8, -229438412043813),(17, 2, -68517510057945),(16, 3, -66646723153064),(15, 1, -27783093242592),(14, 15, 30323048823495),(13, 15, -392889501495135),(12, 3, -101324442710033),(11, 4, -108178099898199),(10, 1, -32950533804231),(9, 8, -229369704952438),(8, 2, -68503768639670),(7, 3, -66624736883824),(6, 1, -27777596675282),(5, 3, -87446345133488),(4, 1, -32982998737698),(3, 2, -47978759554715),(2, 1, -23330041032413),(1, 1, -27799239964260),(0, 1, -26352270858826)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,8,[]⟩,⟨3,3,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00828

namespace NOTTKernel.R00828
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00828
