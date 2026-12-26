import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061712464136,[],[[50000000000000000,7,4,5],[28099342605890000000,1,7],[2197779797428000000000,5,5,7],[77140580170000000,1,0],[77140580170000000,1,1],[77140580170000000,1,2],[77140580170000000,1,3],[77140580170000000,1,4],[77140580170000000,1,5],[77140580170000000,1,6]]⟩
def wire : List Int := (([8,2,-24924666145973,25,0,0,0,2863932666708,0,0,1,1,0,2856218608691,0,1,0,7714058017,2,1,1,6296748406119,0,1,0,-3432815739411,3,2,1,6289034348102,0,2,2,15428116034,1,-6865631478822,5,2,1,2848504550674,0,1,1,15428116034,7,3,1,6281320290085] ++ ([0,2,5,-10298447218233,3,23142174051,9,2,1,2848504550674,0,1,1,15428116034,11,3,1,6281320290085,0,2,9,-10298447218233,3,23142174051,13,3,1,2840790492657,0,2,9,23142174051,5,23142174051,15,4,1,6273606232068,0,3,13,-13731262957644,11,30856232068,7,30856232068,23,4] ++ [1,30856232068,0,1,7,25001856232068,31,5,1,23142174051,0,2,23,38570290085,15,31252320290085,34,2,1,6893474753246,0,1,2,-1193452694254,35,3,1,6885760695229,0,2,34,23142174051,3,-1790179041381,39,4,1,6878046637212,0,2,35,30856232068,7,-2386905388508,43,4,1,6878046637212])) ++ ([0,2,35,30856232068,11,-2386905388508,47,5,1,6870332579195,0,3,43,38570290085,39,38570290085,15,-2983631735635,55,5,1,627582579195,0,2,39,31252320290085,23,-2983631735635,63,6,1,619868521178,0,3,55,46284348102,47,37502784348102,31,-3580358082762,77,4,1,2833076434640,0,1,13,30856232068] ++ ([79,5,1,6265892174051,0,2,77,-17164078697055,15,38570290085,95,6,1,15428116034,0,2,79,37502784348102,31,46284348102,111,6,1,6862618521178,0,2,79,-3580358082762,47,46284348102,127,7,1,612154463161,0,3,111,43753248406119,95,-4177084429889,63,53998406119,255,8,1,0,0,1] ++ [127,4897235705288])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,255],25,255,-24924666145973,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2863932666708,0,15531557101472,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,255]⟩] [⟨1,2856218608691,0,15523843043455,[(0, 7714058017)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,6296748406119,0,25845432435739,[(0, -3432815739411)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,6289034348102,0,25830004319705,[(2, 15428116034),(1, -6865631478822)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2848504550674,0,15508414927421,[(1, 15428116034)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6281320290085,0,25806862145654,[(5, -10298447218233),(3, 23142174051)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2848504550674,0,18310635129993,[(1, 15428116034)],[9,11,13,15,31,43,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6281320290085,0,32049612145654,[(9, -10298447218233),(3, 23142174051)],[11,15,31,43,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2840790492657,0,18287492955942,[(9, 23142174051),(5, 23142174051)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6273606232068,0,32018755913586,[(13, -13731262957644),(11, 30856232068),(7, 30856232068)],[15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,30856232068,0,805005913586,[(7, 25001856232068)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,23142174051,0,766435623501,[(23, 38570290085),(15, 31252320290085)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6893474753246,0,36303837155713,[(2, -1193452694254)],[34,35,39,43,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6885760695229,0,36280694981662,[(34, 23142174051),(3, -1790179041381)],[35,39,43,47,55,63,111,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6878046637212,0,36249838749594,[(35, 30856232068),(7, -2386905388508)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6878046637212,0,42492588749594,[(35, 30856232068),(11, -2386905388508)],[43,47,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6870332579195,0,42454018459509,[(43, 38570290085),(39, 38570290085),(15, -2983631735635)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,627582579195,0,4997518459509,[(39, 31252320290085),(23, -2983631735635)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,619868521178,0,4951234111407,[(55, 46284348102),(47, 37502784348102),(31, -3580358082762)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨19,2833076434640,0,21058856926446,[(13, 30856232068)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,6265892174051,0,38222935623501,[(77, -17164078697055),(15, 38570290085)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,15428116034,0,720151275399,[(79, 37502784348102),(31, 46284348102)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6862618521178,0,48650484111407,[(79, -3580358082762),(47, 46284348102)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,612154463161,0,4897235705288,[(111, 43753248406119),(95, -4177084429889),(63, 53998406119)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 4897235705288)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127]⟩
def initial : Sparse.Cells := [(24, 91, 544764942252565),(23, 91, 99116493071357),(22, 30, -1068338870368600),(21, 21, -13497758135904),(20, 10, -351305446680020),(19, 2, -49695051131606),(18, 40, -46085493824800),(17, 9, -37288988420350),(16, 20, -682155529823000),(15, 6, -195579259471978),(14, 6, -195579259471978),(13, 3, -93232787824477),(12, 1, -29550934579638),(11, 11, -37729282766026),(10, 3, -20272755481977),(9, 8, -267590800474984),(8, 2, -49756763595742),(7, 3, -95278324178181),(6, 1, -24901523971922),(5, 3, -95278324178181),(4, 1, -24901523971922),(3, 2, -60124637336128),(2, 1, -28357481885384),(1, 1, -24916952087956),(0, 1, -24924666145973)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,17,[]⟩,⟨7,10,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,21,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R03734

namespace NOTTKernel.R03734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03734
