import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043778309697,[],[[18727374801810000,7,7,8],[1209779363831400000,26,6,5000,37427],[103918285033100000000,26,8,20,177],[48642566330000000,1,0],[48642566330000000,1,1],[48642566330000000,1,2],[48642566330000000,1,3],[48642566330000000,1,4],[48642566330000000,1,5],[48642566330000000,1,6],[48642566330000000,1,7],[48642566330000000,1,8]]⟩
def wire : List Int := (([9,1,-62936385052050,17,0,0,0,8171040829515,0,0,1,1,1,8166176572882,0,1,0,4864256633,2,1,1,8166176572882,0,1,0,4864256633,3,2,1,8161312316249,0,2,2,9728513266,1,9728513266,5,2,1,8161312316249,0,1,1,9728513266,7,3,1,8156448059616] ++ [0,2,5,14592769899,3,14592769899,15,4,1,8151583802983,0,1,7,19457026532,31,5,1,8612188447049,0,1,15,-2303023220330,63,6,1,8607324190416,0,1,31,29185539798,127,7,1,2553563114626,0,1,63,42376327530530,191,7,1,6264253552904,0,1,63,16401494462584,255,8]) ++ ([1,210492477114,0,2,191,48430088606320,127,18744565100096,287,6,1,8401695969935,0,1,31,1262954862684,319,7,1,8396831713302,0,2,287,34049796431,63,1473447339798,383,8,1,2343070637512,0,2,319,48430088606320,127,1683939816912,447,8,1,6053761075790,0,2,319,18744565100096,191,1683939816912,511,9] ++ [1,0,0,3,447,54483849682110,383,21087635737608,255,1894432294026]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,287,319,383,447,511],17,511,-62936385052050,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8171040829515,0,60790129810450,[],[0,1,2,3,5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend [⟨1,8166176572882,0,60785265553817,[(0, 4864256633)],[1,3,5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] [⟨2,8166176572882,0,60785265553817,[(0, 4864256633)],[2,3,7,15,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,8161312316249,0,60775537040551,[(2, 9728513266),(1, 9728513266)],[3,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,8161312316249,0,60775537040551,[(1, 9728513266)],[5,7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,8156448059616,0,60760944270652,[(5, 14592769899),(3, 14592769899)],[7,15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,8151583802983,0,60741487244120,[(7, 19457026532)],[15,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,8612188447049,0,63044510464450,[(15, -2303023220330)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,8607324190416,0,63015324924652,[(31, 29185539798)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2553563114626,0,20638997394122,[(63, 42376327530530)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨10,6264253552904,0,50324520900346,[(63, 16401494462584)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,210492477114,0,1894432294026,[(191, 48430088606320),(127, 18744565100096)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,8401695969935,0,69551774140359,[(31, 1262954862684)],[287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,8396831713302,0,69517724343928,[(287, 34049796431),(63, 1473447339798)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2343070637512,0,21087635737608,[(319, 48430088606320),(127, 1683939816912)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,6053761075790,0,54483849682110,[(319, 18744565100096),(191, 1683939816912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,0,0,0,[(447, 54483849682110),(383, 21087635737608),(255, 1894432294026)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(16, 24, 111422091524160),(15, 9, -411506728679859),(14, 9, -155469088438677),(13, 6, -382745681620167),(12, 3, -191783432530098),(11, 6, -13112053898922),(10, 3, -146280257111004),(9, 3, -68355757907166),(8, 3, -195484740498756),(7, 3, -195572297118150),(6, 3, -188663227457160),(5, 3, -188721598536756),(4, 1, -62921792282151),(3, 2, -125843584564302),(2, 1, -62931520795417),(1, 1, -62931520795417),(0, 1, -62936385052050)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08018

namespace NOTTKernel.R08018
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08018
