import NOTT.Coverage
import NOTT.Panels

/- The decomposition of the original table. In the third family the
   panel numbered 133 is used on both sides of the breakpoint. -/
namespace Insertion.Tables
set_option autoImplicit false
set_option maxHeartbeats 8000000
set_option maxRecDepth 24000
set_option Elab.async false

def Paid (q : Pair) : Prop := ∀ p ∈ panels,
    1000*q.law.P ≤ p.d.right*q.law.b → q.Priced p.d p.row.fees

def jointGroup : List Panel := [p000,p001,p002,p003,p004,p005,p006,p007,p008,p009,p010,p011,p012,p013,p014,p015,p016,p017,p018,p019,p020,p021,p022,p023,p024,p025,p026,p027,p028,p029,p030,p031,p032]
def massGroup : List Panel := [p033,p034,p035,p036,p037,p038,p039]
def waitGroup : List Panel := [p040,p041,p042]
def heavyY : List Panel := [p043,p045,p047,p049,p051,p053,p055,p057,p059,p061,p063]
def heavyX : List Panel := [p044,p046,p048,p050,p052,p054,p056,p058,p060,p062,p064]
def capI : List Panel := [p069,p070,p071,p072,p073,p074,p075,p076,p077,p078,p079,p080,p081,p082,p083,p084,p085,p086,p087,p088,p089,p090,p091,p092,p093,p094]
def capII : List Panel := [p095,p096,p097,p098,p099,p100,p101,p102,p103,p104,p105,p106,p107,p108,p109,p110,p111,p112,p113,p114,p115,p116,p117,p118,p119,p120]
def before4 : List Panel := [p121,p122,p123,p124,p125,p126,p127,p128,p129,p130,p131,p132]
def after4 : List Panel := [p134,p135,p136,p137,p138,p139,p140,p141,p142,p143,p144,p145,p146,p147,p148,p149,p150,p151,p152]
def capIIIa := before4 ++ [p133]
def capIIIb := p133 :: after4
def paired : List Panel := [p043,p044,p045,p046,p047,p048,p049,p050,p051,p052,p053,p054,p055,p056,p057,p058,p059,p060,p061,p062,p063,p064]

theorem groups : panels = jointGroup ++ massGroup ++ waitGroup ++ paired ++
    capI ++ capII ++ before4 ++ [p133] ++ after4 := by rfl

theorem part {p : Panel} : p ∈ panels ↔
    (((((((p ∈ jointGroup ∨ p ∈ massGroup) ∨ p ∈ waitGroup) ∨ p ∈ paired) ∨
     p ∈ capI) ∨ p ∈ capII) ∨ p ∈ before4) ∨ p=p133) ∨ p ∈ after4 := by
  rw [groups]; simp only [List.mem_append,List.mem_singleton]

theorem splitPairs {p : Panel} (h : p ∈ heavyX ∨ p ∈ heavyY) : p ∈ paired := by
  simp only [heavyX,heavyY,paired,List.mem_cons,List.not_mem_nil,or_false] at *
  rcases h with (h|h|h|h|h|h|h|h|h|h|h)|(h|h|h|h|h|h|h|h|h|h|h) <;> simp only [h] <;> simp

theorem jointGroup_mem {p : Panel} (h : p ∈ jointGroup) : p ∈ panels := by
  apply part.mpr
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (h))))))))

theorem massGroup_mem {p : Panel} (h : p ∈ massGroup) : p ∈ panels := by
  apply part.mpr
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h)))))))

theorem waitGroup_mem {p : Panel} (h : p ∈ waitGroup) : p ∈ panels := by
  apply part.mpr
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h))))))

theorem heavyY_mem {p : Panel} (h : p ∈ heavyY) : p ∈ panels := by
  apply part.mpr
  have hx : p ∈ paired := splitPairs (Or.inr h)
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr hx)))))

theorem heavyX_mem {p : Panel} (h : p ∈ heavyX) : p ∈ panels := by
  apply part.mpr
  have hx : p ∈ paired := splitPairs (Or.inl h)
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inl (Or.inr hx)))))

theorem capI_mem {p : Panel} (h : p ∈ capI) : p ∈ panels := by
  apply part.mpr
  exact Or.inl (Or.inl (Or.inl (Or.inl (Or.inr h))))

theorem capII_mem {p : Panel} (h : p ∈ capII) : p ∈ panels := by
  apply part.mpr
  exact Or.inl (Or.inl (Or.inl (Or.inr h)))

theorem capIIIa_mem {p : Panel} (h : p ∈ capIIIa) : p ∈ panels := by
  apply part.mpr
  simp only [capIIIa,List.mem_append,List.mem_singleton] at h
  rcases h with h|h
  · exact Or.inl (Or.inl (Or.inr h))
  · exact Or.inl (Or.inr h)

theorem capIIIb_mem {p : Panel} (h : p ∈ capIIIb) : p ∈ panels := by
  apply part.mpr
  simp only [capIIIb,List.mem_append,List.mem_singleton,List.mem_cons] at h
  rcases h with h|h
  · exact Or.inl (Or.inr h)
  · exact Or.inr h
end Insertion.Tables
