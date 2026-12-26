import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,15,21,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048259791544,[],[[337628571273100000,4,1,2],[324742857453800000,4,5,6],[3247428574538000000,27,8688],[128857138193000000,21],[60324739430000000,1,0],[60324739430000000,1,1],[60324739430000000,1,2],[60324739430000000,1,3],[60324739430000000,1,4],[60324739430000000,1,5],[60324739430000000,1,6],[60324739430000000,1,7]]⟩
def wire : List Int := (([8,6,-26467497909393,23,0,0,0,3799196242351,-19484571447228,0,1,1,0,3910100230102,-19484571447228,1,0,-110903987751,2,1,1,42227317598,0,1,0,3756968924753,3,2,1,153131305349,0,2,2,-221807975502,1,7513937849506,5,2,1,7034559869004,-19484571447228,1,1,-6248919277804,7,3,1,3277590944251] ++ [0,2,5,11270906774259,3,-9373378916706,9,2,1,3904067756159,-19484571447228,1,1,12064947886,11,3,1,147098831406,0,2,9,11270906774259,3,18097421829,13,3,1,7028527395061,-19484571447228,2,9,-9373378916706,5,18097421829,15,4,1,3507971270535,0,3,13,14082224498104,11,-13443489756516,7,-921521305136,21,3]) ++ ([1,7264940195288,-19484571447228,1,5,-691140978852,23,4,1,3507971270535,0,2,21,15027875699012,7,-921521305136,29,4,1,7258907721345,-19484571447228,2,21,24129895772,13,-921521305136,31,5,1,3738351596819,0,3,29,17602780622630,23,-1151901631420,15,-1151901631420,47,5,1,18097421828,0,1,15,17449369243535,63,6] ++ ([1,248477748112,0,2,47,-1382281957704,31,20939243092242,85,4,1,10269923495657,-19484571447228,1,21,-12019933201476,87,5,1,6512954570904,0,2,85,18784844623765,23,-15024916501845,93,5,1,10263891021714,-19484571447228,2,85,30162369715,29,-15024916501845,95,6,1,6743334897188,0,3,93,21123336747156,87,-1382281957704,31,-18029899802214] ++ [127,7,1,3253461048481,0,2,95,24429116940949,63,-21034883102583,223,7,1,3489873848707,0,1,95,22774227339367,255,8,1,0,0,2,223,27918990789656,127,26027688387848])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,223,255],23,255,-26467497909393,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3799196242351,-19484571447228,11169661185660,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,223,255]⟩] [⟨1,3910100230102,-19484571447228,15148438085915,[(0, -110903987751)],[1,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,42227317598,0,7412692260907,[(0, 3756968924753)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] (HAppend.hAppend [⟨3,153131305349,0,7634500236409,[(2, -221807975502),(1, 7513937849506)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7034559869004,-19484571447228,31409278040219,[(1, -6248919277804)],[5,7,13,15,21,23,29,31,47,63,85,87,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3277590944251,0,20138371265960,[(5, 11270906774259),(3, -9373378916706)],[7,15,23,31,47,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3904067756159,-19484571447228,18887309588839,[(1, 12064947886)],[9,11,13,15,29,31,47,63,93,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,147098831406,0,7616402814580,[(9, 11270906774259),(3, 18097421829)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7028527395061,-19484571447228,35142117069200,[(9, -9373378916706),(5, 18097421829)],[13,15,29,31,47,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3507971270535,0,21059892571096,[(13, 14082224498104),(11, -13443489756516),(7, -921521305136)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,7264940195288,-19484571447228,39808022445099,[(5, -691140978852)],[21,23,29,31,63,85,87,93,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3507971270535,0,24780146746087,[(21, 15027875699012),(7, -921521305136)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,7258907721345,-19484571447228,43534829000137,[(21, 24129895772),(13, -921521305136)],[29,31,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,3738351596819,0,25932048377507,[(29, 17602780622630),(23, -1151901631420),(15, -1151901631420)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,18097421828,0,3610523327561,[(15, 17449369243535)],[47,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,248477748112,0,4992805285265,[(47, -1382281957704),(31, 20939243092242)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨16,10269923495657,-19484571447228,67859367994858,[(21, -12019933201476)],[85,87,93,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6512954570904,0,49074523371093,[(85, 18784844623765),(23, -15024916501845)],[87,95,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,10263891021714,-19484571447228,71580142075953,[(85, 30162369715),(29, -15024916501845)],[93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6743334897188,0,50456805328797,[(93, 21123336747156),(87, -1382281957704),(31, -18029899802214)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3253461048481,0,26027688387848,[(95, 24429116940949),(63, -21034883102583)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,3489873848707,0,27918990789656,[(95, 22774227339367)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 27918990789656),(127, 26027688387848)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,47,63,85,87,93,95,127,223]⟩
def initial : Sparse.Cells := [(22, 71, 430262153912785),(21, 24, -423254190215188),(20, 47, -1039840789052627),(19, 24, -969835646359996),(18, 4, -272607582767391),(17, 5, -190408340350968),(16, 1, -65022966802504),(15, 23, -172501637915998),(14, 8, -83640579440553),(13, 15, -391891449197443),(12, 3, -162540028829067),(11, 4, -103555123612077),(10, 1, -53003033601028),(9, 8, -223235533388833),(8, 2, -107718082513539),(7, 3, -57256036339121),(6, 1, -46050908396486),(5, 3, -82299973241881),(4, 1, -52311892622176),(3, 2, -41996801007780),(2, 1, -22710528984640),(1, 1, -46062973344372),(0, 1, -45952069356621)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,121,[]⟩]
def batchB001 : List Choice := [⟨3,56,[]⟩,⟨5,33,[]⟩]
def batchB003 : List Choice := [⟨7,11,[]⟩,⟨9,60,[]⟩,⟨11,18,[]⟩]
def batchB006 : List Choice := [⟨13,15,[]⟩,⟨15,6,[]⟩,⟨21,5,[]⟩,⟨23,0,[]⟩,⟨29,3,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 14, 8256614150540528756813815240323861577099273240866564018677047072524374935200832585617538897871522748657512985837280619108997684028489650623721209594641724949848270394249807613154174377212399845772751101781082710450371239513618064979155292214882719743629033862875322410467751611322695996147942975227444844204567265231561174478174141649181262053180448441691191828729978177913781810172921285207483212454955782677030179547083227171356756889329520198606799689718138412776540982998326486693419945077334038)] 9 19504660346160166724792489986)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 11, 24399479133804181001887926543871504233078531325437269768524323590556219950550582541310077626336242001937210362340714534138098829048882102559268492382667762961198306743695099586807473603246342017259246102700042315392004206792135628655006436435340706964143570883386390676666287805891243579801059487698259767645950583968546035430154252978619045754598115148972879892946402733242080319428320100374)] 2 129071),(Sparse.frame 127 [(18014398509481984, 14, 8256614150540528756813815240323861577099273240866564018677047072524374935200832585617538897871522748657512985837280619108997684028489650623721209594641724949848270394249807613154174377212399845772751101781082710450371239513618064979155292214882719743629033862875322410467751611322695996147942975227444844204567265231561174478174141649181262053180448441691191828729978177913781810172921285207483212454955782677030179547083227171356756889329520198606799689718138412776540982998326486693419945077334038)] 6 2270641311323289611)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R03600

namespace NOTTKernel.R03600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,15,21,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03600
