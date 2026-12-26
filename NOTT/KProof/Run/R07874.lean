import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002305327543,[],[[579606165084100000,0,4,5],[336532183056100000,0,5,6],[3943620559320000,7,0,1],[4989240673500000,4,5,6],[19718102796600000000,25,6,20,157],[3293325060000000,1,0],[3293325060000000,1,1],[3293325060000000,1,2],[3293325060000000,1,3],[3293325060000000,1,4],[3293325060000000,1,5],[3293325060000000,1,6]]⟩
def wire : List Int := ([7,1,-6014467496525,14,0,0,0,494686072473,0,0,1,1,1,1975995034,0,1,0,492710077439,2,1,1,888718795899,0,1,0,-394032723426,3,2,1,399640885671,0,2,2,978155820456,1,-795329781274,5,2,1,1646662528,0,1,1,658665012,7,3,1,399311553165] ++ ([0,2,5,-1192994671911,3,987997518,15,4,1,398982220659,0,1,7,1317330024,31,5,1,402285055364,0,1,15,-16514173525,35,3,1,345786979220,0,1,3,5957623370194,39,4,1,345457646714,0,2,35,1317330024,7,6011477276645,47,5,1,345128314208,0,2,39,1646662530] ++ [15,6065331183096,63,6,1,348431148913,0,2,47,-19817008230,31,323123438706,95,6,1,53853906451,0,1,31,5455908724039,127,7,1,0,0,2,95,376977345157,63,2439018042391]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,35,39,47,63,95,127],14,127,-6014467496525,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,494686072473,0,2047318708136,[],[0,1,2,3,5,7,15,31,35,39,47,63,95,127]⟩] (HAppend.hAppend [⟨1,1975995034,0,1554608630697,[(0, 492710077439)],[1,3,5,7,15,31,35,39,47,63,95,127]⟩] [⟨2,888718795899,0,3726088455570,[(0, -394032723426)],[2,3,7,15,31,35,39,47,63,95,127]⟩])) (HAppend.hAppend [⟨3,399640885671,0,2747932635114,[(2, 978155820456),(1, -795329781274)],[3,7,15,31,35,39,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1646662528,0,1553949965685,[(1, 658665012)],[5,7,15,31,39,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,399311553165,0,2746944637596,[(5, -1192994671911),(3, 987997518)],[7,15,31,39,47,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,398982220659,0,2745627307572,[(7, 1317330024)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,402285055364,0,2762141481097,[(15, -16514173525)],[31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,345786979220,0,2422165026715,[(3, 5957623370194)],[35,39,47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,345457646714,0,2420847696691,[(35, 1317330024),(7, 6011477276645)],[39,47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,345128314208,0,2419201034161,[(39, 1646662530),(15, 6065331183096)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,348431148913,0,2439018042391,[(47, -19817008230),(31, 323123438706)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,53853906451,0,376977345157,[(31, 5455908724039)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(95, 376977345157),(63, 2439018042391)],[127]⟩])))))).toArray,[1,2,3,5,7,15,31,35,39,47,63,95]⟩
def initial : Sparse.Cells := [(13, 14, 7622374222471),(12, 3, -2137413389190),(11, 11, -18200342890111),(10, 8, -506037579082),(9, 5, -254667400288),(8, 2, 167815140533),(7, 3, -18505139561307),(6, 3, -18455597040732),(5, 3, -18459549030804),(4, 1, -5521098754074),(3, 2, -11747431599855),(2, 1, -6408500219951),(1, 1, -5521757419086),(0, 1, -6014467496525)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,68]
def hB000P00000_2 : List Nat := [116,117,119,120]
def batchB000 : List Choice := [⟨1,121,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,47,[44]⟩,⟨3,30,[27]⟩]
def batchB003 : List Choice := [⟨5,33,[29,30,32]⟩,⟨7,14,[10]⟩,⟨15,8,[4]⟩,⟨31,6,[1,5]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,6,[1,2,3,4,5]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 13062506420941670165702546979770351292150414561368310948362848450335272482808514281036603077798299896055429891474143212283658077530130453588460209514249028232959991668549200519966594017511751391002463415675196204248570680603135237676521489160082519649685933062074359356056032992805122234502222866473087176146791037060187369793964857525165119373422373206401219838879375832694432358322189)] 7 7010879904660158683137)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 6, 2170005666308072729849656438503742052900042072923100800187660085818838489579538242928022365100019337491138453049924691396348301073572641037737816199503764887807113238072304383145731813483953752461325)] 2 63503),(Sparse.frame 126 [(562949953421312, 9, 239122560712184657228773471485059326021480041555228618970240537932323465306206455066292680145329955827562888290727443825528827274972886180518160023567451788048473811022902016442967664088770764803337469693764643448862099799922503919438519487248080428372149355944096079771098491837006316744717)] 1 31),(Sparse.frame 127 [(281474976710656, 12, 13062506420941670165702546979770351292150414561368310948362848450335272482808514281036603077798299896055429891474143212283658077530130453588460209514249028232959991668549200519966594017511751391002463415675196204248570680603135237676521489160082519649685933062074359356056032992805122234502222866473087176146791037060187369793964857525165119373422373206401219838879375832694432358322189)] 4 816173840391)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 121 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07874

namespace NOTTKernel.R07874
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07874
