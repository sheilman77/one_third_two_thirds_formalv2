import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004831477048,[],[[828385899814500000,0,4,5],[85807050092750000000,25,7,20,173],[6039346310000000,1,0],[6039346310000000,1,1],[6039346310000000,1,2],[6039346310000000,1,3],[6039346310000000,1,4],[6039346310000000,1,5],[6039346310000000,1,6],[6039346310000000,1,7]]⟩
def wire : List Int := ([8,1,-17637255879233,16,0,0,0,1720972478903,0,0,1,1,1,1720368544272,0,1,0,603934631,2,1,1,1720368544272,0,1,0,603934631,3,2,1,1719764609641,0,2,2,1207869262,1,1207869262,5,2,1,1719764609641,0,1,1,1207869262,7,3,1,1719160675010] ++ ([0,2,5,1811803893,3,1811803893,11,3,1,1719160675010,0,1,3,1811803893,15,4,1,1718556740379,0,2,11,2415738524,7,2415738524,21,3,1,1719160675010,0,1,5,1811803893,23,4,1,1718556740379,0,2,21,2415738524,7,2415738524,31,5,1,1717952805748,0,2] ++ [23,3019673155,15,3019673155,47,5,1,1717952805748,0,1,15,8286878671300,63,6,1,1717348871117,0,2,47,3623607786,31,3623607786,111,6,1,1717348871117,0,1,47,3623607786,127,7,1,1716744936486,0,2,111,4227542417,63,4227542417,255,8,1,0,0,1,127,13733959491888]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,255],16,255,-17637255879233,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1720972478903,0,13750869661556,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,255]⟩] (HAppend.hAppend [⟨1,1720368544272,0,13750265726925,[(0, 603934631)],[1,3,5,7,11,15,21,23,31,47,63,111,127,255]⟩] [⟨2,1720368544272,0,13750265726925,[(0, 603934631)],[2,3,7,11,15,23,31,47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1719764609641,0,13749057857663,[(2, 1207869262),(1, 1207869262)],[3,7,11,15,23,31,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1719764609641,0,13749057857663,[(1, 1207869262)],[5,7,15,21,23,31,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1719160675010,0,13747246053770,[(5, 1811803893),(3, 1811803893)],[7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1719160675010,0,13747246053770,[(3, 1811803893)],[11,15,31,47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1718556740379,0,13744830315246,[(11, 2415738524),(7, 2415738524)],[15,31,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1719160675010,0,13747246053770,[(5, 1811803893)],[21,23,31,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1718556740379,0,13744830315246,[(21, 2415738524),(7, 2415738524)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1717952805748,0,13741810642091,[(23, 3019673155),(15, 3019673155)],[31,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1717952805748,0,13741810642091,[(15, 8286878671300)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1717348871117,0,13738187034305,[(47, 3623607786),(31, 3623607786)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,1717348871117,0,13738187034305,[(47, 3623607786)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1716744936486,0,13733959491888,[(111, 4227542417),(63, 4227542417)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 13733959491888)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127]⟩
def initial : Sparse.Cells := [(15, 19, 8997251845587),(14, 19, -251947978500285),(13, 5, -46703571269185),(12, 14, -205324730537023),(11, 5, -46721689308115),(10, 9, -158653771737912),(9, 4, -70524866131692),(8, 1, -17633632271447),(7, 5, -88156082664615),(6, 2, -35267264542894),(5, 3, -52900896814341),(4, 1, -17635444075340),(3, 2, -35270888150680),(2, 1, -17636651944602),(1, 1, -17636651944602),(0, 1, -17637255879233)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07295

namespace NOTTKernel.R07295
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07295
