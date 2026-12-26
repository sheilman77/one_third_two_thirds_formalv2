import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3000000000,30051603875928,[],[[105245548721300000,16],[893884925899200000,4,1,2],[4140921919230000000000,5,2,3],[695801153733000000,4,5,6],[43264989704550000000,1,7],[2305675770108000000000,5,6,7],[179126566737000,28,4,6,3],[64504844910000000,1,0],[64504844910000000,1,1],[64504844910000000,1,2],[64504844910000000,1,3],[64504844910000000,1,4],[64504844910000000,1,5],[64504844910000000,1,6]]⟩
def wire : List Int := (([8,7,-13897469372626,22,0,0,0,2726589016525,0,0,1,1,0,4321662236790,0,1,0,-1595073220265,2,1,0,-1524549127200,0,1,0,4251138143725,3,2,1,70524093065,0,2,2,-3190146440530,1,8502276287450,5,2,1,4321597806786,0,1,1,128860008,7,3,1,70459663061] ++ [0,2,5,12753414431175,3,193290012,13,3,1,5868602698339,0,1,5,-4641014674659,15,4,1,2554870891290,0,2,13,13254927228196,7,-9937644912916,19,3,1,8665075989,0,1,3,185577051228,23,4,1,8600645985,0,2,19,257720016,7,247436068304,31,5,1,2493011874214,0,2]) ++ ([23,-12422056141145,15,309295085380,45,4,1,3378267611093,0,1,13,9961340348984,47,5,1,64535804044,0,2,45,16568659035245,15,12451675436230,63,6,1,2676786968,0,2,47,371154102456,31,14942010523476,79,5,1,3225801837771,0,1,15,-3354654732405,95,6,1,3163942820695,0,2,79,371154102456] ++ ([31,-4025585678886,111,6,1,735466750525,0,2,79,14942010523476,47,-4025585678886,127,7,1,673607733449,0,3,111,433013119532,95,17432345610722,63,-4696516625367,207,6,1,2552194104322,0,1,79,4041646400694,223,7,1,2490335087246,0,2,207,433013119532,95,4715254134143,239,7,1,61859017076,0,2] ++ [207,17432345610722,111,4715254134143,255,8,1,0,0,3,239,494872136608,223,19922680697968,127,5388861867592])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,207,223,239,255],22,255,-13897469372626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2726589016525,0,4459126098995,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,4321662236790,0,11900410683250,[(0, -1595073220265)],[1,3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,-1524549127200,0,207987955270,[(0, 4251138143725)],[2,3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,70524093065,0,3398134395800,[(2, -3190146440530),(1, 8502276287450)],[3,7,15,19,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4321597806786,0,16213150124035,[(1, 128860008)],[5,7,13,15,23,31,45,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,70459663061,0,3459735692860,[(5, 12753414431175),(3, 193290012)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,5868602698339,0,26770102009107,[(5, -4641014674659)],[13,15,31,45,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2554870891290,0,13515174780911,[(13, 13254927228196),(7, -9937644912916)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,8665075989,0,3212557344572,[(3, 185577051228)],[19,23,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,8600645985,0,3212299624556,[(19, 257720016),(7, 247436068304)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2493011874214,0,15634355765701,[(23, -12422056141145),(15, 309295085380)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,3378267611093,0,17632158379926,[(13, 9961340348984)],[45,47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,64535804044,0,1063499344681,[(45, 16568659035245),(15, 12451675436230)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,2676786968,0,692345242225,[(47, 371154102456),(31, 14942010523476)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3225801837771,0,20152136794227,[(15, -3354654732405)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3163942820695,0,22821207478314,[(79, 371154102456),(31, -4025585678886)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,735466750525,0,5210126270751,[(79, 14942010523476),(47, -4025585678886)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,673607733449,0,5388861867592,[(111, 433013119532),(95, 17432345610722),(63, -4696516625367)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,2552194104322,0,17927217747330,[(79, 4041646400694)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2490335087246,0,19922680697968,[(207, 433013119532),(95, 4715254134143)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,61859017076,0,494872136608,[(207, 17432345610722),(111, 4715254134143)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 494872136608),(223, 19922680697968),(127, 5388861867592)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 66, 128100218781236),(20, 13, 19569025970842),(19, 17, -262307551866810),(18, 4, -56508825941494),(17, 36, -168279192197468),(16, 9, -36088817737839),(15, 13, -268829082147303),(14, 4, -72675411544270),(13, 14, -28127670572362),(12, 5, -3053519893043),(11, 1, -10172088058558),(10, 9, -161408015902883),(9, 5, -41278122924028),(8, 2, -19455589872416),(7, 4, -59256792614650),(6, 1, -20133428407542),(5, 3, -22565356696556),(4, 1, -15492413732883),(3, 2, -19826743974872),(2, 1, -9646331228901),(1, 1, -15492542592891),(0, 1, -13897469372626)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,67,[]⟩,⟨5,5,[]⟩,⟨7,13,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨19,18,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09845

namespace NOTTKernel.R09845
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09845
