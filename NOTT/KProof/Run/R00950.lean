import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006099033492,[],[[393925327228300000,0,5,6],[18580731921590000,7,6,7],[19003730785810000,7,7,8],[115115022848850000000,26,8,20,177],[6776703880000000,1,0],[6776703880000000,1,1],[6776703880000000,1,2],[6776703880000000,1,3],[6776703880000000,1,4],[6776703880000000,1,5],[6776703880000000,1,6],[6776703880000000,1,7],[6776703880000000,1,8]]⟩
def wire : List Int := (([9,4,-20476551349126,32,0,0,0,2308399490467,0,0,1,1,1,2307721820079,0,1,0,677670388,2,1,1,2307721820079,0,1,0,677670388,3,2,1,2307044149691,0,2,2,1355340776,1,1355340776,5,2,1,2307044149691,0,1,1,1355340776,7,3,1,2306366479303] ++ ([0,2,5,2033011164,3,2033011164,9,2,1,2307044149691,0,1,1,1355340776,11,3,1,2306366479303,0,2,9,2033011164,3,2033011164,13,3,1,2306366479303,0,2,9,2033011164,5,2033011164,15,4,1,2305688808915,0,3,13,2710681552,11,2710681552,7,2710681552,23,4] ++ [1,2305688808915,0,1,7,2710681552,31,5,1,3239172959121,0,2,23,-4667420751030,15,-4667420751030,35,3,1,2306366479303,0,1,3,2033011164,39,4,1,2305688808915,0,2,35,2710681552,7,2710681552,43,4,1,2305688808915,0,2,35,2710681552,11,2710681552,47,5,1,2305011138527])) ++ (([0,3,43,3388351940,39,3388351940,15,3388351940,55,5,1,2305011138527,0,2,39,3388351940,23,3388351940,63,6,1,3238495288733,0,3,55,-5600904901236,47,-5600904901236,31,4066022328,95,6,1,918598004663,0,1,31,17862702999031,127,7,1,917920334275,0,2,95,4743692716,63,16244024681206] ++ [159,6,1,2723857673630,0,1,31,3091891712946,191,7,1,2723180003242,0,2,159,4743692716,63,3607206998437,223,7,1,403282719172,0,2,159,20183277953489,95,3607206998437,255,8,1,402605048784,0,3,223,5421363104,191,18564599635664,127,4122522283928,287,6,1,2836567910337,0,1,31,2415630292704]) ++ ([319,7,1,2835890239949,0,2,287,4743692716,63,2818235341488,351,7,1,515992955879,0,2,287,20183277953489,95,2818235341488,383,8,1,515315285491,0,3,351,5421363104,319,18564599635664,127,3220840390272,415,7,1,2321252624846,0,2,287,3607206998437,159,2818235341488,447,8,1,2320574954458,0,3] ++ [415,5421363104,319,4122522283928,191,3220840390272,479,8,1,677670388,0,3,415,22503852907947,351,4122522283928,223,3220840390272,511,9,1,0,0,4,479,6099033492,447,20885174590122,383,4637837569419,255,3623445439056])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511],32,511,-20476551349126,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2308399490467,0,18399252558774,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2307721820079,0,18398574888386,[(0, 677670388)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,2307721820079,0,18398574888386,[(0, 677670388)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2307044149691,0,18397219547610,[(2, 1355340776),(1, 1355340776)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2307044149691,0,18397219547610,[(1, 1355340776)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2306366479303,0,18395186536446,[(5, 2033011164),(3, 2033011164)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,2307044149691,0,18397219547610,[(1, 1355340776)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2306366479303,0,18395186536446,[(9, 2033011164),(3, 2033011164)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2306366479303,0,18395186536446,[(9, 2033011164),(5, 2033011164)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,2305688808915,0,18392475854894,[(13, 2710681552),(11, 2710681552),(7, 2710681552)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2305688808915,0,18392475854894,[(7, 2710681552)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3239172959121,0,23994058426518,[(23, -4667420751030),(15, -4667420751030)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2306366479303,0,18395186536446,[(3, 2033011164)],[35,39,43,47,55,63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2305688808915,0,18392475854894,[(35, 2710681552),(7, 2710681552)],[39,47,55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2305688808915,0,18392475854894,[(35, 2710681552),(11, 2710681552)],[43,47,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2305011138527,0,18389087502954,[(43, 3388351940),(39, 3388351940),(15, 3388351940)],[47,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2305011138527,0,18389087502954,[(39, 3388351940),(23, 3388351940)],[55,63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3238495288733,0,23989992404190,[(55, -5600904901236),(47, -5600904901236),(31, 4066022328)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,918598004663,0,6834146422201,[(31, 17862702999031)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,917920334275,0,7745967722984,[(95, 4743692716),(63, 16244024681206)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2723857673630,0,22192788767436,[(31, 3091891712946)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,2723180003242,0,22188045074720,[(159, 4743692716),(63, 3607206998437)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,403282719172,0,3226939423764,[(159, 20183277953489),(95, 3607206998437)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨23,402605048784,0,3623445439056,[(223, 5421363104),(191, 18564599635664),(127, 4122522283928)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2836567910337,0,23207180897799,[(31, 2415630292704)],[287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2835890239949,0,23202437205083,[(287, 4743692716),(63, 2818235341488)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,515992955879,0,4128621317420,[(287, 20183277953489),(95, 2818235341488)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,515315285491,0,4637837569419,[(351, 5421363104),(319, 18564599635664),(127, 3220840390272)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2321252624846,0,20890595953226,[(287, 3607206998437),(159, 2818235341488)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2320574954458,0,20885174590122,[(415, 5421363104),(319, 4122522283928),(191, 3220840390272)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,677670388,0,6099033492,[(415, 22503852907947),(351, 4122522283928),(223, 3220840390272)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 6099033492),(447, 20885174590122),(383, 4637837569419),(255, 3623445439056)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 420, 272469000374304),(30, 66, 97120643211108),(29, 118, -2232172829748844),(28, 22, -421755690916747),(27, 118, -564096233803621),(26, 22, -76939986264240),(25, 48, -1099824322055880),(24, 11, -249937216139292),(23, 118, -468067112129257),(22, 22, -60822422415139),(21, 48, -1063193495126105),(20, 11, -242498340516630),(19, 48, -433152316716717),(18, 11, -80019416369695),(17, 37, -954213994171520),(16, 8, -163731090346448),(15, 18, -368394953279508),(14, 5, -102348873226230),(13, 5, -102348873226230),(12, 2, -40944970653596),(11, 11, -276509149359036),(10, 3, -61409323935738),(9, 8, -163758197161968),(8, 2, -40944970653596),(7, 3, -61417455980394),(6, 1, -20474518337962),(5, 3, -61417455980394),(4, 1, -20474518337962),(3, 2, -40949036675924),(2, 1, -20475873678738),(1, 1, -20475873678738),(0, 1, -20476551349126)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,2,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00950

namespace NOTTKernel.R00950
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00950
