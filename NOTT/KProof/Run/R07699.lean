import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010200174240,[],[[315360934224300000,0,6,7],[99784493689900000,4,4,5],[17151517857290000,7,5,6],[18614081464060000,7,6,7],[113599289436150000000,25,7,20,173],[12750217800000000,1,0],[12750217800000000,1,1],[12750217800000000,1,2],[12750217800000000,1,3],[12750217800000000,1,4],[12750217800000000,1,5],[12750217800000000,1,6],[12750217800000000,1,7]]⟩
def wire : List Int := (([8,1,-18797485386770,26,0,0,0,2282185962960,0,0,1,1,1,2280910941180,0,1,0,1275021780,2,1,1,2280910941180,0,1,0,1275021780,3,2,1,2742288914190,0,2,2,-922755946020,1,-922755946020,5,2,1,2279635919400,0,1,1,2550043560,7,3,1,2813657003817] ++ ([0,2,5,-1602063253251,3,-214104268881,15,4,1,3311326069787,0,1,7,-1990676263880,23,4,1,1741893933732,0,1,7,4287052280340,31,5,1,2239562999702,0,2,23,-2488345329850,15,5358815350425,47,5,1,2093800111428,0,1,15,6087629791795,63,6,1,1022037041343,0,2,47,6430578420510] ++ [31,7305155750154,79,5,1,2701141692541,0,1,15,3050921886230,95,6,1,1629378622456,0,2,79,6430578420510,31,3661106263476,111,6,1,1483615734182,0,2,79,7305155750154,47,3661106263476,127,7,1,411852664097,0,3,111,7502341490595,95,8522681708513,63,4271290640722,131,3,1,2330436250093,0,1])) ++ ([3,4389167334534,135,4,1,2401804339720,0,2,131,-285472358508,7,4801019998631,143,5,1,2899473405690,0,2,135,-2488345329850,15,5212872662728,151,5,1,1330041269635,0,2,135,5358815350425,23,5212872662728,159,6,1,1827710335605,0,3,151,-2986014395820,143,6430578420510,31,5624725326825,175,6,1,1681947447331] ++ ([0,2,143,7305155750154,47,5624725326825,191,7,1,610184377246,0,3,175,7502341490595,159,8522681708513,63,6036577990922,207,6,1,2289289028444,0,2,143,3661106263476,79,2471115984582,223,7,1,1217525958359,0,3,207,7502341490595,159,4271290640722,95,2882968648679,239,7,1,1071763070085,0,3,207,8522681708513] ++ [175,4271290640722,111,2882968648679,255,8,1,0,0,4,239,8574104560680,223,9740207666872,191,4881475017968,127,3294821312776])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255],26,255,-18797485386770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2282185962960,0,15071736466231,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2280910941180,0,15070461444451,[(0, 1275021780)],[1,3,5,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] [⟨2,2280910941180,0,15533114439241,[(0, 1275021780)],[2,3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2742288914190,0,16455870385261,[(2, -922755946020),(1, -922755946020)],[3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2279635919400,0,15067911400891,[(1, 2550043560)],[5,7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2813657003817,0,16669974654142,[(5, -1602063253251),(3, -214104268881)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3311326069787,0,20084320165803,[(7, -1990676263880)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1741893933732,0,12382922373802,[(7, 4287052280340)],[23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2239562999702,0,14871267703652,[(23, -2488345329850),(15, 5358815350425)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,2093800111428,0,13996690374008,[(15, 6087629791795)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1022037041343,0,7566111953498,[(47, 6430578420510),(31, 7305155750154)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2701141692541,0,18102318553525,[(15, 3050921886230)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,1629378622456,0,11817503021289,[(79, 6430578420510),(31, 3661106263476)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1483615734182,0,10797162803371,[(79, 7305155750154),(47, 3661106263476)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,411852664097,0,3294821312776,[(111, 7502341490595),(95, 8522681708513),(63, 4271290640722)],[127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2330436250093,0,15491485322578,[(3, 4389167334534)],[131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2401804339720,0,15776957681086,[(131, -285472358508),(7, 4801019998631)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2899473405690,0,19688972258717,[(135, -2488345329850),(15, 5212872662728)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,1330041269635,0,10418142330661,[(135, 5358815350425),(23, 5212872662728)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1827710335605,0,13404156726481,[(151, -2986014395820),(143, 6430578420510),(31, 5624725326825)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1681947447331,0,12383816508563,[(143, 7305155750154),(47, 5624725326825)],[175,191,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,610184377246,0,4881475017968,[(175, 7502341490595),(159, 8522681708513),(63, 6036577990922)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2289289028444,0,17096786269193,[(143, 3661106263476),(79, 2471115984582)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1217525958359,0,9740207666872,[(207, 7502341490595),(159, 4271290640722),(95, 2882968648679)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1071763070085,0,8574104560680,[(207, 8522681708513),(175, 4271290640722),(111, 2882968648679)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 8574104560680),(223, 9740207666872),(191, 4881475017968),(127, 3294821312776)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(25, 136, 134127310763581),(24, 28, -187409049409866),(23, 42, -344812394810604),(22, 11, -160505279401566),(21, 42, -144201538965404),(20, 11, -112781931764718),(19, 22, -265902037356730),(18, 8, -82057360561672),(17, 8, -140126349595707),(16, 5, -77089347408538),(15, 2, -30659597952952),(14, 24, -122711018019489),(13, 6, -72153345977241),(12, 9, -120845946382848),(11, 3, -57081127867413),(10, 9, -89871525746085),(9, 3, -47971004150718),(8, 6, -105023191357821),(7, 3, -47400707893443),(6, 3, -66233893526103),(5, 3, -60261864734463),(4, 1, -18793660321430),(3, 2, -39437932622020),(2, 1, -18796210364990),(1, 1, -18796210364990),(0, 1, -18797485386770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,4,[]⟩,⟨23,7,[5,6]⟩,⟨31,6,[4,5]⟩,⟨47,6,[4,5]⟩,⟨63,5,[2,3,4]⟩,⟨79,5,[4]⟩,⟨95,4,[2,3]⟩,⟨111,4,[2,3]⟩,⟨127,4,[1,2,3]⟩]
def batchB014 : List Choice := [⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R07699

namespace NOTTKernel.R07699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07699
