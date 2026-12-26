import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002527591224,[],[[490655480250600000,0,6,7],[16842010340590000,7,5,6],[13489255809210000,7,6,7],[103015929125700000000,25,7,20,173],[3159489030000000,1,0],[3159489030000000,1,1],[3159489030000000,1,2],[3159489030000000,1,3],[3159489030000000,1,4],[3159489030000000,1,5],[3159489030000000,1,6],[3159489030000000,1,7]]⟩
def wire : List Int := (([8,1,-18182417440632,16,0,0,0,2062846173736,0,0,1,1,1,2062530224833,0,1,0,315948903,2,1,1,2062530224833,0,1,0,315948903,3,2,1,2062214275930,0,2,2,631897806,1,631897806,5,2,1,2062214275930,0,1,1,631897806,7,3,1,2061898327027] ++ [0,2,5,947846709,3,947846709,15,4,1,2396857831262,0,1,7,-1339838016940,31,5,1,2815150049375,0,1,15,-2091461090565,63,6,1,712024899398,0,1,31,12618750899862,95,6,1,2814834100473,0,1,31,1895693412,127,7,1,711708950496,0,2,95,14721876049839,63,2211642314]) ++ ([143,5,1,1685148880766,0,1,15,8465099554986,159,6,1,2103441098879,0,2,143,-2509753308678,31,9176808505482,191,7,1,315948902,0,2,159,14721876049839,63,9888517455978,223,7,1,2103125149977,0,2,159,2211642314,95,4981962653472,255,8,1,0,0,3,223,16825001199816,191,2527591216] ++ [127,5693671603968]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255],16,255,-18182417440632,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2062846173736,0,14885230732057,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend [⟨1,2062530224833,0,14884914783154,[(0, 315948903)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255]⟩] [⟨2,2062530224833,0,14884914783154,[(0, 315948903)],[2,3,7,15,31,63,95,127,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2062214275930,0,14884282885348,[(2, 631897806),(1, 631897806)],[3,7,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2062214275930,0,14884282885348,[(1, 631897806)],[5,7,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2061898327027,0,14883335038639,[(5, 947846709),(3, 947846709)],[7,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2396857831262,0,16223173055579,[(7, -1339838016940)],[15,31,63,95,127,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,2815150049375,0,18314634146144,[(15, -2091461090565)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,712024899398,0,5695883246282,[(31, 12618750899862)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨9,2814834100473,0,20415547653807,[(31, 1895693412)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,711708950496,0,5693671603968,[(95, 14721876049839),(63, 2211642314)],[127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1685148880766,0,12214650332377,[(15, 8465099554986)],[143,159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2103441098879,0,14724403641055,[(143, -2509753308678),(31, 9176808505482)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,315948902,0,2527591216,[(159, 14721876049839),(63, 9888517455978)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2103125149977,0,16825001199816,[(159, 2211642314),(95, 4981962653472)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,0,0,0,[(223, 16825001199816),(191, 2527591216),(127, 5693671603968)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,95,127,143,159,191,223]⟩
def initial : Sparse.Cells := [(15, 24, 23119892401341),(14, 9, -127870695270870),(13, 9, 13017521201148),(12, 6, -78000077601249),(11, 3, -33165780627504),(10, 6, -47636722272033),(9, 3, -64829775483921),(8, 3, -26979209864571),(7, 3, -64835462564157),(6, 3, -58561079292462),(5, 3, -54541565241642),(4, 1, -18181469593923),(3, 2, -36362939187846),(2, 1, -18182101491729),(1, 1, -18182101491729),(0, 1, -18182417440632)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨63,4,[2,3]⟩,⟨95,2,[]⟩,⟨127,3,[1,2]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07989

namespace NOTTKernel.R07989
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07989
