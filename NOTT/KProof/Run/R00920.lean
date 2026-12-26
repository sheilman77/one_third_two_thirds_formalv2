import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045280238583,[],[[229853324949700000,3,3,4,3],[38507333752510000,7,4,5],[1552200125754000000000,5,5,7],[114926662474850000000,25,7,20,173],[56600298230000000,1,0],[56600298230000000,1,1],[56600298230000000,1,2],[56600298230000000,1,3],[56600298230000000,1,4],[56600298230000000,1,5],[56600298230000000,1,6],[56600298230000000,1,7]]⟩
def wire : List Int := (([8,4,-17849750709354,30,0,0,0,2343813488079,0,0,1,1,1,2551917050460,0,1,0,-208103562381,2,1,1,2338153458256,0,1,0,5660029823,3,2,1,5055556926810,0,2,2,-5434806937108,1,-5007279752700,5,2,1,2546257020637,0,1,1,11320059646,7,3,1,5049896896987] ++ ([0,2,5,-7510919629050,3,16980089469,9,2,1,33960178937,0,1,1,5035913743046,11,3,1,2537600055287,0,2,9,-7510919629050,3,7553870614569,13,3,1,28300149114,0,2,9,16980089469,5,7553870614569,15,4,1,2531940025464,0,3,13,-10014559505400,11,22640119292,7,10071827486092,23,4] ++ [1,2534936960992,0,1,7,10059839743980,31,5,1,16980089469,0,2,23,12589784357615,15,12574799679975,35,3,1,5796230020730,0,1,3,-2222019281760,39,4,1,5790569990907,0,2,35,22640119292,7,-2962692375680,43,4,1,3278273149207,0,2,35,10071827486092,11,-2962692375680,47,5,1,3272613119384])) ++ (([0,3,43,28300149115,39,12589784357615,15,-3703365469600,55,5,1,3275610054912,0,2,39,12574799679975,23,-3703365469600,63,6,1,757653183389,0,3,55,15107741229138,47,15089759615970,31,-4444038563520,87,5,1,2529276931169,0,1,23,28300149115,95,6,1,11320059646,0,2,87,15107741229138,31,33960178938] ++ [119,6,1,3269950025089,0,2,87,-4444038563520,55,33960178938,127,7,1,751993153566,0,3,119,17625698100661,95,-5184711657440,63,39620208761,163,4,1,5044236867164,0,1,35,3007972614264,167,5,1,5038576837341,0,2,163,28300149115,39,3759965767830,171,5,1,2526279995641,0,2,163,12589784357615]) ++ ([43,3759965767830,175,6,1,2520619965818,0,3,171,33960178938,167,15107741229138,47,4511958921396,183,6,1,2523616901346,0,2,167,15089759615970,55,4511958921396,191,7,1,5660029823,0,3,183,17625698100661,175,17604719551965,63,5263952074962,247,7,1,2517956871523,0,2,183,39620208761,119,5263952074962,255,8] ++ [1,0,0,3,247,20143654972184,191,45280238584,127,6015945228528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255],30,255,-17849750709354,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2343813488079,0,8270224194735,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2551917050460,0,8478327757116,[(0, -208103562381)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] [⟨2,2338153458256,0,15581697226754,[(0, 5660029823)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5055556926810,0,21016504163862,[(2, -5434806937108),(1, -5007279752700)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2546257020637,0,10979304539170,[(1, 11320059646)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5049896896987,0,23511820916093,[(5, -7510919629050),(3, 16980089469)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,33960178937,0,3442414014070,[(1, 5035913743046)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2537600055287,0,13462633549293,[(9, -7510919629050),(3, 7553870614569)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,28300149114,0,3425433924601,[(9, 16980089469),(5, 7553870614569)],[13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2531940025464,0,13439993430001,[(13, -10014559505400),(11, 22640119292),(7, 10071827486092)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2534936960992,0,13454978107641,[(7, 10059839743980)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,16980089469,0,865193750026,[(23, 12589784357615),(15, 12574799679975)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5796230020730,0,30499119564723,[(3, -2222019281760)],[35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5790569990907,0,32988776287131,[(35, 22640119292),(7, -2962692375680)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3278273149207,0,20427292078631,[(35, 10071827486092),(11, -2962692375680)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3272613119384,0,20398991929516,[(43, 28300149115),(39, 12589784357615),(15, -3703365469600)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3275610054912,0,20416973542684,[(39, 12574799679975),(23, -3703365469600)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,757653183389,0,5309232313546,[(55, 15107741229138),(47, 15089759615970),(31, -4444038563520)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,2529276931169,0,15938974800226,[(23, 28300149115)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,11320059646,0,831233571088,[(87, 15107741229138),(31, 33960178938)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3269950025089,0,23641643329189,[(87, -4444038563520),(55, 33960178938)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,751993153566,0,6015945228528,[(119, 17625698100661),(95, -5184711657440),(63, 39620208761)],[127,255]⟩]) (HAppend.hAppend (List.replicate 35 (default : Site)) [⟨22,5044236867164,0,30273744327102,[(35, 3007972614264)],[163,167,171,175,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,5038576837341,0,32757741019687,[(163, 28300149115),(39, 3759965767830)],[167,175,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2526279995641,0,17683959969487,[(163, 12589784357615),(43, 3759965767830)],[171,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,2520619965818,0,17649999790549,[(171, 33960178938),(167, 15107741229138),(47, 4511958921396)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2523616901346,0,17670978339245,[(167, 15089759615970),(55, 4511958921396)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,5660029823,0,45280238584,[(183, 17625698100661),(175, 17604719551965),(63, 5263952074962)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨28,2517956871523,0,20143654972184,[(183, 39620208761),(119, 5263952074962)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 20143654972184),(191, 45280238584),(127, 6015945228528)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247]⟩
def initial : Sparse.Cells := [(29, 172, 764776355669892),(28, 26, -254700856432272),(27, 84, 352626145049944),(26, 15, -137112596028638),(25, 32, -388517840797100),(24, 7, -92094370350811),(23, 7, -157414088235011),(22, 2, -44772124976066),(21, 62, -233676106434356),(20, 11, -176086036359631),(19, 14, -36106591631286),(18, 3, -41603105623990),(17, 37, -144246142070707),(16, 8, -121422496476585),(15, 18, -326216552652938),(14, 5, -91301642929125),(13, 5, -131498392396325),(12, 2, -50788070204594),(11, 11, -40200271663028),(10, 3, -41688006071335),(9, 8, -136880016104338),(8, 2, -23497624036740),(7, 3, -51769150569675),(6, 1, -13021940528689),(5, 3, -71867525303275),(4, 1, -18046534212089),(3, 2, -46344031641074),(2, 1, -17844090679531),(1, 1, -18057854271735),(0, 1, -17849750709354)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,17,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨9,57,[]⟩,⟨11,13,[]⟩,⟨13,22,[]⟩]
def batchB008 : List Choice := [⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB005 batchB008))⟩
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB005 passB008))
end NOTTKernel.R00920

namespace NOTTKernel.R00920
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00920
