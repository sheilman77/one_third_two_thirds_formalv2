import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,3],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004321686000,[],[[40335368178630000,7,2,3],[2016768408932000000000,5,3,5],[19329263642730000,7,6,7],[201676840893200000,6,7],[5402107500000000,1,0],[5402107500000000,1,1],[5402107500000000,1,2],[5402107500000000,1,3],[5402107500000000,1,4],[5402107500000000,1,5],[5402107500000000,1,6],[5402107500000000,1,7]]⟩
def wire : List Int := (([8,2,-17235456544631,22,0,0,0,2021090094930,0,0,1,1,0,5039853869192,0,1,0,-3018763774262,2,1,1,2020549884180,0,1,0,540210750,3,2,1,5707301968313,0,2,2,-7373504168266,1,-1334896198242,5,2,1,3241264500,0,1,1,10073225209384,7,3,1,670689363621] ++ [0,2,5,-2002344297363,3,15109837814076,9,2,1,5039313658441,0,1,1,1080421502,11,3,1,5706761757562,0,2,9,-2002344297363,3,1620632253,13,3,1,2701053749,0,2,9,15109837814076,5,1620632253,15,4,1,670149152870,0,3,13,-2669792396484,11,20146450418768,7,2160843004,23,4]) ++ ([1,670149152871,0,1,7,2160843000,31,5,1,669608942120,0,2,23,2701053755,15,2701053750,63,6,1,2685837140302,0,1,31,-12097369189092,127,7,1,271941717439,0,1,63,16897267960041,131,3,1,5435360250874,0,1,3,815825152317,135,4,1,398747646182,0,2,131,20146450418768] ++ ([7,1087766869756,139,4,1,5434820040123,0,2,131,2160843004,11,1087766869756,143,5,1,398207435431,0,3,139,25183063023460,135,2701053755,15,1359708587195,151,5,1,398207435432,0,2,135,2701053750,23,1359708587195,159,6,1,397667224681,0,3,151,3241264506,143,3241264500,31,1631650304634,191,7] ++ [1,2413895422863,0,2,159,-14113597387274,63,1903592022073,255,8,1,0,0,2,191,19311163382904,127,2175533739512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,131,135,139,143,151,159,191,255],22,255,-17235456544631,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2021090094930,0,10946805518216,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩] [⟨1,5039853869192,0,13965569292478,[(0, -3018763774262)],[1,3,5,7,9,11,13,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩]) (HAppend.hAppend [⟨2,2020549884180,0,14027608829451,[(0, 540210750)],[2,3,7,11,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩] (HAppend.hAppend [⟨3,5707301968313,0,21401112997717,[(2, -7373504168266),(1, -1334896198242)],[3,7,11,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3241264500,0,3892344083094,[(1, 10073225209384)],[5,7,13,15,23,31,63,127,135,143,151,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,670689363621,0,6291275183641,[(5, -2002344297363),(3, 15109837814076)],[7,15,23,31,63,127,135,143,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5039313658441,0,19000561264917,[(1, 1080421502)],[9,11,13,15,31,63,127,139,143,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5706761757562,0,26706966266093,[(9, -2002344297363),(3, 1620632253)],[11,15,31,63,127,139,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2701053749,0,3890723450841,[(9, 15109837814076),(5, 1620632253)],[13,15,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,670149152870,0,6560515847325,[(13, -2669792396484),(11, 20146450418768),(7, 2160843004)],[15,31,63,127,143,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,670149152871,0,6560515847331,[(7, 2160843000)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,669608942120,0,6829216300264,[(23, 2701053755),(15, 2701053750)],[31,63,127,159,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2685837140302,0,19072801699553,[(31, -12097369189092)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,271941717439,0,2175533739512,[(63, 16897267960041)],[127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5435360250874,0,25349958732653,[(3, 815825152317)],[131,135,139,143,151,159,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,398747646182,0,5203508313885,[(131, 20146450418768),(7, 1087766869756)],[135,143,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5434820040123,0,30383870283590,[(131, 2160843004),(11, 1087766869756)],[139,143,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,398207435431,0,5200807260130,[(139, 25183063023460),(135, 2701053755),(15, 1359708587195)],[143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,398207435432,0,5200807260136,[(135, 2701053750),(23, 1359708587195)],[151,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,397667224681,0,5197565995630,[(151, 3241264506),(143, 3241264500),(31, 1631650304634)],[159,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,2413895422863,0,19311163382904,[(159, -14113597387274),(63, 1903592022073)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 19311163382904),(127, 2175533739512)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,131,135,139,143,151,159,191]⟩
def initial : Sparse.Cells := [(21, 59, 20333306104281),(20, 48, -898379878896690),(19, 37, -179092811736851),(18, 8, -53232973304513),(17, 18, -58939849666868),(16, 5, -109748044368902),(15, 5, -29170886065846),(14, 2, -44565886714648),(13, 11, -32153528513053),(12, 11, -218023476073504),(11, 11, -84952414993492),(10, 3, -28154718269002),(9, 8, -56827408315755),(8, 2, -15322676560571),(7, 3, -68449779949530),(6, 1, -20253139897391),(5, 3, -28161200798002),(4, 1, -10180995109509),(3, 2, -46197537019282),(2, 1, -17234916333881),(1, 1, -20254220318893),(0, 1, -17235456544631)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,72,[65]⟩,⟨7,12,[]⟩]
def batchB004 : List Choice := [⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨131,0,[]⟩,⟨135,2,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06594

namespace NOTTKernel.R06594
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06594
