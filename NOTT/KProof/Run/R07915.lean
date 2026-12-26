import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043639672032,[],[[8987005625870000,7,5,6],[2042848788823000000000,5,6,7],[4101299437413000,12,4,6],[147857560558850000000,25,7,20,173],[54549590040000000,1,0],[54549590040000000,1,1],[54549590040000000,1,2],[54549590040000000,1,3],[54549590040000000,1,4],[54549590040000000,1,5],[54549590040000000,1,6],[54549590040000000,1,7]]⟩
def wire : List Int := (([8,1,-19939051160113,16,0,0,0,3000790883208,0,0,1,1,1,2995335924204,0,1,0,5454959004,2,1,1,2995335924204,0,1,0,5454959004,3,2,1,2989880965200,0,2,2,10909918008,1,10909918008,5,2,1,2989880965200,0,1,1,10909918008,7,3,1,2984426006196] ++ [0,2,5,16364877012,3,16364877012,15,4,1,5245191860846,0,1,7,-9043063418600,31,5,1,1138437464429,0,1,15,20533771982085,47,5,1,4117664314425,0,1,15,5637637732105,63,6,1,10909918008,0,2,47,24640526378502,31,6765165278526,79,5,1,6154039324196,0,1,15,-4544237316750]) ++ ([95,6,1,2047284927779,0,2,79,24640526378502,31,-5453084780100,111,6,1,5026511777775,0,2,79,6765165278526,47,-5453084780100,127,7,1,919757381358,0,3,111,28747280774919,95,7892692824947,63,-6361932243450,223,7,1,1127527546421,0,1,95,6438301669506,255,8,1,0,0,2,223,9020220371368] ++ [127,7358059050864]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,223,255],16,255,-19939051160113,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3000790883208,0,19284730403449,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨1,2995335924204,0,19279275444445,[(0, 5454959004)],[1,3,5,7,15,31,47,63,79,95,111,127,223,255]⟩] [⟨2,2995335924204,0,19279275444445,[(0, 5454959004)],[2,3,7,15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2989880965200,0,19268365526437,[(2, 10909918008),(1, 10909918008)],[3,7,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2989880965200,0,19268365526437,[(1, 10909918008)],[5,7,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2984426006196,0,19252000649425,[(5, 16364877012),(3, 16364877012)],[7,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5245191860846,0,28295064068025,[(7, -9043063418600)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1138437464429,0,7761292085940,[(15, 20533771982085)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4117664314425,0,25636653185916,[(15, 5637637732105)],[47,63,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,10909918008,0,996126807414,[(47, 24640526378502),(31, 6765165278526)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6154039324196,0,39891278254313,[(15, -4544237316750)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2047284927779,0,15250751875811,[(79, 24640526378502),(31, -5453084780100)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5026511777775,0,36105339825783,[(79, 6765165278526),(47, -5453084780100)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,919757381358,0,7358059050864,[(111, 28747280774919),(95, 7892692824947),(63, -6361932243450)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨14,1127527546421,0,9020220371368,[(95, 6438301669506)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 9020220371368),(127, 7358059050864)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(15, 24, 103088811944175),(14, 6, -29535570139887),(13, 18, -53942003059698),(12, 6, -166479866206791),(11, 6, -68165380156923),(10, 3, -100480866424317),(9, 6, -965004834480),(8, 3, -69935241277752),(7, 3, -25246838527812),(6, 3, -86848154474067),(5, 3, -59718964218267),(4, 1, -19922686283101),(3, 2, -39845372566202),(2, 1, -19933596201109),(1, 1, -19933596201109),(0, 1, -19939051160113)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07915

namespace NOTTKernel.R07915
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07915
