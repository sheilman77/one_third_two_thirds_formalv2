import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,75],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10074961228808,[],[[49560497386800000,7,5,6],[2154020601139000000000,5,6,7],[43950261320000,12,4,6],[142298969943050000000,25,7,20,173],[93701536010000000,1,0],[93701536010000000,1,1],[93701536010000000,1,2],[93701536010000000,1,3],[93701536010000000,1,4],[93701536010000000,1,5],[93701536010000000,1,6],[93701536010000000,1,7]]⟩
def wire : List Int := (([8,1,-23345912113999,23,0,0,0,2920940627668,0,0,1,1,1,2911570474067,0,1,0,9370153601,2,1,1,2911570474067,0,1,0,9370153601,3,2,1,2902200320466,0,2,2,18740307202,1,18740307202,5,2,1,2902200320466,0,1,1,18740307202,7,3,1,2892830166865] ++ [0,2,5,28110460803,3,28110460803,11,3,1,6278676930553,0,1,3,-10129429830261,15,4,1,6269306776952,0,2,11,37480614404,7,-13505906440348,21,3,1,2848879905545,0,1,5,159961244763,23,4,1,2839509751944,0,2,21,37480614404,7,213281659684,31,5,1,6215986362031,0,2]) ++ ([23,-16882383050435,15,266602074605,47,5,1,72060722123,0,1,15,30986230274145,63,6,1,18740307202,0,2,47,319922489526,31,37183476328974,75,4,1,6961265574674,0,1,11,-2730354576484,79,5,1,6951895421073,0,2,75,46850768005,15,-3412943220605,95,6,1,6898575006152,0,2,79,319922489526] ++ ([31,-4095531864726,111,6,1,754649366244,0,2,79,37183476328974,47,-4095531864726,127,7,1,701328951323,0,3,111,373242904447,95,43380722383803,63,-4778120508847,203,5,1,6259936623351,0,1,75,3506644756615,207,6,1,6250566469750,0,2,203,56220921606,79,4207973707938,223,7,1,6197246054829,0,2] ++ [207,373242904447,95,4909302659261,239,7,1,53320414921,0,2,207,43380722383803,111,4909302659261,255,8,1,0,0,3,239,426563319368,223,49577968438632,127,5610631610584])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255],23,255,-23345912113999,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2920940627668,0,18688978346666,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨1,2911570474067,0,18679608193065,[(0, 9370153601)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2911570474067,0,18679608193065,[(0, 9370153601)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2902200320466,0,18660867885863,[(2, 18740307202),(1, 18740307202)],[3,7,11,15,23,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2902200320466,0,18660867885863,[(1, 18740307202)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2892830166865,0,18632757425060,[(5, 28110460803),(3, 28110460803)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6278676930553,0,32176144479812,[(3, -10129429830261)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6269306776952,0,32138663865408,[(11, 37480614404),(7, -13505906440348)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2848879905545,0,21171084994680,[(5, 159961244763)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2839509751944,0,21133604380276,[(21, 37480614404),(7, 213281659684)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6215986362031,0,38015987430711,[(23, -16882383050435),(15, 266602074605)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,72060722123,0,1152433591263,[(15, 30986230274145)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,18740307202,0,832511101737,[(47, 319922489526),(31, 37183476328974)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,6961265574674,0,42566193075608,[(11, -2730354576484)],[75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6951895421073,0,42519342307603,[(75, 46850768005),(15, -3412943220605)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6898575006152,0,48991353994387,[(79, 319922489526),(31, -4095531864726)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,754649366244,0,5335865978629,[(79, 37183476328974),(47, -4095531864726)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,701328951323,0,5610631610584,[(111, 373242904447),(95, 43380722383803),(63, -4778120508847)],[127,255]⟩] (List.replicate 75 (default : Site))) (HAppend.hAppend [⟨18,6259936623351,0,43863506624777,[(75, 3506644756615)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6250566469750,0,43807285703171,[(203, 56220921606),(79, 4207973707938)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6197246054829,0,49577968438632,[(207, 373242904447),(95, 4909302659261)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,53320414921,0,426563319368,[(207, 43380722383803),(111, 4909302659261)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 426563319368),(223, 49577968438632),(127, 5610631610584)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(22, 88, 648775324972520),(21, 21, 98031077624617),(20, 25, -857303292979179),(19, 9, -302306106131100),(18, 2, -65341882606652),(17, 42, -76006027989974),(16, 12, -49000949609642),(15, 16, -636905215536278),(14, 7, -266532481323226),(13, 2, -72355172119882),(12, 14, -21776648714408),(11, 5, -22275143265604),(10, 9, -335752404857200),(9, 4, -92349588392156),(8, 1, -23157840408433),(7, 5, -177206294636329),(6, 2, -66894462966914),(5, 3, -69869073577179),(4, 1, -23317801653196),(3, 2, -46635603306392),(2, 1, -23336541960398),(1, 1, -23336541960398),(0, 1, -23345912113999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07133

namespace NOTTKernel.R07133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,75],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07133
