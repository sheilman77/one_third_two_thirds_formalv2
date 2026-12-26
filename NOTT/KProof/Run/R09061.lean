import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10064633309776,[],[[50000000000000000,7,5,6],[29775760937610000000,1,8],[2029605385103000000000,5,6,8],[71814788640000000,1,0],[71814788640000000,1,1],[71814788640000000,1,2],[71814788640000000,1,3],[71814788640000000,1,4],[71814788640000000,1,5],[71814788640000000,1,6],[71814788640000000,1,7]]⟩
def wire : List Int := (([9,7,-29518606070573,26,0,0,0,3035027924673,0,0,1,1,0,3027846445809,0,1,0,7181478864,2,1,0,3027846445809,0,1,0,7181478864,3,2,1,3020664966945,0,2,2,14362957728,1,14362957728,5,2,1,6293020352048,0,1,1,-6530347812478,7,3,1,6285838873184] ++ ([0,2,5,21544436592,3,-9795521718717,11,3,1,3013483488081,0,1,3,21544436592,15,4,1,6278657394320,0,2,11,-13060695624956,7,28725915456,21,3,1,6285838873184,0,1,5,21544436592,23,4,1,6278657394320,0,2,21,28725915456,7,28725915456,31,5,1,6271475915456,0,2] ++ [23,35907394320,15,35907394320,47,5,1,28725915456,0,1,15,31249657394320,63,6,1,21544436592,0,2,47,43088873184,31,37499588873184,69,3,1,7226628102978,0,1,5,-2800823252790,71,4,1,7219446624114,0,2,69,28725915456,7,-3734431003720,79,5,1,7212265145250,0,2,71,35907394320])) ++ ([15,-4668038754650,85,4,1,7219446624114,0,2,69,28725915456,21,-3734431003720,87,5,1,7212265145250,0,3,85,35907394320,71,35907394320,23,-4668038754650,95,6,1,7205083666386,0,3,87,43088873184,79,43088873184,31,-5601646505580,111,6,1,962333666386,0,2,79,37499588873184,47,-5601646505580,127,7] ++ ([1,955152187522,0,3,111,50270352048,95,43749520352048,63,-6535254256510,159,6,1,6264294436592,0,1,31,43088873184,191,7,1,14362957728,0,2,159,43749520352048,63,50270352048,223,7,1,7197902187522,0,2,159,-6535254256510,95,50270352048,255,8,1,947970708658,0,3,223,49999451830912,191,-7468862007440] ++ [127,57451830912,511,9,1,0,0,1,255,8531736377922])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,511],26,511,-29518606070573,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3035027924673,0,19388284238262,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,3027846445809,0,19381102759398,[(0, 7181478864)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,511]⟩] [⟨2,3027846445809,0,19381102759398,[(0, 7181478864)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,3020664966945,0,19366739801670,[(2, 14362957728),(1, 14362957728)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6293020352048,0,32456161342082,[(1, -6530347812478)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6285838873184,0,32434616905490,[(5, 21544436592),(3, -9795521718717)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,3013483488081,0,19345195365078,[(3, 21544436592)],[11,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6278657394320,0,32405890990034,[(11, -13060695624956),(7, 28725915456)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6285838873184,0,38677366905490,[(5, 21544436592)],[21,23,31,63,85,87,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6278657394320,0,38648640990034,[(21, 28725915456),(7, 28725915456)],[23,31,63,87,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6271475915456,0,38612733595714,[(23, 35907394320),(15, 35907394320)],[31,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,28725915456,0,1156233595714,[(15, 31249657394320)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,21544436592,0,1113144722530,[(47, 43088873184),(31, 37499588873184)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,7226628102978,0,46203680743842,[(5, -2800823252790)],[69,71,79,85,87,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,7219446624114,0,46174954828386,[(69, 28725915456),(7, -3734431003720)],[71,79,87,95,111,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,7212265145250,0,46139047434066,[(71, 35907394320),(15, -4668038754650)],[79,95,111,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,7219446624114,0,52417704828386,[(69, 28725915456),(21, -3734431003720)],[85,87,95,127,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,7212265145250,0,52381797434066,[(85, 35907394320),(71, 35907394320),(23, -4668038754650)],[87,95,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,7205083666386,0,52338708560882,[(87, 43088873184),(79, 43088873184),(31, -5601646505580)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,962333666386,0,8639458560882,[(79, 37499588873184),(47, -5601646505580)],[111,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,955152187522,0,8589188208834,[(111, 50270352048),(95, 43749520352048),(63, -6535254256510)],[127,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,6264294436592,0,44812394722530,[(31, 43088873184)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,14362957728,0,1062874370482,[(159, 43749520352048),(63, 50270352048)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,7197902187522,0,58531188208834,[(159, -6535254256510),(95, 50270352048)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,947970708658,0,8531736377922,[(223, 49999451830912),(191, -7468862007440),(127, 57451830912)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨25,0,0,0,[(255, 8531736377922)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(25, 116, 813571493436080),(24, 116, -176109926402872),(23, 37, -1605745718517609),(22, 23, -10352733421767),(21, 9, -349391395142539),(20, 56, -241424668567192),(19, 14, -121266052461912),(18, 28, -1198944604923824),(17, 10, -412158515769950),(16, 2, -78568528712836),(15, 9, -387410764192955),(14, 4, -164622557425672),(13, 1, -38842595656977),(12, 14, -55410806376332),(11, 5, -43343355599713),(10, 9, -349779195001195),(9, 4, -150510718978762),(8, 1, -36020227967595),(7, 5, -199591642571313),(6, 2, -58951034394778),(5, 3, -114605394672991),(4, 1, -36041772404187),(3, 2, -58994123267962),(2, 1, -29511424591709),(1, 1, -29511424591709),(0, 1, -29518606070573)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨11,15,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩]
def batchB013 : List Choice := [⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R09061

namespace NOTTKernel.R09061
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09061
