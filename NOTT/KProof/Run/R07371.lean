import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000043971802,[],[[831060629588600000,0,0,1],[10044189422100000,0,3,4],[127798528881800000,0,5,6],[383028473800000,4,5,6],[15356811816850000000,25,6,20,157],[62816860000000,1,0],[62816860000000,1,1],[62816860000000,1,2],[62816860000000,1,3],[62816860000000,1,4],[62816860000000,1,5],[62816860000000,1,6]]⟩
def wire : List Int := ([7,1,-5642996028287,15,0,0,0,307180208137,0,0,1,1,1,307173926451,0,1,0,6281686,2,1,1,307173926451,0,1,0,8310612577572,3,2,1,307167644765,0,2,2,12563372,1,12563372,5,2,1,307167644765,0,1,1,12563372,7,3,1,307161363079] ++ ([0,2,5,18845058,3,18845058,11,3,1,307161363079,0,1,3,18845058,15,4,1,307433926122,0,2,11,-1090252172,7,-1090252172,23,4,1,307433926122,0,1,7,99351642049,31,5,1,307706489165,0,2,23,-1362815215,15,-1362815215,47,5,1,303318514970,0,1] ++ [15,20577055760,63,6,1,303591078013,0,2,47,-1635378258,31,24692466912,87,5,1,3842848109,0,1,23,2795940678883,95,6,1,4115411152,0,2,87,-1635378258,31,3099531756896,127,7,1,0,0,2,95,28807878064,63,2125137546091]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,87,95,127],15,127,-5642996028287,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,307180208137,0,2143026661537,[],[0,1,2,3,5,7,11,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend [⟨1,307173926451,0,2143020379851,[(0, 6281686)],[1,3,5,7,11,15,23,31,47,63,87,95,127]⟩] [⟨2,307173926451,0,2143020379851,[(0, 8310612577572)],[2,3,7,11,15,23,31,47,63,87,95,127]⟩])) (HAppend.hAppend [⟨3,307167644765,0,2143007816479,[(2, 12563372),(1, 12563372)],[3,7,11,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,307167644765,0,2143007816479,[(1, 12563372)],[5,7,15,23,31,47,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,307161363079,0,2142988971421,[(5, 18845058),(3, 18845058)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,307161363079,0,2142988971421,[(3, 18845058)],[11,15,31,47,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,307433926122,0,2144079223593,[(11, -1090252172),(7, -1090252172)],[15,31,47,63,95,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,307433926122,0,2148467197788,[(7, 99351642049)],[23,31,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,307706489165,0,2149830013003,[(23, -1362815215),(15, -1362815215)],[31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,303318514970,0,2123502167833,[(15, 20577055760)],[47,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,303591078013,0,2125137546091,[(47, -1635378258),(31, 24692466912)],[63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,3842848109,0,27172499806,[(23, 2795940678883)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4115411152,0,28807878064,[(87, -1635378258),(31, 3099531756896)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,0,0,0,[(95, 28807878064),(63, 2125137546091)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,47,63,87,95]⟩
def initial : Sparse.Cells := [(14, 24, 1635555337027),(13, 11, 4928809490420),(12, 3, 67608244169),(11, 13, -31236928911280),(10, 5, -11496145081143),(9, 8, -19930146674143),(8, 3, -8320213792480),(7, 5, -11599030359943),(6, 2, -2975310380456),(5, 3, -8618268718627),(4, 1, -5642977183229),(3, 2, -2975348070572),(2, 1, 2667616549285),(1, 1, -5642989746601),(0, 1, -5642996028287)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,65,80,81,82,83,84,85,86,87,88,89,90,91]
def hB000P00000_2 : List Nat := [108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,135,155,156,157,158,159,160,161,162,163,164,165,180,183,185,186,187,188,189,190,191,192]
def hB000P00000_3 : List Nat := [193,194]
def batchB000 : List Choice := [⟨1,197,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,21,[]⟩,⟨7,6,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 68748763956205544551683013157134571234039996942032854181125154782757060218745354671514721465362387046631201499987613612503863893347704972149183344476102531227103338553602794476373574654815506909340203833189470949464122295602123248075332214575423851904038416357577757730538445561487066878996668622941097357694500972015779324206567077160212813444611495809502224164836191272297763083957736565242156228105529726398437079162417166)] 11 112972402217521436941990670188419073)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 9, 5747297155919042040231727455874961250536238292148125008149043945780170297737446176496953461594434056021647040856213059598510801520699646568593310982894195410143475312689112472204181682682101749537956265640456748426732719383232083992329921289775666985256614451669575118445768029701788196456901818252931086)] 5 1108711577794575),(Sparse.frame 126 [(2251799813685248, 13, 72948196007622810199367732115521272583731411787492250496570154985385765767699311157060438184243644826185841217452196097585123414799578147758876002887851371324426994325740383951661269722934613145739634386126161788245739564134876144070916092233912027185653966749945977001086632466563106513677659561794552559192860721293123449445269081203814966588076782160070157151826632642216283428841273034948060862693867816623920845322564538850244550856718)] 7 6421737578962247251979),(Sparse.frame 127 [(562949953421312, 13, 68748763956205544551683013157134571234039996942032854181125154782757060218745354671514721465362387046631201499987613612503863893347704972149183344476102531227103338553602794476373574654815506909340203833189470949464122295602123248075332214575423851904038416357577757730538445561487066878996668622941097357694500972015779324206567077160212813444611495809502224164836191272297763083957736565242156228105529726398437079162417166)] 10 55162305770274139131831381927939)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 119 [(562949953421312, 3, 1363107499115446277308643257694217405660792117537130320008718578188935437263984541469459203256334)] 1 87)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 197 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07371

namespace NOTTKernel.R07371
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07371
