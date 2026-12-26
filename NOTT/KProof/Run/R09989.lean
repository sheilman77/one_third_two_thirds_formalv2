import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,15,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003768824592,[],[[595183284273000000,0,1,2],[374915087931200000,0,4,5],[2996444153900000000,1,5],[6281374320000000,1,0],[6281374320000000,1,1],[6281374320000000,1,2],[6281374320000000,1,3],[6281374320000000,1,4]]⟩
def wire : List Int := ([6,7,-5456294571338,12,0,0,0,302785102550,0,0,1,1,0,302156965118,0,1,0,628137432,2,1,0,302156965118,0,1,0,628137432,3,2,1,301528827686,0,2,2,1256274864,1,1256274864,5,2,1,301528827686,0,1,1,5953089117594,7,3,1,300900690254] ++ ([0,2,5,1884412296,3,1884412296,13,3,1,300900690254,0,1,5,1884412296,15,4,1,300272552822,0,2,13,2512549728,7,2512549728,31,5,1,299644415390,0,1,15,3140687160,39,4,1,1256274864,0,1,7,4947728540872,47,5,1,628137432,0,2,39,3140687160] ++ [15,5247372956262,63,6,1,0,0,2,47,3768824592,31,1797866492340]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,31,39,47,63],12,63,-5456294571338,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,302785102550,0,1807288553820,[],[0,1,2,3,5,7,13,15,31,39,47,63]⟩] [⟨1,302156965118,0,1806660416388,[(0, 628137432)],[1,3,5,7,13,15,31,39,47,63]⟩]) (HAppend.hAppend [⟨2,302156965118,0,1806660416388,[(0, 628137432)],[2,3,7,15,31,39,47,63]⟩] (HAppend.hAppend [⟨3,301528827686,0,1805404141524,[(2, 1256274864),(1, 1256274864)],[3,7,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,301528827686,0,1805404141524,[(1, 5953089117594)],[5,7,13,15,31,39,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,300900690254,0,1803519729228,[(5, 1884412296),(3, 1884412296)],[7,15,31,39,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,300900690254,0,1803519729228,[(5, 1884412296)],[13,15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,300272552822,0,1801007179500,[(13, 2512549728),(7, 2512549728)],[15,31,47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,299644415390,0,1797866492340,[(15, 3140687160)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1256274864,0,6909511752,[(7, 4947728540872)],[39,47,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,628137432,0,3768824592,[(39, 3140687160),(15, 5247372956262)],[47,63]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,0,0,0,[(47, 3768824592),(31, 1797866492340)],[63]⟩])))))).toArray,[3,5,7,13,15,31,39,47]⟩
def initial : Sparse.Cells := [(11, 11, 12873991396556),(10, 7, 15539968009024),(9, 3, 4437441225108),(8, 4, -9883824353972),(7, 4, -9896387102612),(6, 1, 499307095984),(5, 3, -10405744397508),(4, 1, 497422683688),(3, 2, -10908820318084),(2, 1, -5455666433906),(1, 1, -5455666433906),(0, 1, -5456294571338)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := (steps [(16,49,0,6720095487490474807221881654853042401093835726460235616529)])
def hB000P00000_2 : List Nat := [97,98,103,104,105,107,109,110,111,113,114,115,117,121,122,123,125,126,127,128,130,131,132,135,136,141,142,143,145,147,148,150,151,152,154,158,159,161,162,163]
def batchB000 : List Choice := [⟨3,164,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,2,[]⟩,⟨7,11,[1,4,9,10]⟩,⟨13,3,[]⟩,⟨15,3,[2]⟩,⟨31,2,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 7, 26469586022932383970559496091840193951900002473717841944320085846449233388808923739984602734689430772258570618911001510036762988199158988729482352844926367236355592491043270328280710523168606996416278189767667602111528971)] 4 266350901251)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 123 [(2251799813685248, 6, 24149473147395846164223491495245169090778820515364293814493108238002075551736766009706698808918840328059492328215432371099023593636812398175144890651851563257728302465720000477546042051040268795025735691)] 1 31),(Sparse.frame 124 [(1125899906842624, 6, 12937323180357363010766326197075736285838972542198895384446424450834149771509357835492329588527666019897677269166115818727519837469326244728692213523751700443160727043098105233668096344171617051529227)] 2 63503),(Sparse.frame 125 [(562949953421312, 6, 6876421594464281255692334320888599665836360706252787864844400283229886314710237147488772908454295265902461457670661189354834447334072026874391705073281765503111828074618271172717538157953081786379)] 2 63503),(Sparse.frame 126 [(281474976710656, 7, 204150187804958715279955904541423170400018121171067216587193669146282825887742745444545695297953290717032697616253223544808189313902292645502085401704839521479374051569851739909211893537598113846882756959425181576107003494411)] 2 63503),(Sparse.frame 127 [(140737488355328, 7, 26469586022932383970559496091840193951900002473717841944320085846449233388808923739984602734689430772258570618911001510036762988199158988729482352844926367236355592491043270328280710523168606996416278189767667602111528971)] 3 130054151)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 164 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 68 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09989

namespace NOTTKernel.R09989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,15,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09989
