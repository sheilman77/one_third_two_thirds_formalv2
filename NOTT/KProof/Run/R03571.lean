import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,13,45],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015457303849,[],[[325065384290900000,4,1,2],[337467307854600000,4,4,5],[124019235637000000000,5,3,5],[32528620291730000000,1,6],[22081862640000000,1,0],[22081862640000000,1,1],[22081862640000000,1,2],[22081862640000000,1,3],[22081862640000000,1,4],[22081862640000000,1,5]]⟩
def wire : List Int := (([7,6,-24681727645607,22,0,0,0,3502758746517,0,0,1,1,0,3861217395654,0,1,0,-358458649137,2,1,1,13249117581,0,1,0,3489509628936,3,2,1,371707766718,0,2,2,-716917298274,1,6979019257872,5,2,1,7118691652655,0,1,1,-6514948514002,7,3,1,3629182023719] ++ [0,2,5,10468528886808,3,-9772422771003,9,2,1,3610970738116,0,1,1,500493315076,11,3,1,121461109180,0,2,9,10468528886808,3,750739972614,13,3,1,7114121195236,0,2,9,-10509451371360,5,13711372257,15,4,1,3624611566300,0,3,13,13958038515744,11,-14012601828480,7,18281829676,21,3]) ++ ([1,3496134187727,0,1,5,10867672394784,23,4,1,6624558791,0,2,21,13958038515744,7,14490229859712,29,4,1,3491563730308,0,2,21,18281829676,13,14490229859712,31,5,1,2054101372,0,3,29,17447548144680,23,22852287095,15,18112787324640,45,4,1,10364929123037,0,1,13,-13003231711204,47,5] ++ ([1,6875419494101,0,2,45,17447548144680,15,-16254039639005,61,5,1,6742371658109,0,2,45,18112787324640,29,-16254039639005,63,6,1,3252862029173,0,3,61,20937057773616,47,21735344789568,31,-19504847566806,109,5,1,7112067093864,0,1,45,16264310145865,111,6,1,3622557464928,0,2,109,20937057773616,47,19517172175038] ++ [125,6,1,3489509628936,0,2,109,21735344789568,61,19517172175038,127,7,1,0,0,3,125,24426567402552,111,25357902254496,63,22770034204211])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,109,111,125,127],22,127,-24681727645607,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3502758746517,0,10778438343871,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,109,111,125,127]⟩] [⟨1,3861217395654,0,14984865271081,[(0, -358458649137)],[1,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,109,111,125,127]⟩]) (HAppend.hAppend [⟨2,13249117581,0,7288928714935,[(0, 3489509628936)],[2,3,7,11,15,23,31,47,63,111,127]⟩] (HAppend.hAppend [⟨3,371707766718,0,8005846013209,[(2, -716917298274),(1, 6979019257872)],[3,7,11,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7118691652655,0,28113749835028,[(1, -6514948514002)],[5,7,13,15,21,23,29,31,45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3629182023719,0,17778268784212,[(5, 10468528886808),(3, -9772422771003)],[7,15,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3610970738116,0,17833901020373,[(1, 500493315076)],[9,11,13,15,29,31,45,47,61,63,109,111,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,121461109180,0,7365372133565,[(9, 10468528886808),(3, 750739972614)],[11,15,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7114121195236,0,35202964641797,[(9, -10509451371360),(5, 13711372257)],[13,15,29,31,45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3624611566300,0,21377973962045,[(13, 13958038515744),(11, -14012601828480),(7, 18281829676)],[15,31,47,63,111,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,3496134187727,0,17246077440244,[(5, 10867672394784)],[21,23,29,31,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,6624558791,0,3288038924500,[(21, 13958038515744),(7, 14490229859712)],[23,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,3491563730308,0,20712734782085,[(21, 18281829676),(13, 14490229859712)],[29,31,61,63,125,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,2054101372,0,3265186637405,[(29, 17447548144680),(23, 22852287095),(15, 18112787324640)],[31,63,127]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,10364929123037,0,61819879302467,[(13, -13003231711204)],[45,47,61,63,109,111,125,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6875419494101,0,44505378993779,[(45, 17447548144680),(15, -16254039639005)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,6742371658109,0,43707091977827,[(45, 18112787324640),(29, -16254039639005)],[61,63,125,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3252862029173,0,22770034204211,[(61, 20937057773616),(47, 21735344789568),(31, -19504847566806)],[63,127]⟩]) (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨18,7112067093864,0,46161912192120,[(45, 16264310145865)],[109,111,125,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3622557464928,0,25357902254496,[(109, 20937057773616),(47, 19517172175038)],[111,127]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨20,3489509628936,0,24426567402552,[(109, 21735344789568),(61, 19517172175038)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,0,0,0,[(125, 24426567402552),(111, 25357902254496),(63, 22770034204211)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,45,47,61,63,109,111,125]⟩
def initial : Sparse.Cells := [(21, 49, 197318184039441),(20, 7, -82424724593908),(19, 12, -224556016720839),(18, 2, -60068410918195),(17, 30, -654082899643958),(16, 5, -163412864130039),(15, 10, -401533443100256),(14, 2, -92597031209925),(13, 15, -118602615675333),(12, 3, -58279288652379),(11, 4, -43860488134843),(10, 1, -20687462413962),(9, 8, -213799191067651),(8, 2, -66590567787517),(7, 3, -52539986499449),(6, 1, -24539692979668),(5, 3, -80601753815761),(4, 1, -31555134808746),(3, 2, -39970302351817),(2, 1, -21192218016671),(1, 1, -25040186294744),(0, 1, -24681727645607)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,87,[79]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩,⟨5,10,[]⟩,⟨7,12,[]⟩,⟨9,9,[]⟩,⟨11,8,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩]
def batchB009 : List Choice := [⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R03571

namespace NOTTKernel.R03571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,13,45],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03571
