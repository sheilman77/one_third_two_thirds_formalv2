import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003048946071,[],[[371076111052900000,0,6,7],[84657648639800000,2,1,2],[15275196730050000,7,5,6],[13754132708730000,7,6,7],[169315297279600000,6,7],[3811182590000000,1,0],[3811182590000000,1,1],[3811182590000000,1,2],[3811182590000000,1,3],[3811182590000000,1,4],[3811182590000000,1,5],[3811182590000000,1,6],[3811182590000000,1,7]]⟩
def wire : List Int := (([8,7,-15384052859681,18,0,0,0,1696201918866,0,0,1,1,0,1695820800607,0,1,0,381118259,2,1,0,2667827811,0,1,0,1693534091055,3,2,1,2286709552,0,2,2,762236518,1,3387068182110,5,2,1,3887914850090,0,1,1,-4384188098966,7,3,1,2194380759035] ++ [0,2,5,5080602273165,3,-6576282148449,15,4,1,2193999640776,0,1,7,1524473036,31,5,1,2573283537243,0,1,15,-1896419482335,63,6,1,665717731254,0,1,31,11445394835934,95,6,1,2383149852641,0,1,31,1140802107612,127,7,1,475584046652,0,2,95,13352960641923,63,1330935792214]) ++ ([133,3,1,3412330803438,0,1,5,5137513250485,135,4,1,1718796712383,0,2,133,6774136364220,7,5613097297137,143,5,1,1718415594124,0,2,135,1905591295,15,6088681343789,159,6,1,2097699490591,0,2,143,-2275703378802,31,6564265390441,191,7,1,190133684602,0,2,159,13352960641923,63,7039849437093] ++ [223,7,1,1907565805989,0,2,159,1330935792214,95,3329088326564,255,8,1,0,0,3,223,15260526447912,191,1521069476816,127,3804672373216]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255],18,255,-15384052859681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1696201918866,0,9804122171189,[],[0,1,2,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩] [⟨1,1695820800607,0,11496894025726,[(0, 381118259)],[1,3,5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,2667827811,0,8110588080134,[(0, 1693534091055)],[2,3,7,15,31,63,95,127,135,143,159,191,223,255]⟩] [⟨3,2286709552,0,8109825843616,[(2, 762236518),(1, 3387068182110)],[3,7,15,31,63,95,127,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3887914850090,0,19766710265230,[(1, -4384188098966)],[5,7,15,31,63,95,127,133,135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2194380759035,0,14686107992065,[(5, 5080602273165),(3, -6576282148449)],[7,15,31,63,95,127,135,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2193999640776,0,14684583519029,[(7, 1524473036)],[15,31,63,95,127,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2573283537243,0,16581003001364,[(15, -1896419482335)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,665717731254,0,5135608165430,[(31, 11445394835934)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,2383149852641,0,17157633015139,[(31, 1140802107612)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,475584046652,0,3804672373216,[(95, 13352960641923),(63, 1330935792214)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3412330803438,0,19374368695452,[(5, 5137513250485)],[133,135,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1718796712383,0,12600232331232,[(133, 6774136364220),(7, 5613097297137)],[135,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1718415594124,0,12598326739937,[(135, 1905591295),(15, 6088681343789)],[143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,2097699490591,0,14874030118739,[(143, -2275703378802),(31, 6564265390441)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,190133684602,0,1521069476816,[(159, 13352960641923),(63, 7039849437093)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1907565805989,0,15260526447912,[(159, 1330935792214),(95, 3329088326564)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 15260526447912),(191, 1521069476816),(127, 3804672373216)],[255]⟩])))))).toArray,[3,5,7,15,31,63,95,127,133,135,143,159,191,223]⟩
def initial : Sparse.Cells := [(17, 32, 31181888136180),(16, 13, -167730874652198),(15, 13, -5464564638555),(14, 10, -135239036893428),(13, 7, -79791042429699),(12, 4, -44543100289813),(11, 1, -14630346589903),(10, 6, -36611453833827),(9, 3, -55788460660602),(8, 3, -24874682475636),(7, 3, -59210866983438),(6, 3, -53521608536433),(5, 3, -53526181955541),(4, 1, -19767859840388),(3, 2, -25686360091420),(2, 1, -13690518768626),(1, 1, -15383671741422),(0, 1, -15384052859681)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[7]⟩,⟨5,7,[]⟩,⟨7,7,[6]⟩,⟨15,6,[5]⟩,⟨31,5,[4]⟩,⟨63,8,[4,5,6,7]⟩,⟨95,3,[2]⟩,⟨127,4,[1,2,3]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10712

namespace NOTTKernel.R10712
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10712
