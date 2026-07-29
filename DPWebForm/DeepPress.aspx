<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DeepPress.aspx.cs" Inherits="DPWebForm.DeepPress" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>DeepPress – EEG Depression Analysis</title>
<link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:wght@300;400;500&display=swap" rel="stylesheet">
<style>
:root{
  --t9:#0d3d38;--t8:#134e47;--t7:#1a6358;--t6:#1e7a6d;--t5:#2a9d8f;--t4:#3dbdad;--t3:#64d4c6;--t1:#d0f4f0;
  --w:#fff;--g50:#f8fafb;--g100:#f0f4f5;--g200:#e0e8ea;--g300:#c8d8da;--g400:#93adb2;--g600:#4a6b70;--g800:#1e3a3f;
  --rl:#22c55e;--rlb:#dcfce7;--rm:#f59e0b;--rmb:#fef3c7;--rh:#ef4444;--rhb:#fee2e2;
  --ra:12px;--rb:18px;--s1:0 4px 24px rgba(13,61,56,.10);--s2:0 12px 48px rgba(13,61,56,.18)
}
*{box-sizing:border-box;margin:0;padding:0;scrollbar-width:none;-ms-overflow-style:none}
*::-webkit-scrollbar{display:none}
body{font-family:'DM Sans',sans-serif;background:var(--g50);color:var(--g800);min-height:100vh}
.screen{display:none;min-height:100vh}.screen.active{display:flex}

/* ── AUTH ── */
#authScreen{background:var(--w)}
.al{width:44%;background:linear-gradient(160deg,#0a2e2a 0%,#134e47 50%,#1a6358 100%);display:flex;flex-direction:column;align-items:center;justify-content:center;padding:60px 48px;position:relative;overflow:hidden}
.al::before{content:'';position:absolute;inset:0;background:
  radial-gradient(ellipse 80% 60% at 20% 30%,rgba(61,189,173,.12) 0%,transparent 70%),
  radial-gradient(ellipse 60% 80% at 80% 70%,rgba(42,157,143,.08) 0%,transparent 70%)}
.al-waves{position:absolute;bottom:0;left:0;right:0;opacity:.06}

/* BRAIN LOGO */
.brain-wrap{position:relative;z-index:1;margin-bottom:28px;display:flex;flex-direction:column;align-items:center;gap:16px}
.brain-ring{width:96px;height:96px;border-radius:50%;background:rgba(255,255,255,.08);border:1.5px solid rgba(255,255,255,.18);display:flex;align-items:center;justify-content:center;position:relative;box-shadow:0 0 40px rgba(61,189,173,.25),inset 0 0 20px rgba(61,189,173,.08)}
.brain-ring::before{content:'';position:absolute;width:112px;height:112px;border-radius:50%;border:1px solid rgba(255,255,255,.07);animation:ripple 3s ease-in-out infinite}
.brain-ring::after{content:'';position:absolute;width:128px;height:128px;border-radius:50%;border:1px solid rgba(255,255,255,.04);animation:ripple 3s ease-in-out infinite .6s}
@keyframes ripple{0%,100%{transform:scale(1);opacity:1}50%{transform:scale(1.04);opacity:.6}}
.bnm{font-family:'Syne',sans-serif;font-size:2.2rem;font-weight:800;color:white;position:relative;z-index:1;letter-spacing:-.02em}
.bsub{color:rgba(255,255,255,.55);font-size:.88rem;margin-top:2px;position:relative;z-index:1;letter-spacing:.04em;text-transform:uppercase}

.al-feature{display:flex;align-items:flex-start;gap:12px;padding:14px 18px;background:rgba(255,255,255,.06);border-radius:12px;border:1px solid rgba(255,255,255,.1);position:relative;z-index:1;width:100%;max-width:320px;margin:6px 0}
.al-feature-ic{width:32px;height:32px;border-radius:8px;background:rgba(61,189,173,.25);display:flex;align-items:center;justify-content:center;flex-shrink:0}
.al-feature-t{font-size:.82rem;font-weight:600;color:rgba(255,255,255,.9)}
.al-feature-s{font-size:.74rem;color:rgba(255,255,255,.45);margin-top:2px}

.al-tagline{font-family:'Syne',sans-serif;font-size:1.25rem;font-weight:700;color:white;text-align:center;position:relative;z-index:1;margin-top:20px;line-height:1.4}
.al-tagline-sub{color:rgba(255,255,255,.45);font-size:.82rem;margin-top:6px;text-align:center;position:relative;z-index:1}

/* AUTH RIGHT */
.ar{flex:1;display:flex;align-items:center;justify-content:center;padding:48px 64px;overflow-y:auto}
.afb{width:100%;max-width:420px}
.at{font-family:'Syne',sans-serif;font-size:1.9rem;font-weight:700;color:var(--g800)}
.ad{color:var(--g400);font-size:.9rem;margin-top:6px}
.fs{margin-top:28px}
.fl{font-size:.8rem;font-weight:600;color:var(--g600);margin-bottom:8px;display:block;text-transform:uppercase;letter-spacing:.04em}

/* ROLE TOGGLE */
.role-tog{display:grid;grid-template-columns:1fr 1fr;background:var(--g100);border-radius:14px;padding:4px;margin-bottom:22px}
.rtbtn{padding:11px;border:none;border-radius:10px;background:transparent;cursor:pointer;display:flex;align-items:center;justify-content:center;gap:8px;font-family:'DM Sans',sans-serif;font-size:.9rem;font-weight:500;color:var(--g400);transition:all .25s}
.rtbtn.active{background:white;color:var(--t8);font-weight:600;box-shadow:0 2px 8px rgba(13,61,56,.12)}
.rtbtn svg{width:16px;height:16px;flex-shrink:0}

/* ROLE BADGE on login */
.role-badge{display:flex;align-items:center;gap:10px;padding:10px 14px;border-radius:10px;margin-bottom:20px;font-size:.84rem;font-weight:500}
.role-badge.doc{background:#e0f2fe;color:#0369a1;border:1px solid #bae6fd}
.role-badge.pat{background:#f0fdf4;color:#15803d;border:1px solid #bbf7d0}

.iw{position:relative;margin-bottom:14px}
.iic{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:var(--g400);width:16px;height:16px;pointer-events:none}
.iw input,.iw-input{width:100%;padding:12px 12px 12px 40px;border:2px solid var(--g200);border-radius:var(--ra);font-family:'DM Sans',sans-serif;font-size:.92rem;color:var(--g800);background:white;outline:none;transition:border .2s}
.iw input:focus,.iw-input:focus{border-color:var(--t5)}.iw input::placeholder,.iw-input::placeholder{color:var(--g300)}
.peye{position:absolute;right:12px;top:50%;transform:translateY(-50%);cursor:pointer;color:var(--g400);background:none;border:none;padding:0;display:flex}
.fgt{display:block;text-align:right;font-size:.82rem;color:var(--t6);margin-bottom:18px;cursor:pointer;border:none;background:none;font-family:'DM Sans',sans-serif}
.fgt:hover{text-decoration:underline}
.bpri{width:100%;padding:13px;background:var(--t8);color:white;border:none;border-radius:var(--ra);font-family:'Syne',sans-serif;font-size:.95rem;font-weight:600;cursor:pointer;transition:background .2s,transform .1s}
.bpri:hover{background:var(--t7);transform:translateY(-1px)}.bpri:active{transform:translateY(0)}.bpri:disabled{opacity:.5;cursor:not-allowed;transform:none}
.asw{text-align:center;margin-top:18px;font-size:.86rem;color:var(--g400)}.asw a{color:var(--t6);cursor:pointer;font-weight:500}
.dnote{text-align:center;margin-top:14px;font-size:.78rem;color:var(--g400);padding:10px 14px;background:var(--g100);border-radius:8px;line-height:1.5}
.nrow{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.alrt{padding:11px 14px;border-radius:10px;font-size:.84rem;margin-bottom:14px;display:none}
.alrt.err{background:var(--rhb);color:#b91c1c;border:1px solid #fca5a5}
.alrt.ok{background:var(--rlb);color:#15803d;border:1px solid #86efac}
.bbk{display:inline-flex;align-items:center;gap:6px;font-size:.84rem;color:var(--t6);cursor:pointer;border:none;background:none;font-family:'DM Sans',sans-serif;padding:0;margin-bottom:20px;transition:color .15s}
.bbk:hover{color:var(--t8);text-decoration:underline}

/* ── APP ── */
#appScreen{flex-direction:column}
.tb{background:var(--t8);color:white;padding:0 24px;display:flex;align-items:center;justify-content:space-between;height:62px;position:sticky;top:0;z-index:100;box-shadow:var(--s1)}
.tbb{display:flex;align-items:center;gap:12px}
.tb-logo{width:38px;height:38px;background:rgba(255,255,255,.1);border-radius:10px;display:flex;align-items:center;justify-content:center;border:1px solid rgba(255,255,255,.15)}
.tbt{font-family:'Syne',sans-serif;font-size:1.05rem;font-weight:700}.tbs{font-size:.7rem;color:rgba(255,255,255,.5)}
.tbu{display:flex;align-items:center;gap:10px;cursor:pointer;position:relative;user-select:none}
.tbav{width:34px;height:34px;border-radius:50%;background:var(--t6);display:flex;align-items:center;justify-content:center;font-family:'Syne',sans-serif;font-weight:700;font-size:.82rem}
.tbnm{font-size:.86rem;font-weight:500}.tbrl{font-size:.7rem;color:rgba(255,255,255,.5)}
.role-pill{padding:2px 8px;border-radius:20px;font-size:.68rem;font-weight:700;letter-spacing:.04em;text-transform:uppercase}
.role-pill.doc{background:rgba(56,189,248,.2);color:#7dd3fc}
.role-pill.pat{background:rgba(74,222,128,.2);color:#86efac}
.udp{position:absolute;top:calc(100% + 8px);right:0;background:white;border-radius:var(--ra);box-shadow:var(--s2);min-width:200px;padding:8px 0;display:none;z-index:200}
.udp.open{display:block}
.di{padding:10px 16px;font-size:.86rem;color:var(--g600);cursor:pointer;display:flex;align-items:center;gap:8px}.di:hover{background:var(--g50)}
.ddiv{height:1px;background:var(--g200);margin:4px 0}
.ab{display:flex;flex:1;min-height:calc(100vh - 62px)}
.sb{width:214px;background:white;border-right:1px solid var(--g200);padding:20px 0;display:flex;flex-direction:column;position:sticky;top:62px;height:calc(100vh - 62px);overflow-y:auto}
.sb-section{font-size:.68rem;font-weight:700;color:var(--g300);text-transform:uppercase;letter-spacing:.1em;padding:4px 20px;margin-top:12px;margin-bottom:4px}
.ni{display:flex;align-items:center;gap:10px;padding:10px 18px;font-size:.88rem;color:var(--g600);cursor:pointer;transition:all .18s;margin:1px 8px;border-radius:10px}
.ni:hover{background:var(--g100);color:var(--t7)}.ni.active{background:var(--t1);color:var(--t8);font-weight:600}.ni svg{width:17px;height:17px;flex-shrink:0}
.sbb{margin-top:auto;padding:16px 10px 0;border-top:1px solid var(--g200)}

/* AI STATUS */
.ai-status{background:var(--g50);border-radius:12px;padding:12px 14px}
.ai-status-hd{display:flex;align-items:center;gap:8px;margin-bottom:10px}
.sdot{width:7px;height:7px;border-radius:50%;background:var(--rl);flex-shrink:0;animation:pulse 2s infinite}
@keyframes pulse{0%,100%{opacity:1}50%{opacity:.4}}
.ai-stat-row{display:flex;justify-content:space-between;align-items:center;margin-bottom:5px}
.ai-stat-bar{height:3px;background:var(--g200);border-radius:3px;overflow:hidden;margin-top:2px;margin-bottom:6px}
.ai-stat-fill{height:100%;border-radius:3px;background:linear-gradient(90deg,var(--t6),var(--t4))}

.mn{flex:1;padding:28px 32px;overflow-y:auto}
.pg{display:none}.pg.active{display:block}
.pgt{font-family:'Syne',sans-serif;font-size:1.6rem;font-weight:700;color:var(--g800)}
.pgs{font-size:.86rem;color:var(--g400);margin-top:4px}

/* ROLE CONTEXT BANNER */
.ctx-banner{display:flex;align-items:center;gap:14px;padding:14px 20px;border-radius:14px;margin-bottom:24px;border:1px solid}
.ctx-banner.doc{background:#eff6ff;border-color:#bfdbfe;color:#1e40af}
.ctx-banner.pat{background:#f0fdf4;border-color:#bbf7d0;color:#166534}
.ctx-ic{width:40px;height:40px;border-radius:10px;display:flex;align-items:center;justify-content:center;flex-shrink:0}
.ctx-banner.doc .ctx-ic{background:#dbeafe}
.ctx-banner.pat .ctx-ic{background:#dcfce7}

/* STATS */
.sr{display:grid;grid-template-columns:repeat(3,1fr);gap:16px;margin-bottom:24px}
.stc{background:white;border-radius:var(--ra);padding:18px;box-shadow:var(--s1);border:1px solid var(--g200);display:flex;align-items:center;gap:14px}
.stic{width:42px;height:42px;border-radius:10px;display:flex;align-items:center;justify-content:center;flex-shrink:0}
.it{background:var(--t1);color:var(--t7)}.ig{background:var(--rlb);color:var(--rl)}.iy{background:var(--rmb);color:var(--rm)}.ip{background:#ede9fe;color:#7c3aed}
.stv{font-family:'Syne',sans-serif;font-size:1.4rem;font-weight:700}.stl{font-size:.75rem;color:var(--g400);margin-top:2px}

/* INSIGHTS STRIP */
.ins-row{display:grid;grid-template-columns:repeat(3,1fr);gap:14px;margin-bottom:24px}
.ins-card{background:white;border-radius:var(--ra);padding:18px 20px;box-shadow:var(--s1);border:1px solid var(--g200)}
.ins-card.grad{background:linear-gradient(135deg,var(--t8),var(--t6));color:white;border:none}
.ins-label{font-size:.7rem;font-weight:700;color:var(--g400);text-transform:uppercase;letter-spacing:.06em;margin-bottom:8px}
.ins-card.grad .ins-label{color:rgba(255,255,255,.6)}
.ins-val{font-family:'Syne',sans-serif;font-size:1.8rem;font-weight:700}
.ins-sub{font-size:.76rem;color:var(--g400);margin-top:2px}
.ins-card.grad .ins-sub{color:rgba(255,255,255,.6)}
.ins-bar-track{background:var(--g100);border-radius:6px;height:4px;overflow:hidden;margin-top:10px}
.ins-bar-fill{height:100%;background:var(--t5);border-radius:6px}
.ins-card.grad .ins-bar-track{background:rgba(255,255,255,.15)}
.ins-bar-seg{display:flex;gap:4px;align-items:center;margin-bottom:7px;font-size:.72rem}
.ins-bar-seg-fill{height:5px;border-radius:3px;flex-shrink:0}
.ins-bar-seg span{color:rgba(255,255,255,.7)}

/* PATIENT SUMMARY CARDS */
.pat-summary{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-bottom:24px}
.ps-card{background:white;border-radius:var(--ra);padding:22px;box-shadow:var(--s1);border:1px solid var(--g200)}
.ps-card.risk-low{border-left:4px solid var(--rl)}
.ps-card.risk-mod{border-left:4px solid var(--rm)}
.ps-card.risk-high{border-left:4px solid var(--rh)}
.ps-label{font-size:.72rem;font-weight:700;color:var(--g400);text-transform:uppercase;letter-spacing:.06em;margin-bottom:6px}
.ps-val{font-family:'Syne',sans-serif;font-size:1.5rem;font-weight:700;color:var(--g800)}
.ps-sub{font-size:.78rem;color:var(--g600);margin-top:4px}
.ps-trend{display:flex;align-items:center;gap:6px;margin-top:10px;font-size:.78rem;padding-top:10px;border-top:1px solid var(--g100)}

/* QUICK ACTIONS */
.qag{display:grid;grid-template-columns:1fr 1fr;gap:14px;margin-bottom:24px}
.qac{padding:22px 26px;border-radius:var(--rb);cursor:pointer;display:flex;align-items:center;gap:16px;transition:transform .2s,box-shadow .2s;border:none;width:100%;font-family:'DM Sans',sans-serif;text-align:left}
.qac:hover{transform:translateY(-2px);box-shadow:var(--s2)}.qac.p1{background:var(--t8);color:white}.qac.p2{background:var(--t5);color:white}
.qaico{width:46px;height:46px;border-radius:12px;background:rgba(255,255,255,.15);display:flex;align-items:center;justify-content:center;flex-shrink:0}
.qat{font-family:'Syne',sans-serif;font-weight:600;font-size:.95rem}.qas{font-size:.78rem;opacity:.7;margin-top:2px}

/* TABLE / CARD */
.card{background:white;border-radius:var(--rb);box-shadow:var(--s1);border:1px solid var(--g200)}
.chd{padding:18px 22px;display:flex;align-items:center;justify-content:space-between}
.ctt{font-family:'Syne',sans-serif;font-size:.95rem;font-weight:600}
.cbd{padding:0 22px 22px}
table{width:100%;border-collapse:collapse;margin-top:14px}
th{text-align:left;font-size:.7rem;font-weight:700;color:var(--g400);text-transform:uppercase;letter-spacing:.07em;padding:10px 12px;border-bottom:1px solid var(--g200)}
td{padding:13px 12px;font-size:.86rem;border-bottom:1px solid var(--g100);vertical-align:middle}
tr:last-child td{border-bottom:none}tr:hover td{background:var(--g50)}
.bdg{display:inline-flex;align-items:center;gap:4px;padding:3px 10px;border-radius:20px;font-size:.74rem;font-weight:700}
.bl{background:var(--rlb);color:#15803d}.bm{background:var(--rmb);color:#92400e}.bh{background:var(--rhb);color:#b91c1c}
.pin{font-weight:500}.pid{font-size:.74rem;color:var(--g400)}
.tas{display:flex;gap:8px}
.tbtn{display:inline-flex;align-items:center;gap:4px;padding:5px 11px;border-radius:7px;font-size:.78rem;font-weight:500;cursor:pointer;border:none;transition:all .15s;font-family:'DM Sans',sans-serif}
.tv{background:var(--t1);color:var(--t7)}.tv:hover{background:#b2ede7}.td{background:var(--g100);color:var(--g600)}.td:hover{background:var(--g200)}
.pag{display:flex;align-items:center;justify-content:space-between;margin-top:18px;padding:0 4px}
.pb{padding:7px 16px;border:1px solid var(--g200);background:white;border-radius:8px;font-size:.82rem;color:var(--g600);cursor:pointer;font-family:'DM Sans',sans-serif;transition:all .15s}
.pb:hover:not(:disabled){border-color:var(--t4);color:var(--t7)}.pb:disabled{opacity:.4;cursor:not-allowed}
.pi{font-size:.8rem;color:var(--g400)}

/* SESSION WIZARD */
.ww{max-width:620px;margin:0 auto}
.wc{background:white;border-radius:var(--rb);padding:36px;box-shadow:var(--s1);border:1px solid var(--g200)}
.wt{font-family:'Syne',sans-serif;font-size:1.1rem;font-weight:700;margin-bottom:6px}
.wd{font-size:.86rem;color:var(--g400);margin-bottom:24px}
.stl2{display:flex;flex-direction:column;gap:10px}
.sti{border:2px solid var(--g200);border-radius:var(--ra);padding:16px 18px;cursor:pointer;display:flex;align-items:center;gap:14px;transition:all .2s}
.sti:hover{border-color:var(--t4)}.sti.sel{border-color:var(--t6);background:#f0faf9}
.tyic{width:38px;height:38px;border-radius:9px;background:var(--t1);color:var(--t7);display:flex;align-items:center;justify-content:center;flex-shrink:0}
.tyn{font-weight:600;font-size:.92rem}.tyd{font-size:.78rem;color:var(--g400);margin-top:2px}
.chki{margin-left:auto;color:var(--t6);display:none}.sti.sel .chki{display:block}
.wsl{margin-top:18px;font-size:.84rem;color:var(--g600);display:flex;justify-content:space-between;padding:11px 14px;background:var(--g50);border-radius:8px}
.upz{border:2px dashed var(--g300);border-radius:var(--rb);padding:44px 28px;text-align:center;cursor:pointer;transition:all .2s;background:var(--g50);margin-bottom:18px}
.upz:hover,.upz.dov{border-color:var(--t5);background:#f0faf9}.upz.hf{border-color:var(--t5);border-style:solid;background:#f0faf9}
.upt{font-size:.92rem;color:var(--g600)}.uph{font-size:.78rem;color:var(--g400);margin-top:5px}
.upbdg{display:inline-block;margin-top:9px;padding:3px 12px;background:var(--t1);color:var(--t7);border-radius:20px;font-size:.76rem;font-weight:600}
.bup{padding:9px 22px;background:var(--t7);color:white;border:none;border-radius:9px;font-family:'DM Sans',sans-serif;font-size:.88rem;cursor:pointer;margin-top:14px;transition:background .15s}.bup:hover{background:var(--t6)}
.frq{background:#eff8ff;border:1px solid #bfdbfe;border-radius:var(--ra);padding:14px 16px;margin-top:14px}
.frqt{font-size:.8rem;font-weight:600;color:#1d4ed8;margin-bottom:7px}
.frqi{font-size:.78rem;color:#1d4ed8;margin-bottom:4px}
.fsi{display:flex;align-items:center;gap:12px;padding:13px 14px;background:var(--t1);border-radius:var(--ra);margin-bottom:14px}
.fsi .fn{font-weight:500;font-size:.88rem;color:var(--t8)}.fsi .fs2{font-size:.76rem;color:var(--t6)}
.demo-note{background:#fffbeb;border:1px solid #fde68a;border-radius:10px;padding:11px 14px;margin-bottom:14px;font-size:.81rem;color:#92400e;display:flex;align-items:center;gap:8px}

/* ANALYZE */
.anw{max-width:680px;margin:0 auto}
.anc{background:white;border-radius:var(--rb);padding:36px;box-shadow:var(--s1);border:1px solid var(--g200);text-align:center}
.wvw{margin:18px 0;border-radius:var(--ra);overflow:hidden;background:#0d3d38}
canvas#eegWave{display:block;width:100%}
.chg{display:grid;grid-template-columns:repeat(4,1fr);gap:9px;margin:18px 0;text-align:left}
.chi{background:var(--g50);border-radius:8px;padding:9px 11px;font-size:.76rem}
.chn{font-weight:600}.chv{font-size:.7rem;color:var(--t6);margin-top:2px}
.pgw{background:var(--g200);border-radius:20px;height:7px;overflow:hidden;margin:14px 0}
.pgi{height:100%;background:linear-gradient(90deg,var(--t6),var(--t4));border-radius:20px;transition:width .4s}
.anst{display:flex;align-items:center;justify-content:center;gap:8px;font-size:.86rem;color:var(--t6);margin-top:10px}
.spin{animation:spin 1s linear infinite;display:inline-flex}
@keyframes spin{to{transform:rotate(360deg)}}

/* REPORTS */
.rtb{display:flex;align-items:center;gap:12px;margin-bottom:20px}
.sw{position:relative;flex:1;max-width:380px}
.sw input,.sw-input{width:100%;padding:10px 12px 10px 38px;border:2px solid var(--g200);border-radius:var(--ra);font-family:'DM Sans',sans-serif;font-size:.86rem;outline:none;transition:border .2s;background:white}
.sw input:focus,.sw-input:focus{border-color:var(--t5)}
.sw svg{position:absolute;left:11px;top:50%;transform:translateY(-50%);color:var(--g400);width:15px;height:15px;pointer-events:none}
.fsl{padding:10px 12px;border:2px solid var(--g200);border-radius:var(--ra);font-family:'DM Sans',sans-serif;font-size:.86rem;outline:none;cursor:pointer;color:var(--g800);background:white}
.fsl:focus{border-color:var(--t5)}

/* SETTINGS */
.sly{display:grid;grid-template-columns:210px 1fr;gap:22px}
.snv{background:white;border-radius:var(--rb);padding:10px;box-shadow:var(--s1);border:1px solid var(--g200);height:fit-content}
.snvi{padding:10px 12px;border-radius:9px;cursor:pointer;display:flex;align-items:center;gap:10px;font-size:.86rem;color:var(--g600);transition:all .15s}
.snvi:hover{background:var(--g50)}.snvi.active{background:var(--t1);color:var(--t8);font-weight:600}
.spn{background:white;border-radius:var(--rb);padding:28px;box-shadow:var(--s1);border:1px solid var(--g200)}
.ssc{font-family:'Syne',sans-serif;font-size:.95rem;font-weight:600;margin-bottom:18px;padding-bottom:12px;border-bottom:1px solid var(--g200)}
.acbdg{display:flex;align-items:center;gap:12px;padding:13px 16px;background:var(--g50);border-radius:var(--ra);margin-bottom:18px}
.f2{display:grid;grid-template-columns:1fr 1fr;gap:14px}
.fg{margin-bottom:14px}
.fg label{display:block;font-size:.8rem;font-weight:500;color:var(--g600);margin-bottom:6px}
.fg input,.fg select,.fg-input{width:100%;padding:10px 12px;border:2px solid var(--g200);border-radius:9px;font-family:'DM Sans',sans-serif;font-size:.88rem;outline:none;transition:border .2s;background:white;color:var(--g800)}
.fg input:focus,.fg select:focus,.fg-input:focus{border-color:var(--t5)}
.sbtn{padding:10px 26px;background:var(--t8);color:white;border:none;border-radius:9px;font-family:'Syne',sans-serif;font-size:.88rem;font-weight:600;cursor:pointer;transition:background .2s}.sbtn:hover{background:var(--t7)}
.nit{display:flex;align-items:center;justify-content:space-between;padding:13px 0;border-bottom:1px solid var(--g100)}.nit:last-child{border-bottom:none}
.nin{font-size:.88rem;font-weight:500}.nid{font-size:.76rem;color:var(--g400);margin-top:2px}
.tog{position:relative;width:42px;height:22px;flex-shrink:0}
.tog input{opacity:0;width:0;height:0}
.tsl{position:absolute;inset:0;background:var(--g200);border-radius:22px;cursor:pointer;transition:.2s}
.tsl::before{content:'';position:absolute;width:16px;height:16px;left:3px;top:3px;background:white;border-radius:50%;transition:.2s}
.tog input:checked+.tsl{background:var(--t6)}.tog input:checked+.tsl::before{transform:translateX(20px)}

/* MODAL */
.mbo{display:none;position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(0,0,0,.55);z-index:9999;align-items:center;justify-content:center;padding:20px;overflow-y:auto}
.mbo.open{display:flex}
.mo{background:white;border-radius:var(--rb);width:100%;max-width:480px;position:relative;box-shadow:0 20px 60px rgba(0,0,0,.3);max-height:88vh;overflow-y:auto;flex-shrink:0}
.mclose{position:absolute;background:var(--g100);border:none;width:28px;height:28px;border-radius:7px;cursor:pointer;display:flex;align-items:center;justify-content:center;color:var(--g600);transition:background .15s;font-size:.85rem}.mclose:hover{background:var(--g200)}
.mtt{font-family:'Syne',sans-serif;font-size:1.15rem;font-weight:700;margin-bottom:3px}
.mst{font-size:.8rem;color:var(--g400);margin-bottom:18px}
.mr{display:flex;justify-content:space-between;padding:9px 0;border-bottom:1px solid var(--g100);font-size:.86rem}.mr:last-child{border-bottom:none}
.ml{color:var(--g400);font-weight:500}.mv{color:var(--g800);font-weight:500;text-align:right}
.mdiv{height:1px;background:var(--g200);margin:14px 0}
.msec{font-family:'Syne',sans-serif;font-size:.78rem;font-weight:700;color:var(--g400);text-transform:uppercase;letter-spacing:.07em;margin-bottom:9px;margin-top:3px}
.pmh{display:flex;align-items:center;gap:14px;margin-bottom:18px}
.pmav{width:52px;height:52px;border-radius:50%;background:var(--t1);color:var(--t7);display:flex;align-items:center;justify-content:center;font-family:'Syne',sans-serif;font-weight:700;font-size:1.1rem;flex-shrink:0}

/* STEP PROGRESS */
.step-prog{display:flex;align-items:center;justify-content:center;gap:0;margin-bottom:24px}
.sp-item{display:flex;align-items:center;gap:6px;font-size:.74rem;font-weight:600;color:var(--g300)}
.sp-item.done{color:var(--t6)}.sp-item.active{color:var(--t8)}
.sp-num{width:24px;height:24px;border-radius:50%;border:2px solid currentColor;display:flex;align-items:center;justify-content:center;font-size:.68rem;flex-shrink:0}
.sp-item.done .sp-num{background:var(--t6);border-color:var(--t6);color:white}
.sp-item.active .sp-num{background:var(--t8);border-color:var(--t8);color:white}
.sp-line{width:32px;height:2px;background:var(--g200);margin:0 4px}
.sp-line.done{background:var(--t6)}
/* PATIENT INFO FORM */
.pif-section{font-family:'Syne',sans-serif;font-size:.74rem;font-weight:700;color:var(--t7);text-transform:uppercase;letter-spacing:.08em;padding:10px 0 7px;border-bottom:2px solid var(--t1);margin:16px 0 12px;display:flex;align-items:center;gap:8px}
.pif-row{display:grid;grid-template-columns:1fr 1fr;gap:12px}
.pif-fg{margin-bottom:11px}
.pif-fg label{display:block;font-size:.76rem;font-weight:600;color:var(--g600);margin-bottom:5px}
.pif-fg input,.pif-fg select,.pif-input{width:100%;padding:9px 11px;border:1.5px solid var(--g200);border-radius:9px;font-family:'DM Sans',sans-serif;font-size:.87rem;outline:none;transition:border .2s;background:white;color:var(--g800)}
.pif-fg input:focus,.pif-fg select:focus,.pif-input:focus{border-color:var(--t5)}
.pif-fg input::placeholder,.pif-input::placeholder{color:var(--g300)}
.req{color:var(--rh);margin-left:2px}
.radio-group{display:flex;flex-direction:column;gap:5px;margin-top:3px}
.radio-opt{display:flex;align-items:center;gap:8px;padding:8px 11px;border:1.5px solid var(--g200);border-radius:8px;cursor:pointer;font-size:.84rem;color:var(--g600);transition:all .15s}
.radio-opt:hover{border-color:var(--t4);background:#f8fffe}
.radio-opt input[type=radio]{accent-color:var(--t6);width:14px;height:14px;flex-shrink:0;cursor:pointer}
.radio-opt.sel-radio{border-color:var(--t6);background:var(--t1);color:var(--t8);font-weight:500}
/* REPORT MODAL - ACNS FORMAT */
.rpt-header{background:linear-gradient(135deg,var(--t9),var(--t7));color:white}
.rpt-title{font-family:'Syne',sans-serif;font-size:1.05rem;font-weight:800;letter-spacing:.02em}
.rpt-subtitle{font-size:.7rem;color:rgba(255,255,255,.55);margin-top:3px}
.rpt-badges{display:flex;gap:7px;margin-top:10px;flex-wrap:wrap;align-items:center}
.rpt-badge{padding:3px 10px;border-radius:20px;font-size:.67rem;font-weight:700;letter-spacing:.04em}
.rpt-badge.conf{background:rgba(255,255,255,.15);color:rgba(255,255,255,.9)}
.rpt-badge.risk-LOW{background:var(--rlb);color:#15803d}
.rpt-badge.risk-MODERATE{background:var(--rmb);color:#92400e}
.rpt-badge.risk-HIGH{background:var(--rhb);color:#b91c1c}
.rpt-confidential{font-size:.64rem;color:rgba(255,255,255,.4);margin-top:7px;font-style:italic}
.rpt-sec{margin-top:16px}
.rpt-sec-title{font-family:'Syne',sans-serif;font-size:.7rem;font-weight:700;color:var(--t7);text-transform:uppercase;letter-spacing:.1em;padding:6px 11px;background:var(--t1);border-radius:6px;margin-bottom:9px;border-left:3px solid var(--t5)}
.rpt-kv{display:flex;justify-content:space-between;align-items:baseline;padding:8px 0;border-bottom:1px solid var(--g100);font-size:.82rem;gap:12px}
.rpt-kv:last-child{border-bottom:none}
.rpt-kl{color:var(--g400);font-weight:500;flex-shrink:0;min-width:110px}.rpt-kv2{font-weight:600;color:var(--g800);text-align:right}
.rpt-tbl{width:100%;border-collapse:collapse;font-size:.78rem;margin-bottom:4px}
.rpt-tbl th{text-align:left;font-size:.67rem;font-weight:700;color:var(--g400);text-transform:uppercase;letter-spacing:.06em;padding:7px 9px;border-bottom:1px solid var(--g200);background:var(--g50)}
.rpt-tbl td{padding:7px 9px;border-bottom:1px solid var(--g100);vertical-align:top;color:var(--g800)}
.rpt-tbl tr:last-child td{border-bottom:none}
.rpt-finding{padding:9px 13px;background:var(--g50);border-radius:8px;border-left:3px solid;font-size:.8rem;margin-top:7px;line-height:1.55}
.rpt-finding.low{border-color:var(--rl)}.rpt-finding.mod{border-color:var(--rm)}.rpt-finding.high{border-color:var(--rh)}.rpt-finding.info{border-color:var(--t5);color:var(--t7)}
.rpt-bm{display:flex;align-items:center;padding:8px 11px;border-radius:8px;margin-bottom:5px;font-size:.79rem;background:var(--g50);border:1px solid var(--g200);gap:10px}
.rpt-bm-name{font-weight:600;color:var(--g800);width:120px;flex-shrink:0}
.rpt-bm-val{color:var(--t7);font-weight:600;width:100px}
.rpt-bm-bar{flex:1;height:5px;background:var(--g200);border-radius:3px;overflow:hidden}
.rpt-bm-fill{height:100%;border-radius:3px}
.rpt-status{font-size:.67rem;font-weight:700;padding:2px 7px;border-radius:10px;white-space:nowrap}
.rpt-status.el{background:var(--rhb);color:#b91c1c}
.rpt-status.me{background:var(--rmb);color:#92400e}
.rpt-status.nm{background:var(--rlb);color:#15803d}
.rpt-impression{padding:14px 16px;border-radius:10px;margin-top:10px}
.rpt-impression.mod{background:linear-gradient(135deg,#fff7ed,#fef3c7);border:1px solid #fde68a}
.rpt-impression.high{background:linear-gradient(135deg,#fef2f2,#fee2e2);border:1px solid #fca5a5}
.rpt-impression.low{background:linear-gradient(135deg,#f0fdf4,#dcfce7);border:1px solid #86efac}
.rpt-imp-score{font-family:'Syne',sans-serif;font-size:2.2rem;font-weight:800}
.rpt-rec{display:flex;gap:8px;padding:7px 0;border-bottom:1px solid var(--g100);font-size:.79rem;align-items:flex-start}
.rpt-rec:last-child{border-bottom:none}
.rpt-rec-ic{width:20px;height:20px;border-radius:5px;background:var(--t1);display:flex;align-items:center;justify-content:center;flex-shrink:0;margin-top:1px}
.rpt-disclaimer{font-size:.7rem;color:var(--g400);padding:9px 12px;background:var(--g50);border-radius:8px;line-height:1.6;margin-top:12px;border:1px solid var(--g200);font-style:italic}
.rpt-sig{display:grid;grid-template-columns:1fr 1fr;gap:16px;margin-top:16px;padding-top:14px;border-top:1px solid var(--g200)}
.rpt-sig-box{padding:10px 12px;border:1px dashed var(--g300);border-radius:8px;font-size:.74rem;color:var(--g400)}
.rpt-sig-name{font-weight:700;color:var(--g800);font-size:.8rem;margin-bottom:2px}
/* TOAST */
.toast{position:fixed;bottom:22px;right:22px;background:var(--g800);color:white;padding:12px 18px;border-radius:11px;font-size:.86rem;z-index:9999;display:none;align-items:center;gap:10px;box-shadow:var(--s2);max-width:300px}
.toast.show{display:flex;animation:slIn .28s ease}
@keyframes slIn{from{transform:translateX(36px);opacity:0}to{transform:translateX(0);opacity:1}}
.toast.tok{background:#166534}.toast.ter{background:#b91c1c}
</style>
</head>
<body>
<form id="form1" runat="server">

<!-- TOAST -->
<div class="toast" id="toast"></div>

<!-- VIEW REPORT MODAL - ACNS FORMAT -->
<div class="mbo" id="vmModal" onclick="cModal('vmModal')">
  <div class="mo" onclick="event.stopPropagation()">
    <button type="button" class="mclose" onclick="cModal('vmModal')" style="top:10px;right:10px;z-index:10;background:rgba(255,255,255,.15);color:white;border:1px solid rgba(255,255,255,.2)">✕</button>

    <!-- HEADER -->
    <div style="background:linear-gradient(135deg,var(--t9),var(--t7));padding:18px 20px 16px;border-radius:var(--rb) var(--rb) 0 0">
      <div style="font-size:.58rem;font-weight:700;color:rgba(255,255,255,.4);text-transform:uppercase;letter-spacing:.14em;margin-bottom:5px">ACNS Guideline 7 · DeepPress v2.1</div>
      <div style="font-family:'Syne',sans-serif;font-size:.95rem;font-weight:700;color:white;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">EEG-Based MDD Screening Report</div>
      <div style="margin-top:4px;font-size:.68rem;color:rgba(255,255,255,.5)">Tatum WO et al. J Clin Neurophysiol 2016;33:328–332</div>
      <div class="rpt-badges" style="margin-top:10px;gap:6px">
        <span class="rpt-badge conf" id="vmProb">AI Score: —</span>
        <span class="rpt-badge" id="vmRiskBadge">RESULT: —</span>
        <span class="rpt-badge conf" id="vmCondBadge">—</span>
      </div>
      <div style="margin-top:7px;font-size:.6rem;color:rgba(255,255,255,.35);font-style:italic">CONFIDENTIAL – For Clinical Use Only · Not a substitute for clinical diagnosis</div>
    </div>

    <div style="padding:16px 20px 22px">

    <!-- S1: HISTORY -->
    <div class="rpt-sec">
      <div class="rpt-sec-title">Section 1 — History</div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:0 24px">
        <div class="rpt-kv"><span class="rpt-kl">Patient Name</span><span class="rpt-kv2" id="vm1Name">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Date of Birth</span><span class="rpt-kv2" id="vm1Dob">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Age</span><span class="rpt-kv2" id="vm1Age">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Sex</span><span class="rpt-kv2" id="vm1Sex">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Report Date</span><span class="rpt-kv2" id="vm1RepDate">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Source File</span><span class="rpt-kv2" id="vm1File" style="word-break:break-all;font-size:.78rem">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Reason for EEG</span><span class="rpt-kv2" id="vm1Reason">MDD Screening</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Previous EEG</span><span class="rpt-kv2" id="vm1PrevEeg">Unknown</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Medical History</span><span class="rpt-kv2" id="vm1Hx">None</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Medications</span><span class="rpt-kv2" id="vm1Meds">None</span></div>
      </div>
    </div>

    <!-- S2: TECHNICAL -->
    <div class="rpt-sec">
      <div class="rpt-sec-title">Section 2 — Technical Description</div>
      <div style="display:grid;grid-template-columns:1fr 1fr;gap:0 24px">
        <div class="rpt-kv"><span class="rpt-kl">Recording Date</span><span class="rpt-kv2" id="vm2RecDate">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Duration</span><span class="rpt-kv2" id="vm2Dur">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Channels</span><span class="rpt-kv2">20 (19 standard)</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Electrode System</span><span class="rpt-kv2">10-20 International</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Sampling Rate</span><span class="rpt-kv2">256.0 Hz</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Bandpass Filter</span><span class="rpt-kv2">0.5 – 80.0 Hz</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Recording Condition</span><span class="rpt-kv2" id="vm2Cond">—</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Sleep Deprived</span><span class="rpt-kv2" id="vm2Sleep">No</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Analysis Model</span><span class="rpt-kv2">CNN-BiLSTM-Attention (DeepNet v2.1)</span></div>
        <div class="rpt-kv"><span class="rpt-kl">Artifact Level</span><span class="rpt-kv2" id="vm2Art">Minimal</span></div>
      </div>
    </div>

    <!-- S3: EEG DESCRIPTION -->
    <div class="rpt-sec">
      <div class="rpt-sec-title">Section 3 — qEEG Biomarkers</div>
      <div style="font-size:.76rem;color:var(--g400);margin-bottom:10px">Normative values: EC condition · Compared against published normative ranges</div>

      <!-- Biomarker bars -->
      <div id="vmBiomarkers"></div>

      <!-- PDR -->
      <div class="rpt-kv" style="margin-top:8px"><span class="rpt-kl">Posterior Dominant Rhythm (PDR)</span><span class="rpt-kv2" id="vmPdr">—</span></div>
      <div class="rpt-kv"><span class="rpt-kl">Background Symmetry</span><span class="rpt-kv2" id="vmSym">—</span></div>

      <div class="rpt-finding info" id="vmFinding" style="margin-top:10px"></div>
    </div>

    <!-- S4: IMPRESSION -->
    <div class="rpt-sec">
      <div class="rpt-sec-title">Section 4 — Impression</div>
      <div class="rpt-impression" id="vmImpression">
        <div style="font-size:.7rem;font-weight:800;text-transform:uppercase;letter-spacing:.08em;margin-bottom:6px" id="vmImpLabel">AI SCREENING RESULT</div>
        <div class="rpt-imp-score" id="vmImpScore">—</div>
        <div style="font-size:.78rem;margin-top:4px" id="vmImpSub">—</div>
        <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:10px;margin-top:12px">
          <div style="text-align:center;padding:8px;background:rgba(255,255,255,.5);border-radius:8px"><div style="font-size:.66rem;font-weight:700;opacity:.7;text-transform:uppercase">AI Probability</div><div style="font-family:'Syne',sans-serif;font-weight:700;font-size:1.1rem" id="vmImpProb">—</div></div>
          <div style="text-align:center;padding:8px;background:rgba(255,255,255,.5);border-radius:8px"><div style="font-size:.66rem;font-weight:700;opacity:.7;text-transform:uppercase">Epoch Votes</div><div style="font-family:'Syne',sans-serif;font-weight:700;font-size:1.1rem" id="vmImpEpoch">—</div></div>
          <div style="text-align:center;padding:8px;background:rgba(255,255,255,.5);border-radius:8px"><div style="font-size:.66rem;font-weight:700;opacity:.7;text-transform:uppercase">Confidence</div><div style="font-family:'Syne',sans-serif;font-weight:700;font-size:1.1rem" id="vmImpConf">—</div></div>
        </div>
      </div>
    </div>

    <!-- S5: CLINICAL CORRELATION & RECOMMENDATIONS -->
    <div class="rpt-sec">
      <div class="rpt-sec-title">Section 5 — Clinical Correlation & Recommendations</div>
      <div style="font-size:.81rem;color:var(--g600);line-height:1.6;margin-bottom:12px" id="vmClinical"></div>
      <div id="vmRecs"></div>
    </div>

    <div class="rpt-disclaimer">■ This report is generated by an AI-assisted tool intended to support — not replace — clinical judgement. Formal diagnosis of MDD requires DSM-5 / ICD-11 criteria and structured clinical interview.</div>

    <div class="rpt-sig">
      <div class="rpt-sig-box"><div class="rpt-sig-name">AI EEG Analysis System v1.0 (DeepNet v2.1)</div><div id="vmSigDate">Report Date: —</div></div>
      <div class="rpt-sig-box"><div class="rpt-sig-name">Reviewed by (Clinician):</div><div>________________________________</div><div style="margin-top:6px">Date: _______________</div></div>
    </div>

    <div style="margin-top:18px;display:flex;gap:10px">
      <button type="button" class="sbtn" onclick="dlRep(curSess)" style="flex:1">⬇ Download .txt Report</button>
      <button type="button" class="sbtn" onclick="cModal('vmModal')" style="background:var(--g200);color:var(--g800);flex:1">Close</button>
    </div>
    </div><!-- /content padding -->
  </div>
</div>

<!-- ══════════════ AUTH SCREEN ══════════════ -->
<div id="authScreen" class="screen active">
  <div class="al">
    <!-- BRAIN LOGO -->
    <div class="brain-wrap">
      <div class="brain-ring">
        <!-- Beautiful brain SVG icon -->
        <svg width="52" height="52" viewBox="0 0 64 64" fill="none" xmlns="http://www.w3.org/2000/svg">
          <!-- Brain left hemisphere -->
          <path d="M32 10 C24 10 16 16 14 24 C12 30 14 36 18 40 C16 42 15 45 16 48 C17 51 20 53 23 52 C24 54 26 56 29 56 L32 56" stroke="rgba(255,255,255,0.85)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
          <!-- Brain right hemisphere -->
          <path d="M32 10 C40 10 48 16 50 24 C52 30 50 36 46 40 C48 42 49 45 48 48 C47 51 44 53 41 52 C40 54 38 56 35 56 L32 56" stroke="rgba(255,255,255,0.85)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
          <!-- Center divide -->
          <line x1="32" y1="10" x2="32" y2="56" stroke="rgba(255,255,255,0.3)" stroke-width="1.5" stroke-dasharray="3 3"/>
          <!-- Neural connection lines - left -->
          <path d="M22 22 C19 25 20 30 23 32" stroke="rgba(61,189,173,0.9)" stroke-width="1.8" stroke-linecap="round" fill="none"/>
          <path d="M18 32 C17 36 19 40 22 41" stroke="rgba(61,189,173,0.7)" stroke-width="1.5" stroke-linecap="round" fill="none"/>
          <path d="M24 16 C21 18 20 22 22 25" stroke="rgba(100,212,198,0.8)" stroke-width="1.5" stroke-linecap="round" fill="none"/>
          <!-- Neural connection lines - right -->
          <path d="M42 22 C45 25 44 30 41 32" stroke="rgba(61,189,173,0.9)" stroke-width="1.8" stroke-linecap="round" fill="none"/>
          <path d="M46 32 C47 36 45 40 42 41" stroke="rgba(61,189,173,0.7)" stroke-width="1.5" stroke-linecap="round" fill="none"/>
          <path d="M40 16 C43 18 44 22 42 25" stroke="rgba(100,212,198,0.8)" stroke-width="1.5" stroke-linecap="round" fill="none"/>
          <!-- Synapse dots -->
          <circle cx="22" cy="22" r="2" fill="rgba(61,189,173,1)"/>
          <circle cx="42" cy="22" r="2" fill="rgba(61,189,173,1)"/>
          <circle cx="18" cy="36" r="1.5" fill="rgba(100,212,198,0.9)"/>
          <circle cx="46" cy="36" r="1.5" fill="rgba(100,212,198,0.9)"/>
          <circle cx="23" cy="46" r="1.5" fill="rgba(61,189,173,0.8)"/>
          <circle cx="41" cy="46" r="1.5" fill="rgba(61,189,173,0.8)"/>
          <!-- EEG wave signal at bottom -->
          <path d="M20 58 L24 58 L26 54 L28 62 L30 56 L32 58 L34 58 L36 54 L38 62 L40 56 L42 58 L44 58" stroke="rgba(61,189,173,0.7)" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" fill="none"/>
        </svg>
      </div>
      <div>
        <div class="bnm">DeepPress</div>
        <div class="bsub">EEG Depression Analysis</div>
      </div>
    </div>

    <div style="display:flex;flex-direction:column;gap:8px;width:100%;max-width:320px;position:relative;z-index:1;margin-bottom:24px">
      <div class="al-feature">
        <div class="al-feature-ic"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--t3)" stroke-width="2.5"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/></svg></div>
        <div><div class="al-feature-t">AI-Powered EEG Analysis</div><div class="al-feature-s">DeepNet v2.1 · 94.2% accuracy</div></div>
      </div>
      <div class="al-feature">
        <div class="al-feature-ic"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--t3)" stroke-width="2.5"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"/></svg></div>
        <div><div class="al-feature-t">HIPAA Compliant</div><div class="al-feature-s">Encrypted patient data</div></div>
      </div>
      <div class="al-feature">
        <div class="al-feature-ic"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--t3)" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg></div>
        <div><div class="al-feature-t">Real-Time Results</div><div class="al-feature-s">Reports in under 60 seconds</div></div>
      </div>
    </div>

    <div class="al-tagline" style="position:relative;z-index:1">Clinical-grade depression<br>screening via EEG</div>
    <div class="al-tagline-sub" style="position:relative;z-index:1">Trusted by 500+ neurologists worldwide</div>
  </div>

  <div class="ar">
    <!-- LOGIN -->
    <div class="afb" id="fLg">
      <div class="at">Welcome back</div>
      <div class="ad">Sign in to access your dashboard</div>
      <div class="fs">
        <div class="fl">Sign in as</div>
        <div class="role-tog">
          <button type="button" class="rtbtn active" id="lDr" onclick="setLT('doctor')">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
            Doctor / Clinician
          </button>
          <button type="button" class="rtbtn" id="lPt" onclick="setLT('patient')">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 00-3-3.87M16 3.13a4 4 0 010 7.75"/></svg>
            Patient
          </button>
        </div>
        <div id="lRoleBadge" class="role-badge doc">
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
          <span id="lRoleText">Signing in as a Doctor — full patient management access</span>
        </div>
        <asp:Label ID="lErr" runat="server" ClientIDMode="Static" CssClass="alrt err" Visible="false" />
        <div class="iw">
          <svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path d="M2.003 5.884L10 9.882l7.997-3.998A2 2 0 0016 4H4a2 2 0 00-1.997 1.884z"/><path d="M18 8.118l-8 4-8-4V14a2 2 0 002 2h12a2 2 0 002-2V8.118z"/></svg>
          <asp:TextBox ID="lEm" runat="server" ClientIDMode="Static" TextMode="Email" placeholder="Email address" CssClass="iw-input" />
        </div>
        <div class="iw">
          <svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"/></svg>
          <asp:TextBox ID="lPw" runat="server" ClientIDMode="Static" TextMode="Password" placeholder="Password" CssClass="iw-input" />
        </div>
        <button type="button" class="fgt" onclick="showFgt()">Forgot your password?</button>
        <asp:Button ID="btnSignIn" runat="server" ClientIDMode="Static" Text="Sign In" CssClass="bpri" OnClick="btnSignIn_Click" />
        <div class="asw">Don't have an account? <a onclick="showReg()">Register here</a></div>
        <div class="dnote">🧪 <strong>Demo mode</strong> — email &amp; password are optional.<br>Select Doctor or Patient to explore different views.</div>
      </div>
    </div>

    <!-- FORGOT -->
    <div class="afb" id="fFg" style="display:none">
      <button type="button" class="bbk" onclick="showLg()"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 12H5M12 19l-7-7 7-7"/></svg> Back to Login</button>
      <div class="at">Reset Password</div><div class="ad">Enter your email to receive a reset link</div>
      <div class="fs">
        <div class="alrt ok" id="fgOk">Reset link sent! Check your inbox.</div>
        <div class="iw"><svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path d="M2.003 5.884L10 9.882l7.997-3.998A2 2 0 0016 4H4a2 2 0 00-1.997 1.884z"/><path d="M18 8.118l-8 4-8-4V14a2 2 0 002 2h12a2 2 0 002-2V8.118z"/></svg>
          <asp:TextBox ID="fgEm" runat="server" ClientIDMode="Static" TextMode="Email" placeholder="Your email address" CssClass="iw-input" />
        </div>
        <button type="button" class="bpri" onclick="doFgt()">Send Reset Link</button>
      </div>
    </div>

    <!-- REGISTER -->
    <div class="afb" id="fRg" style="display:none">
      <button type="button" class="bbk" onclick="showLg()"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 12H5M12 19l-7-7 7-7"/></svg> Back to Login</button>
      <div class="at">Create Account</div><div class="ad">Join DeepPress to begin EEG analysis</div>
      <div class="fs">
        <div class="fl">Register as</div>
        <div class="role-tog">
          <button type="button" class="rtbtn active" id="rDr" onclick="setRT('doctor')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>Doctor</button>
          <button type="button" class="rtbtn" id="rPt" onclick="setRT('patient')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>Patient</button>
        </div>
        <asp:Label ID="rErr" runat="server" ClientIDMode="Static" CssClass="alrt err" Visible="false" />
          <div class="iw"><svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M10 9a3 3 0 100-6 3 3 0 000 6zm-7 9a7 7 0 1114 0H3z" clip-rule="evenodd"/></svg>
              <asp:TextBox ID="rFn" runat="server" ClientIDMode="Static" placeholder="Full Name" CssClass="iw-input" />
          </div>

        <div class="iw"><svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path d="M2.003 5.884L10 9.882l7.997-3.998A2 2 0 0016 4H4a2 2 0 00-1.997 1.884z"/><path d="M18 8.118l-8 4-8-4V14a2 2 0 002 2h12a2 2 0 002-2V8.118z"/></svg>
          <asp:TextBox ID="rEm" runat="server" ClientIDMode="Static" TextMode="Email" placeholder="Email address" CssClass="iw-input" />
        </div>
        <div class="iw"><svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"/></svg>
          <asp:TextBox ID="rPw" runat="server" ClientIDMode="Static" TextMode="Password" placeholder="Password" CssClass="iw-input" />
          <button type="button" class="peye" onclick="tPw('rPw')"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg></button>
        </div>
        <div class="iw"><svg class="iic" viewBox="0 0 20 20" fill="currentColor"><path fill-rule="evenodd" d="M5 9V7a5 5 0 0110 0v2a2 2 0 012 2v5a2 2 0 01-2 2H5a2 2 0 01-2-2v-5a2 2 0 012-2zm8-2v2H7V7a3 3 0 016 0z" clip-rule="evenodd"/></svg>
          <asp:TextBox ID="rCf" runat="server" ClientIDMode="Static" TextMode="Password" placeholder="Confirm password" CssClass="iw-input" />
        </div>
        <asp:Button ID="btnRegister" runat="server" ClientIDMode="Static" Text="Create Account" CssClass="bpri" OnClick="btnRegister_Click" />
        <asp:Label ID="lOk" runat="server" ClientIDMode="Static" CssClass="alrt ok" Visible="false" />
        <div class="asw">Already registered? <a onclick="showLg()">Sign in here</a></div>
      </div>
    </div>
  </div>
</div>

<!-- ══════════════ APP SCREEN ══════════════ -->
<div id="appScreen" class="screen">
  <div class="tb">
    <div class="tbb">
      <div class="tb-logo">
        <!-- Small brain for topbar -->
        <svg width="22" height="22" viewBox="0 0 64 64" fill="none">
          <path d="M32 10 C24 10 16 16 14 24 C12 30 14 36 18 40 C16 42 15 45 16 48 C17 51 20 53 23 52 C24 54 26 56 29 56 L32 56" stroke="white" stroke-width="2.5" stroke-linecap="round" fill="none"/>
          <path d="M32 10 C40 10 48 16 50 24 C52 30 50 36 46 40 C48 42 49 45 48 48 C47 51 44 53 41 52 C40 54 38 56 35 56 L32 56" stroke="white" stroke-width="2.5" stroke-linecap="round" fill="none"/>
          <path d="M22 22 C19 25 20 30 23 32" stroke="rgba(61,189,173,1)" stroke-width="2" stroke-linecap="round" fill="none"/>
          <path d="M42 22 C45 25 44 30 41 32" stroke="rgba(61,189,173,1)" stroke-width="2" stroke-linecap="round" fill="none"/>
          <circle cx="22" cy="22" r="2.5" fill="rgba(61,189,173,1)"/>
          <circle cx="42" cy="22" r="2.5" fill="rgba(61,189,173,1)"/>
        </svg>
      </div>
      <div><div class="tbt">DeepPress</div><div class="tbs">EEG Depression Analysis</div></div>
    </div>
    <div class="tbu" onclick="togDp()">
      <div class="tbav" id="tbAv">OJ</div>
      <div>
        <div style="display:flex;align-items:center;gap:6px"><div class="tbnm" id="tbNm">Dr. Ong Jing Xuen</div><span class="role-pill doc" id="tbRolePill">Doctor</span></div>
        <div class="tbrl" id="tbRl">Neurology Dept.</div>
      </div>
      <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="rgba(255,255,255,0.5)" stroke-width="2"><path d="M6 9l6 6 6-6"/></svg>
      <div class="udp" id="udp">
        <div style="padding:12px 16px 10px;border-bottom:1px solid var(--g200)">
          <div style="font-weight:600;font-size:.88rem;color:var(--g800)" id="udpNm">Dr. Ong Jing Xuen</div>
          <div style="font-size:.76rem;color:var(--g400)" id="udpRl">Doctor · Neurology</div>
        </div>
        <div class="di" onclick="navTo('settings');togDp()"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M12 1v4M12 19v4M4.22 4.22l2.83 2.83M16.95 16.95l2.83 2.83M1 12h4M19 12h4M4.22 19.78l2.83-2.83M16.95 7.05l2.83-2.83"/></svg>Settings</div>
        <div class="ddiv"></div>
        <div class="di" style="color:#ef4444" onclick="doLogout()"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 21H5a2 2 0 01-2-2V5a2 2 0 012-2h4M16 17l5-5-5-5M21 12H9"/></svg>Sign Out</div>
      </div>
    </div>
  </div>

  <div class="ab">
    <!-- SIDEBAR -->
    <div class="sb">
      <div class="sb-section">Main</div>
      <div class="ni active" id="nv-dashboard" onclick="navTo('dashboard')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/></svg>Dashboard</div>
      <div class="ni" id="nv-newSession" onclick="navTo('newSession')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg>New EEG Session</div>
      <div class="ni" id="nv-reports" onclick="navTo('reports')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="16" y1="13" x2="8" y2="13"/><line x1="16" y1="17" x2="8" y2="17"/></svg><span id="sbRepLabel">Reports</span></div>
      <div class="sb-section">Account</div>
      <div class="ni" id="nv-settings" onclick="navTo('settings')"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M12 1v4M12 19v4M4.22 4.22l2.83 2.83M16.95 16.95l2.83 2.83M1 12h4M19 12h4M4.22 19.78l2.83-2.83M16.95 7.05l2.83-2.83"/></svg>Settings</div>
      <div class="sbb">
        <div class="ai-status">
          <div class="ai-status-hd"><div class="sdot" id="mdlDot"></div><div style="font-size:.78rem;font-weight:700;color:var(--g800)">CNN-BiLSTM-Attention</div></div>
          <div class="ai-stat-row"><span style="font-size:.72rem;color:var(--g400)">Accuracy</span><span style="font-size:.72rem;font-weight:700;color:var(--t6)" id="mdlAcc">98.7</span></div>
          <div class="ai-stat-bar"><div class="ai-stat-fill" id="mdlAccBar" style="width:0%"></div></div>
          <div class="ai-stat-row"><span style="font-size:.72rem;color:var(--g400)">Sensitivity</span><span style="font-size:.72rem;font-weight:700;color:var(--t6)" id="mdlSens">99.32</span></div>
          <div class="ai-stat-bar"><div class="ai-stat-fill" id="mdlSensBar" style="width:0%"></div></div>
          <div class="ai-stat-row"><span style="font-size:.72rem;color:var(--g400)">F1 Score</span><span style="font-size:.72rem;font-weight:700;color:var(--t6)" id="mdlF1">83.86</span></div>
          <div class="ai-stat-bar"><div class="ai-stat-fill" id="mdlF1Bar" style="width:0%"></div></div>
          <div style="display:flex;justify-content:space-between;margin-top:4px"><span style="font-size:.68rem;color:var(--g400)">Mode</span><span id="mdlMode" style="font-size:.68rem;font-weight:700;color:var(--rm);background:var(--rmb);padding:1px 7px;border-radius:20px">Live</span></div>
        </div>
      </div>
    </div>

    <div class="mn">

      <!-- ── DASHBOARD ── -->
      <div class="pg active" id="pgDash">
        <div class="pgt" id="dshGr">Welcome back</div>
        <div class="pgs" id="dshDp"></div>

        <!-- ROLE CONTEXT BANNER -->
        <div class="ctx-banner doc" id="ctxBanner" style="margin-top:20px">
          <div class="ctx-ic"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#1e40af" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/><path d="M16 3.13a4 4 0 010 7.75"/><path d="M21 21v-2a4 4 0 00-3-3.87"/></svg></div>
          <div><div style="font-weight:700;font-size:.9rem" id="ctxTitle">Doctor Dashboard</div><div style="font-size:.8rem;margin-top:2px;opacity:.8" id="ctxDesc">You have full access to all patient sessions, reports and analysis tools.</div></div>
        </div>

        <!-- DOCTOR STATS -->
        <div id="docStats">
          <div class="sr" style="margin-top:20px">
              <div class="stc">
                <div class="stic it">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
                </div>
                <div>
                  <div class="stv" id="totalPatients" runat="server">0</div>
                  <div class="stl">Total Patients</div>
                </div>
              </div>

              <div class="stc">
                <div class="stic ig">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                </div>
                <div>
                  <div class="stv" id="totalSessions" runat="server">0</div>
                  <div class="stl">Total Sessions</div>
                </div>
              </div>

              <div class="stc">
                <div class="stic iy">
                  <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                </div>
                <div>
                  <div class="stv" id="avgDur" runat="server">0</div>
                  <div class="stl">Avg. Duration (min)</div>
                </div>
              </div>

            </div>
          <!-- AI INSIGHTS -->
          <div class="ins-row">
            <div class="ins-card grad">
              <div class="ins-label">Risk Distribution</div>
                <div class="ins-bar-seg">
                  <div class="ins-bar-seg-fill" id="riskLowBar" style="width:0px;background:#4ade80"></div>
                  <span id="riskLowPct">0% Low</span>
                </div>
                <div class="ins-bar-seg">
                  <div class="ins-bar-seg-fill" id="riskHighBar" style="width:0px;background:#f87171"></div>
                  <span id="riskHighPct">0% High</span>
                </div>
            </div>
            <div class="ins-card">
              <div class="ins-label">Model Confidence</div>
              <div class="ins-val" id="avgConfidence" runat="server"></div>
              <div class="ins-bar-track"><div class="ins-bar-fill" style="width:83%"></div></div>
            </div>
            <div class="ins-card">
              <div class="ins-label">High Risk Alerts</div>
              <div class="ins-val" id="highRiskC" style="color:var(--rh)" runat="server"></div>
              <div class="ins-sub">Patients need attention</div>
              <button type="button" onclick="G('rkFil').value='HIGH';fRep();navTo('reports')" style="margin-top:10px;padding:4px 12px;border:none;background:var(--rhb);color:#b91c1c;border-radius:6px;font-size:.74rem;font-weight:700;cursor:pointer;font-family:'DM Sans',sans-serif">View High Risk →</button>
            </div>
          </div>
          <!-- QUICK ACTIONS -->
          <div class="qag">
            <button type="button" class="qac p1" onclick="navTo('newSession')"><div class="qaico"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg></div><div><div class="qat">New Patient Session</div><div class="qas">Upload & analyze EEG data</div></div></button>
            <button type="button" class="qac p2" onclick="navTo('reports')"><div class="qaico"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg></div><div><div class="qat">Patient Reports</div><div class="qas">View all patient sessions</div></div></button>
          </div>
        </div>

        <!-- PATIENT STATS (hidden for doctor) -->
        <div id="patStats" style="display:none">
          <div class="pat-summary" style="margin-top:20px">
            <div class="ps-card risk-low" id="patLastRisk">
              <div class="ps-label">Latest Risk Level</div>
              <div class="ps-val" style="color:var(--rl)">LOW</div>
              <div class="ps-sub">From your most recent session</div>
              <div class="ps-trend"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="var(--rl)" stroke-width="2"><polyline points="22 7 13.5 15.5 8.5 10.5 2 17"/></svg><span style="color:var(--rl)">Improving trend over 3 sessions</span></div>
            </div>
            <div class="ps-card">
              <div class="ps-label">Sessions Completed</div>
              <div class="ps-val" id="patSessCount">3</div>
              <div class="ps-sub">Total EEG recordings</div>
              <div class="ps-trend"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="var(--t6)" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg><span style="color:var(--t6)">Last session: 7 days ago</span></div>
            </div>
            <div class="ps-card">
              <div class="ps-label">Avg. Confidence Score</div>
              <div class="ps-val" id="patAvgConf">87%</div>
              <div class="ps-sub">Across all your sessions</div>
              <div class="ins-bar-track" style="margin-top:10px"><div class="ins-bar-fill" id="patConfBar" style="width:87%"></div></div>
            </div>
            <div class="ps-card">
              <div class="ps-label">Next Recommended Session</div>
              <div class="ps-val" style="font-size:1.1rem;color:var(--t7)">In 7 days</div>
              <div class="ps-sub">Recommended by Dr. Ong</div>
              <div class="ps-trend"><svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="var(--t6)" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg><span style="color:var(--t6)">Schedule via your doctor</span></div>
            </div>
          </div>
          <div class="qag">
            <button type="button" class="qac p1" onclick="navTo('newSession')"><div class="qaico"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/></svg></div><div><div class="qat">Start New EEG Session</div><div class="qas">Upload your latest recording</div></div></button>
            <button type="button" class="qac p2" onclick="navTo('reports')"><div class="qaico"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg></div><div><div class="qat">My Reports</div><div class="qas">View your session history</div></div></button>
          </div>
        </div>

        <!-- ── DOCTOR DASHBOARD TABLE ── -->
        <div class="card" id="dashTableDoctor" style="display: none">
          <div class="chd">
            <div>
              <div class="ctt" style="display:flex;align-items:center;gap:8px">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="var(--t7)" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                Doctor — Patient Sessions
              </div>
              <div style="font-size:.73rem;color:var(--g400);margin-top:2px">All patient EEG sessions submitted by you</div>
            </div>
            <span style="font-size:.76rem;color:var(--g400)" id="dPgI"></span>
          </div>
          <div class="cbd">
            <table id="docDashTable">
              <thead>
                  <tr>
                      <th>Session ID</th>
                      <th>Patient Name</th>
                      <th>Date & Time</th>
                      <th>Duration</th>
                      <th>Result</th>
                      <th>Confidence</th>
                      <th>Actions</th>
                  </tr>
              </thead>
              <tbody id="dTb">
                <asp:Repeater ID="rptDoctorSessions" runat="server">
                <ItemTemplate>
                <tr>

                <td style="font-family:'Syne',sans-serif;font-weight:600;font-size:.8rem;color:var(--t7)">
                    <%# Eval("PkId") %>
                </td>

                <td>
                    <div class="pin"><%# Eval("Patients") %></div>
                </td>

                <td>
                    <%# Eval("RecordingDate","{0:yyyy-MM-dd}") %><br />
                    <span style="font-size:.73rem;color:var(--g400)">
                        <%# Eval("RecordingDate","{0:HH:mm}") %>
                    </span>
                </td>

                <td>
                    <%# Eval("DurationSeconds") %>
                </td>

                <td>
                <span class='bdg'>
                    <%# Eval("Result") %>
                </span>
                </td>

                <td>
                <strong><%# Eval("Confidence") %>%</strong>
                </td>

                <td>
                <div class="tas">
                <button class="tbtn tv" onclick="vRep('<%# Eval("PkId") %>')">👁 View</button>
                <button class="tbtn td" onclick="dlRepById('<%# Eval("PkId") %>')">⬇ PDF</button>
                </div>
                </td>

                </tr>
                </ItemTemplate>
                </asp:Repeater>
              </tbody>
            </table>
            <div class="pag"><button type="button" class="pb" id="dPrv" onclick="dPg(-1)" disabled>← Previous</button><span class="pi" id="dPgT">Page 1</span><button type="button" class="pb" id="dNxt" onclick="dPg(1)">Next →</button></div>
          </div>
        </div>

        <!-- ── PATIENT DASHBOARD TABLE ── -->
        <div class="card" id="dashTablePatient" style="display:none">
          <div class="chd">
            <div>
              <div class="ctt" style="display:flex;align-items:center;gap:8px">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
                Patient — My EEG Sessions
              </div>
              <div style="font-size:.73rem;color:var(--g400);margin-top:2px">Your personal EEG session history only</div>
            </div>
            <span style="font-size:.76rem;color:var(--g400)" id="dPgIp"></span>
          </div>
          <div class="cbd">
            <table id="patDashTable">
              <thead><tr><th>Session ID</th><th>Session / Task</th><th>Date & Time</th><th>Duration</th><th>Result</th><th>Confidence</th><th>Actions</th></tr></thead>
              <tbody id="dTbP">
                <asp:Repeater ID="rptPatientSessions" runat="server">
                <ItemTemplate>
                <tr>

                <td style="font-family:'Syne',sans-serif;font-weight:600;font-size:.8rem;color:var(--t7)">
                    <%# Eval("PkId") %>
                </td>

                <td>
                    <div class="pin"><%# Eval("Patients") %></div>
                </td>

                <td>
                    <%# Eval("RecordingDate","{0:yyyy-MM-dd}") %><br />
                    <span style="font-size:.73rem;color:var(--g400)">
                        <%# Eval("RecordingDate","{0:HH:mm}") %>
                    </span>
                </td>

                <td>
                    <%# Eval("DurationSeconds") %>
                </td>

                <td>
                <span class='bdg'>
                    <%# Eval("Result") %>
                </span>
                </td>

                <td>
                <strong><%# Eval("Confidence") %>%</strong>
                </td>

                <td>
                <div class="tas">
                <button class="tbtn tv" onclick="vRep('<%# Eval("PkId") %>')">👁 View</button>
                <button class="tbtn td" onclick="dlRepById('<%# Eval("PkId") %>')">⬇ PDF</button>
                </div>
                </td>

                </tr>
                </ItemTemplate>
                </asp:Repeater>
            </tbody>
            </table>
            <div class="pag"><button type="button" class="pb" id="dPrvP" onclick="dPgP(-1)" disabled>← Previous</button><span class="pi" id="dPgTP">Page 1</span><button type="button" class="pb" id="dNxtP" onclick="dPgP(1)">Next →</button></div>
          </div>
        </div>
      </div>

      <!-- ── NEW EEG SESSION ── -->
      <div class="pg" id="pgSess">
        <div class="pgt">New EEG Session</div>
        <div class="pgs">Upload and analyze an EEG recording for depression screening.</div>
        <div style="margin-top:24px">

          <!-- STEP PROGRESS BAR -->
          <div class="step-prog" id="stepProg">
            <div class="sp-item active" id="sp1"><div class="sp-num">1</div><span>Task Type</span></div>
            <div class="sp-line" id="spL1"></div>
            <div class="sp-item" id="sp2"><div class="sp-num">2</div><span>Patient Info</span></div>
            <div class="sp-line" id="spL2"></div>
            <div class="sp-item" id="sp3"><div class="sp-num">3</div><span>Upload File</span></div>
            <div class="sp-line" id="spL3"></div>
            <div class="sp-item" id="sp4"><div class="sp-num">4</div><span>Analysis</span></div>
            <div class="sp-line" id="spL4"></div>
            <div class="sp-item" id="sp5"><div class="sp-num">5</div><span>Report</span></div>
          </div>

          <!-- Step 1: Task Type -->
          <div id="st1" class="ww"><div class="wc">
            <div class="wt">Step 1 — Select Recording Type</div>
            <div class="wd">Choose the condition under which the EEG was recorded.</div>
            <div class="stl2">
              <div class="sti sel" id="tyC" onclick="selTk('EC')">
                <div class="tyic"><svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17.94 17.94A10.07 10.07 0 0112 20c-7 0-11-8-11-8a18.45 18.45 0 015.06-5.94M9.9 4.24A9.12 9.12 0 0112 4c7 0 11 8 11 8a18.5 18.5 0 01-2.16 3.19m-6.72-1.07a3 3 0 11-4.24-4.24M1 1l22 22"/></svg></div>
                <div><div class="tyn">Eyes Closed (EC) — Recommended</div><div class="tyd">Resting state · Standard for MDD screening · Higher SNR</div></div>
                <svg class="chki" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
              </div>
              <div class="sti" id="tyO" onclick="selTk('EO')">
                <div class="tyic"><svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg></div>
                <div><div class="tyn">Eyes Open (EO)</div><div class="tyd">Resting state · Eyes open looking straight ahead</div></div>
                <svg class="chki" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
              </div>
            </div>
            <div class="wsl"><span>Selected condition:</span><span id="selLbl" style="font-weight:700;color:var(--t7)">Eyes Closed (EC)</span></div>
            <asp:HiddenField ID="hfCondition" runat="server" ClientIDMode="Static" Value="EC" />
            <asp:HiddenField ID="hfReason" runat="server" ClientIDMode="Static" Value="MDD Screening" />
            <button type="button" class="bpri" style="margin-top:18px" onclick="goSt(2)">Continue to Patient Info →</button>
          </div></div>

          <!-- Step 2: Patient Info Form -->
          <div id="st2" class="ww" style="display:none"><div class="wc">
            <button type="button" class="bbk" onclick="goSt(1)"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 12H5M12 19l-7-7 7-7"/></svg> Back</button>
            <div class="wt">Step 2 — Patient Information</div>
            <div class="wd">Required before analysis begins. All fields used in the clinical report.</div>

            <div class="pif-section">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
              Patient Details
            </div>
            <div class="pif-row">
              <div class="pif-fg" style="grid-column:1/-1"><label>Full Name <span class="req">*</span></label><asp:TextBox ID="pifName" runat="server" ClientIDMode="Static" placeholder="e.g. Ahmad bin Razak" CssClass="pif-input" /></div>
            </div>
            <div class="pif-row">
              <div class="pif-fg" style="grid-column:1/-1"><label>Phone Number <span class="req">*</span></label><asp:TextBox ID="pifPhoneNumber" runat="server" ClientIDMode="Static" placeholder="e.g. 012-3456789" CssClass="pif-input" /></div>
            </div>
            <div class="pif-row">
              <div class="pif-fg"><label>Age <span class="req">*</span></label><asp:TextBox ID="pifAge" runat="server" ClientIDMode="Static" placeholder="e.g. 34" CssClass="pif-input" /></div>
              <div class="pif-fg"><label>Sex</label>
                <asp:DropDownList ID="pifSex" runat="server" ClientIDMode="Static" CssClass="pif-input">
                  <asp:ListItem Value="Male">Male (M)</asp:ListItem>
                  <asp:ListItem Value="Female">Female (F)</asp:ListItem>
                  <asp:ListItem Value="Other">Other / Prefer not to say</asp:ListItem>
                </asp:DropDownList>
              </div>
            </div>
            <div class="pif-row">
              <div class="pif-fg"><label>Date of Birth</label><asp:TextBox ID="pifDob" runat="server" ClientIDMode="Static" TextMode="Date" CssClass="pif-input" /></div>
              <div class="pif-fg"><label>Recording Date</label><asp:TextBox ID="pifRecDate" runat="server" ClientIDMode="Static" TextMode="Date" CssClass="pif-input" /></div>
            </div>

            <div class="pif-section">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>
              Clinical History
            </div>
            <div class="pif-fg"><label>Reason for EEG <span class="req">*</span></label>
              <div class="radio-group" id="eegReasonGrp">
                <label class="radio-opt sel-radio"><input type="radio" name="eegReason" class="radio-btn" value="MDD Screening" checked onchange="G('hfReason').value=this.value" /> MDD Screening <span style="margin-left:auto;font-size:.72rem;opacity:.6">(default)</span></label>
                <label class="radio-opt"><input type="radio" name="eegReason" class="radio-btn" value="Evaluate spells / altered consciousness" onchange="G('hfReason').value=this.value" /> Evaluate spells / altered consciousness</label>
                <label class="radio-opt"><input type="radio" name="eegReason" class="radio-btn" value="Evaluate for seizures / epilepsy" onchange="G('hfReason').value=this.value" /> Evaluate for seizures / epilepsy</label>
                <label class="radio-opt"><input type="radio" name="eegReason" class="radio-btn" value="Follow-up / treatment monitoring" onchange="G('hfReason').value=this.value" /> Follow-up / treatment monitoring</label>
                <label class="radio-opt"><input type="radio" name="eegReason" class="radio-btn" value="Other" onchange="G('hfReason').value=this.value" /> Other</label>
              </div>
            </div>
            <div class="pif-row">
              <div class="pif-fg"><label>Medical History</label><asp:TextBox ID="pifHx" runat="server" ClientIDMode="Static" placeholder="Leave blank for None" CssClass="pif-input" /></div>
              <div class="pif-fg"><label>Current Medications</label><asp:TextBox ID="pifMeds" runat="server" ClientIDMode="Static" placeholder="Leave blank for None" CssClass="pif-input" /></div>
            </div>
            <div class="pif-row">
              <div class="pif-fg"><label>Previous EEG</label>
                <asp:DropDownList ID="pifPreviousEEG" runat="server" ClientIDMode="Static" CssClass="pif-input">
                    <asp:ListItem Value="Unknown">Unknown</asp:ListItem>
                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                    <asp:ListItem Value="No">No</asp:ListItem>
                </asp:DropDownList>
              </div>
              <div class="pif-fg"><label>Sleep Deprived Before Recording?</label>
                <asp:DropDownList ID="pifSleep" runat="server" ClientIDMode="Static" CssClass="pif-input">
                    <asp:ListItem Value="No">No</asp:ListItem>
                    <asp:ListItem Value="Yes">Yes</asp:ListItem>
                </asp:DropDownList>
              </div>
            </div>

            <div class="alrt err" id="pifErr"></div>
            <button type="button" class="bpri" style="margin-top:6px" onclick="goSt(3)">Continue to File Upload →</button>
          </div></div>

          <!-- Step 3: Upload -->
          <div id="st3" class="ww" style="display:none"><div class="wc">
            <button type="button" class="bbk" onclick="goSt(2)"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M19 12H5M12 19l-7-7 7-7"/></svg> Back</button>
            <div class="wt">Step 3 — Upload EEG File</div>
            <div class="wd" id="upDsc">Upload your Eyes Closed (EC) EEG recording for analysis</div>
            <div id="fSI" style="display:none" class="fsi">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="var(--t7)" stroke-width="2"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
              <div><div class="fn" id="fSN">file.edf</div><div class="fs2" id="fSS">0 KB</div></div>
              <svg style="margin-left:auto;color:var(--t6)" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
            </div>
            <div class="upz" id="upz" onclick="tUp()" ondragover="dOv(event)" ondragleave="dLv()" ondrop="dDr(event)">
              <svg style="color:var(--g300);margin-bottom:14px" width="44" height="44" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><polyline points="16 16 12 12 8 16"/><line x1="12" y1="12" x2="12" y2="21"/><path d="M20.39 18.39A5 5 0 0018 9h-1.26A8 8 0 103 16.3"/></svg>
              <div class="upt">Drop .edf file here, or click to browse</div>
              <div class="uph">Format: <strong>.edf only</strong> · Max 100MB</div>
              <div class="upbdg" id="upBdg">Condition: Eyes Closed (EC)</div>
              <button type="button" class="bup" onclick="event.stopPropagation();tUp()">Browse File</button>
            </div>
            <asp:FileUpload ID="eegFileUpload" runat="server" ClientIDMode="Static" Accept=".edf" style="display:none" />
            <div class="alrt err" id="upErr"></div>
            <div class="frq">
              <div class="frqt">Requirements</div>
              <div class="frqi">• Must be <strong>.edf</strong> (European Data Format) only</div>
              <div class="frqi">• Electrode system: 10-20 International (19 channels minimum)</div>
              <div class="frqi">• Sampling rate: 256 Hz recommended · Min duration: 2 min</div>
            </div>
            <asp:Button ID="btnStartAnalysis" runat="server" ClientIDMode="Static" Text="▶ Start Analysis" CssClass="bpri" style="margin-top:18px" OnClick="btnStartAnalysis_Click" OnClientClick="return startAn();" /> 
          </div></div>

          <!-- Step 4: Analysis (Processing) -->
          <div id="st4" class="anw" style="display:none"><div class="anc">
            <div style="font-family:'Syne',sans-serif;font-size:1.15rem;font-weight:700">Processing EEG Signals</div>
            <div style="font-size:.86rem;color:var(--g400);margin-top:4px" id="anFl">Analyzing: demo_eeg_recording.edf</div>
            <div class="wvw"><canvas id="eegWave" width="600" height="170"></canvas></div>
            <div class="chg" id="chG"></div>
            <div class="pgw"><div class="pgi" id="pgB" style="width:0%"></div></div>
            <div style="font-size:.78rem;color:var(--g400);text-align:right;margin-top:3px" id="pgPct">0%</div>
            <div class="anst"><span class="spin" id="anSp"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 12a9 9 0 11-18 0 9 9 0 0118 0z" stroke-opacity=".2"/><path d="M12 3a9 9 0 019 9"/></svg></span><span id="anSt">Initializing...</span></div>
            <!-- Error state -->
            <div id="anErr" style="display:none;margin-top:18px;padding:14px 16px;background:var(--rhb);border-radius:11px;font-size:.88rem;color:#b91c1c;gap:10px;align-items:center">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><line x1="15" y1="9" x2="9" y2="15"/><line x1="9" y1="9" x2="15" y2="15"/></svg>
              <div><strong>Analysis Failed.</strong> <span id="anErrMsg">Please try again.</span></div>
            </div>
          </div></div>

          <!-- Step 5: Report Result -->
          <div id="st5" class="ww" style="display:none"><div class="wc" style="max-width:740px">
            <div class="wt" style="display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:10px">
              <span>Step 5 — Analysis Complete</span>
              <div style="display:flex;gap:8px;flex-wrap:wrap">
                <span id="rpt5DemoBadge" style="display:none;padding:4px 10px;background:#fef3c7;border:1px solid #fcd34d;border-radius:20px;font-size:.72rem;font-weight:700;color:#92400e">⚠ Demo Mode – No Model Loaded</span>
                <span id="rpt5RiskBadge" class="bdg bl" style="font-size:.82rem;padding:5px 12px">LOW RISK</span>
              </div>
            </div>
            <div class="wd" id="rpt5Sub">CNN-BiLSTM-Attention analysis results for your EEG recording.</div>

            <!-- AI Score Card -->
            <div id="rpt5ScoreCard" style="margin-top:20px;border-radius:14px;padding:20px 24px;background:linear-gradient(135deg,#0d3d38,#1a6358);color:white;display:flex;align-items:center;gap:24px;flex-wrap:wrap">
              <div style="text-align:center;min-width:90px">
                <div style="font-size:2.6rem;font-family:'Syne',sans-serif;font-weight:800;line-height:1" id="rpt5Prob">—%</div>
                <div style="font-size:.7rem;opacity:.65;margin-top:4px;text-transform:uppercase;letter-spacing:.06em">MDD Probability</div>
              </div>
              <div style="width:1px;height:60px;background:rgba(255,255,255,.18)"></div>
              <div style="flex:1;min-width:200px">
                <div style="font-size:.78rem;opacity:.6;text-transform:uppercase;letter-spacing:.06em;margin-bottom:6px">AI Verdict</div>
                <div style="font-size:1.15rem;font-weight:700;font-family:'Syne',sans-serif" id="rpt5Verdict">—</div>
                <div style="font-size:.8rem;opacity:.6;margin-top:4px" id="rpt5VoteSummary">— epochs analysed</div>
              </div>
              <div style="text-align:center;min-width:90px">
                <div style="font-size:2.2rem;font-family:'Syne',sans-serif;font-weight:700;line-height:1" id="rpt5Conf">—%</div>
                <div style="font-size:.7rem;opacity:.65;margin-top:4px;text-transform:uppercase;letter-spacing:.06em">Confidence</div>
              </div>
            </div>

            <!-- Biomarkers -->
            <div style="margin-top:22px">
              <div style="font-size:.78rem;font-weight:700;color:var(--g600);text-transform:uppercase;letter-spacing:.08em;margin-bottom:12px">qEEG Biomarkers</div>
              <div id="rpt5Biomarkers" style="display:grid;grid-template-columns:1fr 1fr;gap:12px"></div>
            </div>

            <!-- Technical Summary -->
            <div style="margin-top:20px;padding:16px 18px;background:var(--g100);border-radius:12px;font-size:.82rem">
              <div style="font-weight:700;color:var(--g600);text-transform:uppercase;letter-spacing:.08em;font-size:.72rem;margin-bottom:10px">Technical Details (from EDF Header)</div>
              <div id="rpt5Tech" style="display:grid;grid-template-columns:1fr 1fr;gap:6px 20px;color:var(--g600)"></div>
            </div>

            <!-- Finding -->
            <div id="rpt5Finding" class="rpt-finding low" style="margin-top:18px;padding:14px 16px;border-radius:11px;font-size:.84rem;line-height:1.6"></div>

            <!-- Clinical Correlation Note -->
            <div style="margin-top:14px;padding:12px 16px;background:#fffbeb;border:1px solid #fcd34d;border-radius:10px;font-size:.78rem;color:#92400e;line-height:1.5">
              ⚕️ <strong>Clinical Note:</strong> This AI-assisted EEG analysis is a screening tool only. It is not a substitute for clinical diagnosis. Formal diagnosis requires DSM-5 / ICD-11 criteria assessed by a qualified clinician.
            </div>

            <!-- Actions -->
            <div style="margin-top:22px;display:flex;gap:10px;flex-wrap:wrap">
              <button type="button" class="bpri" id="rpt5DlBtn" onclick="dlRpt5()" style="flex:1;min-width:160px">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" style="margin-right:6px;vertical-align:middle"><path d="M21 15v4a2 2 0 01-2 2H5a2 2 0 01-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
                Download PDF Report
              </button>
              <button type="button" class="bpri" onclick="navTo('reports')" style="flex:1;min-width:160px;background:var(--t6)">
                <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" style="margin-right:6px;vertical-align:middle"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
                Go to My Reports
              </button>
              <button type="button" onclick="rstSess()" style="flex:1;min-width:140px;padding:12px;border:2px solid var(--g200);border-radius:var(--ra);background:white;color:var(--g600);font-family:'DM Sans',sans-serif;font-size:.9rem;cursor:pointer;transition:border .2s" onmouseover="this.style.borderColor='var(--t5)'" onmouseout="this.style.borderColor='var(--g200)'">
                + New Session
              </button>
            </div>
          </div></div>
        </div>
      </div>

      <!-- ── REPORTS ── -->
      <div class="pg" id="pgRep">
        <div class="pgt" id="repTitle">Patient Reports</div>
        <div class="pgs" id="repSubtitle">All patient EEG analysis sessions</div>
        <div style="margin-top:4px;display:flex;align-items:center;gap:8px" id="repRoleBadgeWrap">
          <span id="repRoleBadge" style="display:inline-flex;align-items:center;gap:6px;padding:4px 12px;border-radius:20px;font-size:.74rem;font-weight:700;background:#eff6ff;color:#1e40af;border:1px solid #bfdbfe">
            <svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
            Doctor Records — not visible to patients
          </span>
        </div>
        <div style="margin-top:22px">
          <div class="rtb">
            <div class="sw"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35"/></svg><asp:TextBox ID="rSrch" runat="server" ClientIDMode="Static" placeholder="Search by name or session ID..." CssClass="sw-input" oninput="fRep()" /></div>
            <select class="fsl" id="rkFil" onchange="fRep()"><option value="">All Risk Levels</option><option value="LOW">Healthy</option><option value="HIGH">MDD</option></select>
          </div>

          <!-- ── DOCTOR REPORTS TABLE ── -->
          <div class="card" id="repTableDoctor" style="display: none">
            <div class="chd">
              <div class="ctt" style="display:flex;align-items:center;gap:8px">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="var(--t7)" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                <span id="rCnt">Doctor — Patient Reports</span>
              </div>
            </div>
            <div class="cbd">
              <table id="docRepTable">
                <thead><tr><th>Session ID</th><th>Patient Name</th><th>Date & Time</th><th>Duration</th><th>Result</th><th>Confidence</th><th>Actions</th></tr></thead>
                <tbody id="rTb">
                    <asp:Repeater ID="rptDcotorPatientReport" runat="server">
                    <ItemTemplate>
                    <tr>

                    <td style="font-family:'Syne',sans-serif;font-weight:600;font-size:.8rem;color:var(--t7)">
                        <%# Eval("PkId") %>
                    </td>

                    <td>
                        <div class="pin"><%# Eval("Patients") %></div>
                    </td>

                    <td>
                        <%# Eval("RecordingDate","{0:yyyy-MM-dd}") %><br />
                        <span style="font-size:.73rem;color:var(--g400)">
                            <%# Eval("RecordingDate","{0:HH:mm}") %>
                        </span>
                    </td>

                    <td><%# Eval("DurationSeconds") %></td>

                    <td>
                    <span class='bdg <%# Eval("Result").ToString() == "HIGH" || Eval("Result").ToString() == "MDD" ? "bh" : "bl" %>'>
                        <%# Eval("Result").ToString() == "HIGH" || Eval("Result").ToString() == "MDD" ? "⚠ MDD" : "✓ Healthy" %>
                    </span>
                    </td>

                    <td><strong><%# Eval("Confidence") %>%</strong></td>

                    <td>
                    <div class="tas">
                    <button class="tbtn tv" onclick="vRep('<%# Eval("PkId") %>')">👁 View</button>
                    <button class="tbtn td" onclick="dlRepById('<%# Eval("PkId") %>')">⬇ PDF</button>
                    </div>
                    </td>

                    </tr>
                    </ItemTemplate>
                    </asp:Repeater>
                </tbody>
              </table>
              <div class="pag"><button type="button" class="pb" id="rPrv" onclick="rPg(-1)" disabled>← Previous</button><span class="pi" id="rPgT">Page 1</span><button type="button" class="pb" id="rNxt" onclick="rPg(1)">Next →</button></div>
            </div>
            <div style="padding:0 22px 14px;font-size:.73rem;color:var(--g400)" id="rPgI"></div>
          </div>

          <!-- ── PATIENT REPORTS TABLE ── -->
          <div class="card" id="repTablePatient" style="display:none">
            <div class="chd">
              <div class="ctt" style="display:flex;align-items:center;gap:8px">
                <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg>
                <span id="rCntP">Patient — My Reports</span>
              </div>
            </div>
            <div class="cbd">
              <table id="patRepTable">
                <thead><tr><th>Session ID</th><th>Session / Task</th><th>Date & Time</th><th>Duration</th><th>Result</th><th>Confidence</th><th>Actions</th></tr></thead>
                <tbody id="rTbP">
                    <asp:Repeater ID="rptPatientReports" runat="server">
                    <ItemTemplate>
                    <tr>

                    <td style="font-family:'Syne',sans-serif;font-weight:600;font-size:.8rem;color:var(--t7)">
                        <%# Eval("PkId") %>
                    </td>

                    <td>
                        <div class="pin"><%# Eval("Patients") %></div>
                    </td>

                    <td>
                        <%# Eval("RecordingDate","{0:yyyy-MM-dd}") %><br />
                        <span style="font-size:.73rem;color:var(--g400)">
                            <%# Eval("RecordingDate","{0:HH:mm}") %>
                        </span>
                    </td>

                    <td><%# Eval("DurationSeconds") %></td>

                    <td>
                    <span class='bdg <%# Eval("Result").ToString() == "HIGH" || Eval("Result").ToString() == "MDD" ? "bh" : "bl" %>'>
                        <%# Eval("Result").ToString() == "HIGH" || Eval("Result").ToString() == "MDD" ? "⚠ MDD" : "✓ Healthy" %>
                    </span>
                    </td>

                    <td><strong><%# Eval("Confidence") %>%</strong></td>

                    <td>
                    <div class="tas">
                    <button class="tbtn tv" onclick="vRep('<%# Eval("PkId") %>')">👁 View</button>
                    <button class="tbtn td" onclick="dlRepById('<%# Eval("PkId") %>')">⬇ PDF</button>
                    </div>
                    </td>

                    </tr>
                    </ItemTemplate>
                    </asp:Repeater>
                </tbody>
              </table>
              <div class="pag"><button type="button" class="pb" id="rPrvP" onclick="rPgP(-1)" disabled>← Previous</button><span class="pi" id="rPgTP">Page 1</span><button type="button" class="pb" id="rNxtP" onclick="rPgP(1)">Next →</button></div>
            </div>
            <div style="padding:0 22px 14px;font-size:.73rem;color:var(--g400)" id="rPgIP"></div>
          </div>

        </div>
      </div>

      <!-- ── SETTINGS ── -->
      <div class="pg" id="pgSet">
        <div class="pgt">Settings</div><div class="pgs">Manage your account preferences</div>
        <div style="margin-top:24px" class="sly">
          <div class="snv">
            <div class="snvi active" id="sn-profile" onclick="sTab('profile')"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>Profile</div>
            <div class="snvi" id="sn-notif" onclick="sTab('notif')"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8A6 6 0 006 8c0 7-3 9-3 9h18s-3-2-3-9M13.73 21a2 2 0 01-3.46 0"/></svg>Notifications</div>
            <div class="snvi" id="sn-device" onclick="sTab('device')"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="2" y="3" width="20" height="14" rx="2"/><line x1="8" y1="21" x2="16" y2="21"/><line x1="12" y1="17" x2="12" y2="21"/></svg>Device</div>
            <div class="snvi" id="sn-system" onclick="sTab('system')"><svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="3"/><path d="M12 1v4M12 19v4M4.22 4.22l2.83 2.83M16.95 16.95l2.83 2.83M1 12h4M19 12h4M4.22 19.78l2.83-2.83M16.95 7.05l2.83-2.83"/></svg>System</div>
          </div>
          <div class="spn">
            <div id="sp-profile">
              <div class="ssc">Personal Information</div>
              <div class="acbdg" id="sAccBadge"><div><div style="font-weight:700;font-size:.88rem" id="sAcTy">Doctor</div><div style="font-size:.75rem;color:var(--g400)">Account type cannot be changed</div></div></div>
              <div class="f2">
                <div class="fg"><label>First Name</label><asp:TextBox ID="sFn" runat="server" ClientIDMode="Static" CssClass="fg-input" /></div>
                <div class="fg"><label>Last Name</label><asp:TextBox ID="sLn" runat="server" ClientIDMode="Static" CssClass="fg-input" /></div>
              </div>
              <div class="f2">
                <div class="fg"><label>Email</label><asp:TextBox ID="sEm" runat="server" ClientIDMode="Static" TextMode="Email" CssClass="fg-input" /></div>
                <div class="fg"><label>Phone</label><asp:TextBox ID="sPh" runat="server" ClientIDMode="Static" CssClass="fg-input" /></div>
              </div>
              <div class="f2" id="drFlds">
                <div class="fg"><label>Department</label><asp:TextBox ID="sDpt" runat="server" ClientIDMode="Static" CssClass="fg-input" /></div>
                <div class="fg"><label>Medical License</label><asp:TextBox ID="sLic" runat="server" ClientIDMode="Static" CssClass="fg-input" /></div>
              </div>
              <div id="patFlds" style="display:none">
                <div class="fg"><label>Date of Birth</label><asp:TextBox ID="sDob" runat="server" ClientIDMode="Static" TextMode="Date" CssClass="fg-input" /></div>
              </div>
              <div style="padding-top:18px;border-top:1px solid var(--g200);margin-top:4px">
                <div class="ssc" style="border:none;padding:0;margin-bottom:14px">Change Password</div>
                <div class="f2">
                  <div class="fg"><label>Current Password</label><asp:TextBox ID="sCurPw" runat="server" ClientIDMode="Static" TextMode="Password" placeholder="••••••••" CssClass="fg-input" /></div>
                  <div class="fg"><label>New Password</label><asp:TextBox ID="sNewPw" runat="server" ClientIDMode="Static" TextMode="Password" placeholder="New password" CssClass="fg-input" /></div>
                </div>
              </div>
              <button type="button" class="sbtn" onclick="svPrf()">Save Changes</button>
            </div>
            <div id="sp-notif" style="display:none">
              <div class="ssc">Notification Preferences</div>
              <div class="nit"><div><div class="nin">Session Results</div><div class="nid">Notify when EEG analysis is complete</div></div><label class="tog"><asp:CheckBox ID="chkSession" runat="server" ClientIDMode="Static" Checked="true" /><span class="tsl"></span></label></div>
              <div class="nit"><div><div class="nin">High Risk Alerts</div><div class="nid">Immediate alert for HIGH risk results</div></div><label class="tog"><asp:CheckBox ID="chkHighRisk" runat="server" ClientIDMode="Static" Checked="true" /><span class="tsl"></span></label></div>
              <div class="nit"><div><div class="nin">Weekly Summary</div><div class="nid">Weekly digest of sessions</div></div><label class="tog"><asp:CheckBox ID="chkWeekly" runat="server" ClientIDMode="Static" /><span class="tsl"></span></label></div>
              <div class="nit"><div><div class="nin">Appointment Reminders</div><div class="nid">Remind me before scheduled sessions</div></div><label class="tog"><asp:CheckBox ID="chkReminders" runat="server" ClientIDMode="Static" Checked="true" /><span class="tsl"></span></label></div>
              <button type="button" class="sbtn" style="margin-top:18px" onclick="toast('Notification preferences saved.','tok')">Save Preferences</button>
            </div>
            <div id="sp-device" style="display:none">
              <div class="ssc">EEG Device Configuration</div>
              <div style="display:flex;align-items:center;gap:14px;padding:14px;background:var(--rlb);border-radius:10px;margin-bottom:18px"><div class="sdot" style="width:10px;height:10px"></div><div><div style="font-weight:700;font-size:.88rem;color:#15803d">Device Connected</div><div style="font-size:.76rem;color:#166534">NeuroScan Pro 64-channel · Serial: NS-2024-0872</div></div></div>
              <div class="f2"><div class="fg"><label>Sampling Rate (Hz)</label><asp:TextBox ID="devSampleRate" runat="server" ClientIDMode="Static" CssClass="fg-input" Text="256" /></div><div class="fg"><label>Channels</label><asp:TextBox ID="devChannels" runat="server" ClientIDMode="Static" CssClass="fg-input" Text="64" /></div></div>
              <div class="f2"><div class="fg"><label>Reference Electrode</label><select><option>Cz (Vertex)</option><option>Average</option><option>Linked Mastoids</option></select></div><div class="fg"><label>Notch Filter</label><select><option>50 Hz</option><option>60 Hz</option><option>Off</option></select></div></div>
              <button type="button" class="sbtn" onclick="toast('Device settings saved.','tok')">Save Device Settings</button>
            </div>
            <div id="sp-system" style="display:none">
              <div class="ssc">System Preferences</div>
              <div class="f2"><div class="fg"><label>Language</label><select><option>English</option><option>Bahasa Malaysia</option><option>Chinese (Simplified)</option></select></div><div class="fg"><label>Timezone</label><select><option>Asia/Kuala_Lumpur (GMT+8)</option><option>UTC</option><option>America/New_York</option></select></div></div>
              <div class="fg"><label>Report Export Format</label><select><option>PDF (Recommended)</option><option>DOCX</option><option>CSV</option></select></div>
              <button type="button" class="sbtn" onclick="toast('System preferences saved.','tok')">Save Settings</button>
            </div>
          </div>
        </div>
      </div>

    </div><!-- /mn -->
  </div><!-- /ab -->
</div><!-- /appScreen -->

    <asp:HiddenField ID="hfLowPct"  runat="server" ClientIDMode="Static" Value="0" />
    <asp:HiddenField ID="hfHighPct" runat="server" ClientIDMode="Static" Value="0" />
    <asp:HiddenField ID="hfEdfPath" runat="server" ClientIDMode="Static" />
    <asp:HiddenField ID="hfUserLoggedIn" runat="server" ClientIDMode="Static" Value="0" />
    <asp:HiddenField ID="hfUserRole" runat="server" ClientIDMode="Static" Value="" />
    <asp:HiddenField ID="hfUserName" runat="server" ClientIDMode="Static" Value="" />
    <asp:HiddenField ID="hfInferenceResult" runat="server" ClientIDMode="Static" Value="" />
    <asp:HiddenField ID="hfSelectedRole" runat="server" ClientIDMode="Static" Value="0" />
    <asp:HiddenField ID="hfSelectedRegisterRole" runat="server" ClientIDMode="Static" Value="1" />
    <asp:HiddenField ID="hfActiveAuthForm" runat="server" ClientIDMode="Static" Value="login" />
    <asp:HiddenField ID="hfReportFilePath" runat="server" ClientIDMode="Static" />
    <asp:Button ID="btnDownloadReport" runat="server" ClientIDMode="Static" style="display:none" OnClick="btnDownloadReport_Click" UseSubmitBehavior="false" />
    <asp:Button ID="btnViewReport" runat="server" ClientIDMode="Static" style="display:none" OnClick="btnViewReport_Click" UseSubmitBehavior="false" />

<script>
    // ── STATE ──
    let user = { nm: 'Dr. Ong Jing Xuen', role: 'doctor', ini: 'OJ', dept: 'Neurology Dept.', sub: 'MD-12345' };
    let lType = 'doctor', rType = 'doctor', curTask = 'EC', selFile = null;
    let dPgN = 1, rPgN = 1, PSZ = 5;
    // Separate report arrays: doctors see their submitted patient sessions; patients see only their own
    let doctorR = [{ id: '1', nm: 'Edward Tan Kean Wei', age: '28', sex: 'F', dob: '1997-07-22', dt: '2025-03-11', tm: '10:45', dur: '4.8', res: 'MDD', cf: 78, task: 'Eyes Closed (EC)', reason: 'MDD Screening', hx: 'Low mood', meds: 'Vitamin D', prevEeg: 'No', sleep: 'No', recDate: '2025-03-11', faa: '0.1547', faaZ: '1.72', fTheta: '2.98e-11', fThetaZ: '1.61', beta: '2.01e-11', betaZ: '1.23', delta: '5.20e-10', deltaZ: '0.74', prob: 63, epochs: 115, epochVotes: 72, sourceFile: 'my_eeg.edf', pdfUrl: null }];   // doctor's table — starts empty, grows when doctor submits a new session
    let patientR = [{ id: '1', nm: 'You', age: '28', sex: 'F', dob: '1997-07-22', dt: '2025-03-11', tm: '10:45', dur: '4.8', res: 'MODERATE', cf: 78, task: 'Eyes Closed (EC)', reason: 'MDD Screening', hx: 'Low mood', meds: 'Vitamin D', prevEeg: 'No', sleep: 'No', recDate: '2025-03-11', faa: '0.1547', faaZ: '1.72', fTheta: '2.98e-11', fThetaZ: '1.61', beta: '2.01e-11', betaZ: '1.23', delta: '5.20e-10', deltaZ: '0.74', prob: 63, epochs: 115, epochVotes: 72, sourceFile: 'my_eeg.edf', pdfUrl: null }];  // patient's table — starts empty, grows when patient submits their own session
    let allR = [], filtR = [];          // active list, set on login based on role
    let anTm = null, wvTm = null, curSess = null;

    // ── AUTH ──
    function setLT(t) {
        lType = t;
        G('hfSelectedRole').value = (t === 'doctor') ? '1' : '2';
        G('lDr').classList.toggle('active', t === 'doctor');
        G('lPt').classList.toggle('active', t === 'patient');
        const b = G('lRoleBadge'), tx = G('lRoleText');
        if (t === 'doctor') { b.className = 'role-badge doc'; tx.textContent = 'Signing in as a Doctor — full patient management access'; }
        else { b.className = 'role-badge pat'; tx.textContent = 'Signing in as a Patient — view your own session reports'; }
    }
    function setRT(t) { rType = t; G('hfSelectedRegisterRole').value = (t === 'doctor') ? '1' : '2'; G('rDr').classList.toggle('active', t === 'doctor'); G('rPt').classList.toggle('active', t === 'patient') }
    function showLg() { G('fLg').style.display = ''; G('fFg').style.display = 'none'; G('fRg').style.display = 'none' }
    function showFgt() { G('fLg').style.display = 'none'; G('fFg').style.display = '' }
    function showReg() { G('fLg').style.display = 'none'; G('fRg').style.display = '' }
    function tPw(id) { const i = G(id); i.type = i.type === 'password' ? 'text' : 'password' }

    //function doLogin() {
    //    // Email & password are optional — demo mode allows empty
    //    G('lErr').style.display = 'none';
    //    const em = G('lEm').value.trim();
    //    let nm, ini, dept, sub;
    //    if (lType === 'doctor') {
    //        nm = em ? `Dr. ${em.split('@')[0].replace(/\./g, ' ').replace(/\b\w/g, c => c.toUpperCase())}` : 'Dr. Ong Jing Xuen';
    //        ini = (nm.split(' ').slice(-2).map(w => w[0]).join('')).toUpperCase() || 'OJ';
    //        dept = 'Neurology Dept.'; sub = 'MD-12345';
    //    } else {
    //        nm = em ? em.split('@')[0].replace(/\./g, ' ').replace(/\b\w/g, c => c.toUpperCase()) : 'Alex Patient';
    //        ini = nm.split(' ').map(w => w[0]).slice(0, 2).join('').toUpperCase() || 'AP';
    //        dept = 'Patient Account'; sub = 'P-003';
    //    }
    //    user = { nm, role: lType, ini, dept, sub };
    //    launch();
    //}

    function doFgt() {
        if (!G('fgEm').value.trim()) { toast('Please enter your email.', 'ter'); return }
        G('fgOk').style.display = 'block'; setTimeout(() => { G('fgOk').style.display = 'none'; showLg() }, 2500);
    }

    //function doReg() {
    //    const fn = G('rFn').value.trim(), em = G('rEm').value.trim(), pw = G('rPw').value, cf = G('rCf').value;
    //    if (!fn || !em || !pw) { setA('rErr', 'Please fill in all fields.'); return }
    //    if (pw !== cf) { setA('rErr', 'Passwords do not match.'); return }
    //    G('rErr').style.display = 'none';
    //    const nm = rType === 'doctor' ? `Dr. ${fn}` : `${fn}`;
    //    user = { nm, role: rType, ini: fn.split(' ').map(w => w[0]).slice(0, 2).join('').toUpperCase(), dept: rType === 'doctor' ? 'Neurology Dept.' : 'Patient Account', sub: rType === 'doctor' ? 'MD-00000' : 'P-NEW' };
    //    launch();
    //}

    function doLogout() {
        G('appScreen').classList.remove('active'); G('appScreen').style.display = 'none';
        G('authScreen').classList.add('active'); G('authScreen').style.display = 'flex';
        G('udp').classList.remove('open'); stopAn(); showLg();
    }
    function setA(id, msg) { G(id).textContent = msg; G(id).style.display = 'block' }

    function launch() {
        G('hfUserLoggedIn').value = '1';   // ← add these 3 lines
        G('hfUserRole').value = user.role;
        G('hfUserName').value = user.nm;

        try {
            G('authScreen').classList.remove('active'); G('authScreen').style.display = 'none';
            G('appScreen').classList.add('active'); G('appScreen').style.display = 'flex';
            const isDoc = user.role === 'doctor';

            // Topbar
            G('tbNm').textContent = user.nm; G('tbAv').textContent = user.ini;
            G('tbRl').textContent = user.dept;
            const pill = G('tbRolePill'); pill.textContent = isDoc ? 'Doctor' : 'Patient';
            pill.className = 'role-pill ' + (isDoc ? 'doc' : 'pat');
            G('udpNm').textContent = user.nm; G('udpRl').textContent = isDoc ? 'Doctor · ' + user.dept : 'Patient';

            // Dashboard greeting
            G('dshGr').textContent = 'Welcome back, ' + user.nm;
            G('dshDp').textContent = isDoc ? 'Neurology Department · License: ' + user.sub : 'Patient ID: ' + user.sub;

            // Role context banner
            const b = G('ctxBanner');
            if (isDoc) { b.className = 'ctx-banner doc'; G('ctxTitle').textContent = 'Doctor Dashboard'; G('ctxDesc').textContent = 'Full access to all patient sessions, analysis tools and reports.'; }
            else { b.className = 'ctx-banner pat'; G('ctxTitle').textContent = 'Patient Dashboard'; G('ctxDesc').textContent = 'View your own EEG session history and analysis results.'; }

            // Show correct stats section
            G('docStats').style.display = isDoc ? '' : 'none';
            G('patStats').style.display = isDoc ? 'none' : '';

            // Dashboard table label — line 1366
            const dtt = G('dashTableTitle'); if (dtt) dtt.textContent = isDoc ? 'Recent Patient Sessions' : 'My Recent Sessions';
            const dts = G('dashTableSub'); if (dts) dts.textContent = isDoc ? 'Doctor view — all your submitted patient records' : 'Patient view — your personal EEG session history only';
            const thp = G('thPatient'); if (thp) thp.textContent = isDoc ? 'Patient' : 'Session';

            // Sidebar label
            G('sbRepLabel').textContent = isDoc ? 'Patient Reports' : 'My Reports';

            // Reports page labels
            G('repTitle').textContent = isDoc ? 'Patient Reports' : 'My Reports';
            G('repSubtitle').textContent = isDoc ? 'All patient EEG analysis sessions' : 'Your personal EEG session history';
            const rtp = G('rThPatient'); if (rtp) rtp.textContent = isDoc ? 'Patient' : 'Session';
            // Reports role badge
            const rb = G('repRoleBadge');
            if (isDoc) { rb.style.background = '#eff6ff'; rb.style.color = '#1e40af'; rb.style.borderColor = '#bfdbfe'; rb.innerHTML = '<svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2"/><circle cx="12" cy="7" r="4"/></svg> Doctor Records — not visible to patients'; }
            else { rb.style.background = '#f0fdf4'; rb.style.color = '#15803d'; rb.style.borderColor = '#bbf7d0'; rb.innerHTML = '<svg width="11" height="11" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2"/><circle cx="9" cy="7" r="4"/></svg> Patient Records — your sessions only'; }

            // Settings
            const sat = G('sAcTy'); if (sat) sat.textContent = isDoc ? 'Doctor / Clinician' : 'Patient';
            const drf = G('drFlds'); if (drf) drf.style.display = isDoc ? '' : 'none';
            const ptf = G('patFlds'); if (ptf) ptf.style.display = isDoc ? 'none' : '';
            G('sFn').value = isDoc ? 'Dr. Ong Jing' : user.nm.split(' ')[0];
            G('sLn').value = isDoc ? 'Xuen' : user.nm.split(' ').slice(1).join(' ') || '';

            // New session search placeholder
            G('rSrch').placeholder = isDoc ? 'Search by patient name or session ID...' : 'Search your sessions...';

            // Update doctor stat: total patients
            const statEl = G('statTotal'); if (statEl) statEl.textContent = doctorR.length;

            // Show the correct HTML tables for this role
            console.log('launch isDoc:', isDoc, 'user.role:', user.role);
            G('dashTableDoctor').style.display = isDoc ? '' : 'none';
            G('dashTablePatient').style.display = isDoc ? 'none' : '';
            G('repTableDoctor').style.display = isDoc ? '' : 'none';
            G('repTablePatient').style.display = isDoc ? 'none' : '';

            // Point allR to the correct role-specific data store
            // Doctors see doctorR; patients see patientR — completely separate tables
            allR = isDoc ? doctorR : patientR;
            filtR = [...doctorR]; filtRP = [...patientR]; dPgN = 1; rPgN = 1; dPgNP = 1; rPgNP = 1;

            // Patient summary cards
            //if (!isDoc && patientR.length > 0) {
            //    const last = patientR[0];
            //    const rmap = { LOW: ['risk-low', 'var(--rl)'], MODERATE: ['risk-mod', 'var(--rm)'], HIGH: ['risk-high', 'var(--rh)'] };
            //    const [cls, col] = rmap[last.res] || ['risk-low', 'var(--rl)'];
            //    const pCard = G('patLastRisk');
            //    if (pCard) {
            //        pCard.className = 'ps-card ' + cls;
            //        const psVal = pCard.querySelector('.ps-val');
            //        if (psVal) { psVal.textContent = last.res; psVal.style.color = col; }
            //    }
            //    if (G('patSessCount')) G('patSessCount').textContent = patientR.length;
            //    const avgCf = Math.round(patientR.reduce((s, r) => s + r.cf, 0) / patientR.length);
            //    if (G('patAvgConf')) G('patAvgConf').textContent = avgCf + '%';
            //    if (G('patConfBar')) G('patConfBar').style.width = avgCf + '%';
            //}

            const b2 = G('anBtn'); if (b2) b2.disabled = false;
            renRep(); updateHighRisk(); navTo('dashboard');
        } catch (e) { console.log('launch error:', e.message); }
        fetchModelInfo();
    }

    // ── MODEL INFO ──
    function fetchModelInfo() {
        const d = window.__dpModelMetrics;
        if (!d) return;
        const live = d.mode === 'Live';
        // Mode badge
        const modeEl = G('mdlMode');
        modeEl.textContent = live ? 'Live' : 'Demo';
        modeEl.style.color = live ? '#15803d' : 'var(--rm)';
        modeEl.style.background = live ? 'var(--rlb)' : 'var(--rmb)';
        // Dot colour
        G('mdlDot').style.background = live ? '#22c55e' : '#f59e0b';
        // Metrics — show if available, else show N/A
        function setMetric(valId, barId, val) {
            if (val != null && val > 0) { G(valId).textContent = val + '%'; G(barId).style.width = val + '%'; }
            else { G(valId).textContent = 'N/A'; G(barId).style.width = '0%'; }
        }
        setMetric('mdlAcc', 'mdlAccBar', d.val_acc);
        setMetric('mdlSens', 'mdlSensBar', d.val_sens);
        setMetric('mdlF1', 'mdlF1Bar', d.val_f1);
    }

    // ── NAV ──
    function navTo(pg) {
        ['dashboard', 'newSession', 'reports', 'settings'].forEach(p => { G('nv-' + p).classList.toggle('active', p === pg) });
        G('pgDash').classList.toggle('active', pg === 'dashboard');
        G('pgSess').classList.toggle('active', pg === 'newSession');
        G('pgRep').classList.toggle('active', pg === 'reports');
        G('pgSet').classList.toggle('active', pg === 'settings');
        G('udp').classList.remove('open');
        if (pg === 'newSession') rstSess();
    }
    function togDp() { G('udp').classList.toggle('open') }
    document.addEventListener('click', e => { if (!e.target.closest('.tbu')) G('udp').classList.remove('open') });

    // ── DASHBOARD ──
    let dPgNP = 1; // patient dashboard page
    function renDash() {
        if (user.role === 'doctor') {
            const src = doctorR;
            const total = src.length, pages = Math.ceil(total / PSZ) || 1, start = (dPgN - 1) * PSZ, sl = src.slice(start, start + PSZ);
            G('dTb').innerHTML = sl.length ? sl.map(r => tRow(r, 'doctor')).join('') :
                '<tr><td colspan="7" style="text-align:center;color:var(--g400);padding:30px;font-size:.88rem">No sessions yet. Start a new EEG session to see results here.</td></tr>';
            G('dPgI').textContent = total ? `Showing ${start + 1}–${Math.min(start + PSZ, total)} of ${total}` : 'No sessions';
            G('dPgT').textContent = `Page ${dPgN} of ${pages}`;
            G('dPrv').disabled = dPgN <= 1; G('dNxt').disabled = dPgN >= pages;
        } else {
            const src = patientR;
            const total = src.length, pages = Math.ceil(total / PSZ) || 1, start = (dPgNP - 1) * PSZ, sl = src.slice(start, start + PSZ);
            G('dTbP').innerHTML = sl.length ? sl.map(r => tRow(r, 'patient')).join('') :
                '<tr><td colspan="7" style="text-align:center;color:var(--g400);padding:30px;font-size:.88rem">No sessions yet. Start a new EEG session to see results here.</td></tr>';
            G('dPgIp').textContent = total ? `Showing ${start + 1}–${Math.min(start + PSZ, total)} of ${total}` : 'No sessions';
            G('dPgTP').textContent = `Page ${dPgNP} of ${pages}`;
            G('dPrvP').disabled = dPgNP <= 1; G('dNxtP').disabled = dPgNP >= pages;
        }
    }
    function dPg(d) { dPgN += d; renDash() }
    function dPgP(d) { dPgNP += d; renDash() }

    // ── REPORTS ──
    let rPgNP = 1, filtRP = []; // patient reports page & filtered list
    function fRep() {
        const q = G('rSrch').value.toLowerCase(), rk = G('rkFil').value;
        if (user.role === 'doctor') {
            filtR = doctorR.filter(r => (!q || r.nm.toLowerCase().includes(q) || r.id.toLowerCase().includes(q)) && (!rk || r.res === rk));
            rPgN = 1;
        } else {
            filtRP = patientR.filter(r => (!q || (r.nm || '').toLowerCase().includes(q) || r.id.toLowerCase().includes(q)) && (!rk || r.res === rk));
            rPgNP = 1;
        }
        renRep();
    }
    function renRep() {
        if (user.role === 'doctor') {
            const total = filtR.length, pages = Math.ceil(total / PSZ) || 1, start = (rPgN - 1) * PSZ, sl = filtR.slice(start, start + PSZ);
            G('rTb').innerHTML = sl.length ? sl.map(r => tRow(r, 'doctor')).join('') :
                `<tr><td colspan="7" style="text-align:center;padding:40px">
        <div style="color:var(--g300);margin-bottom:10px"><svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg></div>
        <div style="font-size:.9rem;font-weight:600;color:var(--g400)">No patient reports yet</div>
        <div style="font-size:.8rem;color:var(--g300);margin-top:4px">Submit an EEG session for a patient to generate reports.</div>
        <button type="button" onclick="navTo('newSession')" style="margin-top:14px;padding:8px 18px;background:var(--t8);color:white;border:none;border-radius:8px;font-family:'DM Sans',sans-serif;font-size:.84rem;cursor:pointer">+ New EEG Session</button>
      </td></tr>`;
            G('rCnt').textContent = `Doctor — Patient Reports (${total} total)`;
            G('rPgI').textContent = total ? `Showing ${start + 1}–${Math.min(start + PSZ, total)} of ${total}` : '';
            G('rPgT').textContent = `Page ${rPgN} of ${pages}`;
            G('rPrv').disabled = rPgN <= 1; G('rNxt').disabled = rPgN >= pages;
        } else {
            const total = filtRP.length, pages = Math.ceil(total / PSZ) || 1, start = (rPgNP - 1) * PSZ, sl = filtRP.slice(start, start + PSZ);
            G('rTbP').innerHTML = sl.length ? sl.map(r => tRow(r, 'patient')).join('') :
                `<tr><td colspan="7" style="text-align:center;padding:40px">
        <div style="color:var(--g300);margin-bottom:10px"><svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z"/><polyline points="14 2 14 8 20 8"/></svg></div>
        <div style="font-size:.9rem;font-weight:600;color:var(--g400)">No reports yet</div>
        <div style="font-size:.8rem;color:var(--g300);margin-top:4px">Complete an EEG session to generate your first report.</div>
        <button type="button" onclick="navTo('newSession')" style="margin-top:14px;padding:8px 18px;background:var(--t8);color:white;border:none;border-radius:8px;font-family:'DM Sans',sans-serif;font-size:.84rem;cursor:pointer">+ New EEG Session</button>
      </td></tr>`;
            G('rCntP').textContent = `Patient — My Reports (${total} total)`;
            G('rPgIP').textContent = total ? `Showing ${start + 1}–${Math.min(start + PSZ, total)} of ${total}` : '';
            G('rPgTP').textContent = `Page ${rPgNP} of ${pages}`;
            G('rPrvP').disabled = rPgNP <= 1; G('rNxtP').disabled = rPgNP >= pages;
        }
    }
    function rPg(d) { rPgN += d; renRep() }
    function rPgP(d) { rPgNP += d; renRep() }
    function updateHighRisk() { const c = allR.filter(r => r.res === 'HIGH').length; const el = G('highRiskCount'); if (el) el.textContent = c; const st = G('statTotal'); if (st && user.role === 'doctor') st.textContent = doctorR.length; }

    function tRow(r, role) {
        const cl = r.res === 'LOW' ? 'bl' : 'bh';
        const ic = r.res === 'LOW' ? '✓' : '⚠';
        const label = r.res === 'LOW' ? 'Healthy' : 'MDD';
        const ptCell = role === 'doctor'
            ? `<div class="pin">${r.nm}</div><div class="pid">${r.id}</div>`
            : `<div class="pin">${r.task || 'EEG Session'}</div><div class="pid">${r.id}</div>`;
        // Show PDF download button if PDF was generated, otherwise TXT fallback
        const dlBtn = r.pdfUrl
            ? `<button type="button" class="tbtn td" onclick="window.open('${API_BASE + r.pdfUrl}','_blank')">⬇ PDF</button>`
            : `<button type="button" class="tbtn td" onclick="dlRep(fSess('${r.id}'))">⬇ TXT</button>`;
        return `<tr>
    <td style="font-family:'Syne',sans-serif;font-weight:600;font-size:.8rem;color:var(--t7)">${r.id}</td>
    <td>${ptCell}</td>
    <td>${r.dt}<br><span style="font-size:.73rem;color:var(--g400)">${r.tm}</span></td>
    <td>${r.dur}</td>
    <td><span class="bdg ${cl}">${ic} ${label}</span></td>
    <td><strong>${r.cf}%</strong></td>
    <td><div class="tas"><button type="button" class="tbtn tv" onclick="vRep('${r.id}')">👁 View</button>${dlBtn}</div></td>
  </tr>`;
    }
    function fSess(id) { const src = user.role === 'doctor' ? doctorR : patientR; return src.find(s => s.id === id) || null }

    // ── MODAL ──
    function oModal(id) { G(id).classList.add('open') }
    function cModal(id) { G(id).classList.remove('open') }

    // ── SETTINGS ──
    function sTab(t) {
        ['profile', 'notif', 'device', 'system'].forEach(k => { G('sp-' + k).style.display = k === t ? '' : 'none'; G('sn-' + k).classList.toggle('active', k === t) });
    }
    function svPrf() {
        const fn = G('sFn').value.trim(), ln = G('sLn').value.trim();
        if (!fn) { toast('First name is required.', 'ter'); return }
        const full = `${fn} ${ln}`.trim(); user.nm = full;
        G('tbNm').textContent = full; G('dshGr').textContent = `Welcome back, ${full}`;
        G('udpNm').textContent = full; toast('Profile saved.', 'tok');
    }

    // ── SESSION ──
    let patInfo = {};
    // Store the last API result for Step 5
    let lastApiResult = null;

    // API base URL – change to your Flask server address if needed
    const API_BASE = '';

    function updRadio(el) {
        document.querySelectorAll('.radio-opt').forEach(o => o.classList.remove('sel-radio'));
        el.closest('.radio-opt').classList.add('sel-radio');
    }
    // Attach onchange to asp:RadioButton rendered inputs on page load
    function initRadios() {
        document.querySelectorAll('input[type="radio"]').forEach(r => {
            r.addEventListener('change', function () { updRadio(this) });
        });
    }
    function selTk(t) {
        curTask = t;
        G('hfCondition').value = t;
        G('tyC').classList.toggle('sel', t === 'EC'); G('tyO').classList.toggle('sel', t === 'EO');
        G('selLbl').textContent = t === 'EC' ? 'Eyes Closed (EC)' : 'Eyes Open (EO)';
        const lb = t === 'EC' ? 'Eyes Closed (EC)' : 'Eyes Open (EO)';
        G('upDsc').textContent = `Upload your ${lb} EEG recording for analysis`;
        G('upBdg').textContent = `Condition: ${t === 'EC' ? 'Eyes Closed (EC)' : 'Eyes Open (EO)'}`;
    }
    function updStepProg(n) {
        for (let i = 1; i <= 5; i++) {
            const el = G('sp' + i); if (!el) continue;
            el.classList.remove('active', 'done');
            if (i < n) el.classList.add('done');
            else if (i === n) el.classList.add('active');
        }
        for (let i = 1; i <= 4; i++) { const l = G('spL' + i); if (l) l.classList.toggle('done', i < n); }
    }
    function goSt(n) {
        if (n === 3) {
            const nm = G('pifName').value.trim(), age = G('pifAge').value.trim();
            if (!nm) { G('pifErr').textContent = 'Full Name is required.'; G('pifErr').style.display = 'block'; return }
            if (!age) { G('pifErr').textContent = 'Age is required.'; G('pifErr').style.display = 'block'; return }
            G('pifErr').style.display = 'none';
            const reason = document.querySelector('input[type="radio"]:checked');
            patInfo = {
                name: nm,
                age: age, sex: G('pifSex').value, dob: G('pifDob').value || 'N/A',
                recDate: G('pifRecDate').value || new Date().toISOString().slice(0, 10),
                reason: reason ? reason.value : 'MDD Screening',
                medical_history: G('pifHx').value.trim() || 'None',
                medications: G('pifMeds').value.trim() || 'None',
                previous_eeg: G('pifPreviousEEG').value,
                sleep_deprived: G('pifSleep').value,
                recording_condition: curTask || 'EC'
            };
            const lb = curTask === 'EC' ? 'Eyes Closed (EC) – resting state' : 'Eyes Open (EO) – resting state';
            G('upDsc').textContent = `Upload ${lb} EEG recording for ${nm}`;
            G('upBdg').textContent = `Condition: ${curTask === 'EC' ? 'Eyes Closed' : 'Eyes Open'}`;
        }
        ['st1', 'st2', 'st3', 'st4', 'st5'].forEach((id, i) => G(id).style.display = (i + 1 === n) ? '' : 'none');
        updStepProg(n);
        window.scrollTo({ top: 0, behavior: 'smooth' });
    }
    function rstSess() {
        selFile = null; stopAn(); patInfo = {}; lastApiResult = null;
        G('upz').classList.remove('hf', 'dov'); G('fSI').style.display = 'none'; G('upErr').style.display = 'none';
        if (G('edfIn')) G('edfIn').value = '';
        if (G('anErr')) G('anErr').style.display = 'none';
        G('anSp').style.display = ''; G('pgB').style.width = '0%'; G('pgPct').textContent = '0%'; G('anSt').textContent = 'Initializing...';
        // Clear all form fields
        if (G('pifName')) G('pifName').value = '';
        if (G('pifAge')) G('pifAge').value = '';
        if (G('pifDob')) G('pifDob').value = '';
        if (G('pifRecDate')) G('pifRecDate').value = '';
        if (G('pifHx')) G('pifHx').value = '';
        if (G('pifMeds')) G('pifMeds').value = '';
        if (G('pifSex')) G('pifSex').value = 'M';
        if (G('pifPrevEeg')) G('pifPrevEeg').value = 'Unknown';
        if (G('pifSleep')) G('pifSleep').value = 'No';
        // Reset reason radio to default (asp:RadioButton renders as input[type=radio])
        const radios = document.querySelectorAll('input[type="radio"]');
        if (radios.length) {
            radios[0].checked = true;
            document.querySelectorAll('.radio-opt').forEach(o => o.classList.remove('sel-radio'));
            radios[0].closest('.radio-opt').classList.add('sel-radio');
        }
        goSt(1);
    }
    function tUp() { G('eegFileUpload').click() }
    function dOv(e) { e.preventDefault(); G('upz').classList.add('dov') }
    function dLv() { G('upz').classList.remove('dov') }
    function dDr(e) { e.preventDefault(); G('upz').classList.remove('dov'); const f = e.dataTransfer.files[0]; if (f) pFile(f) }
    document.getElementById('eegFileUpload').onchange = function (e) {
        if (e.target.files[0]) pFile(e.target.files[0]);
    };
    function pFile(f) {
        const err = G('upErr');
        if (!f.name.toLowerCase().endsWith('.edf')) { err.textContent = '❌ Only .edf files accepted.'; err.style.display = 'block'; return }
        if (f.size > 100 * 1024 * 1024) { err.textContent = '❌ File too large (max 100MB).'; err.style.display = 'block'; return }
        err.style.display = 'none';
        selFile = f;
        G('hfEdfPath').value = f.name;
        G('upz').classList.add('hf'); G('fSI').style.display = 'flex';
        G('fSN').textContent = f.name; G('fSS').textContent = (f.size / 1024).toFixed(1) + ' KB';
    }

    // ── START ANALYSIS – calls Flask API ──
    function startAn() {
        // ── ADD: validate file is selected before proceeding ──
        if (!selFile) {
            const err = G('upErr');
            err.textContent = '❌ Please upload an EDF file before starting analysis.';
            err.style.display = 'block';
            return false;  // return false prevents the server postback
        }

        const fname = selFile ? selFile.name : 'no file selected';
        goSt(4);
        G('anFl').textContent = `Analyzing: ${fname}`;
        G('anErr').style.display = 'none';
        startWv();

        const stages = [
            'Uploading EDF file to server...',
            'Loading EDF channel data...',
            'Applying notch & bandpass filters...',
            'Running ICA artifact removal...',
            'Extracting alpha wave features...',
            'Computing Frontal Alpha Asymmetry (FAA)...',
            'Extracting frontal theta & beta power...',
            'Running CNN-BiLSTM-Attention classifier...',
            'Aggregating epoch predictions...',
            'Generating ACNS-format PDF report...',
        ];
        let step = 0;
        anTm = setInterval(() => {
            if (step < stages.length - 1) {
                step++;
                const p = Math.round(step / stages.length * 90);
                G('pgB').style.width = p + '%';
                G('pgPct').textContent = p + '%';
                G('anSt').textContent = stages[step - 1];
            }
        }, 700);

    }

    // ── DEMO FALLBACK (no server) ──
    //function runDemoAn() {
    //    G('anSp').style.display = ''; G('anSt').textContent = 'Running demo analysis...';
    //    startWv();
    //    const stages = ['Initializing signal processing...', 'Loading EDF channel data...', 'Applying bandpass filter (0.5–80.0 Hz)...', 'Extracting alpha wave features...', 'Computing Frontal Alpha Asymmetry (FAA)...', 'Extracting frontal theta power...', 'Computing global beta & delta power...', 'Running CNN-BiLSTM-Attention classifier...', 'Validating confidence thresholds...', 'Generating ACNS-format report...'];
    //    let step = 0;
    //    anTm = setInterval(() => {
    //        step++; const p = Math.round(step / stages.length * 100);
    //        G('pgB').style.width = p + '%'; G('pgPct').textContent = p + '%';
    //        if (stages[step - 1]) G('anSt').textContent = stages[step - 1];
    //        if (step >= stages.length) {
    //            clearInterval(anTm); cancelAnimationFrame(wvTm);
    //            G('anSt').textContent = '✓ Analysis complete (demo).'; G('anSp').style.display = 'none';
    //            const rndG = () => (Math.random() - .5) * 2;
    //            const faa = (Math.random() * 0.5 + 0.05).toFixed(4);
    //            const faaZ = ((parseFloat(faa) - 0.05) / 0.10).toFixed(2);
    //            const fTheta = (2e-11 + Math.random() * 3e-11);
    //            const fThetaZ = (Math.random() * 2 + 0.3).toFixed(2);
    //            const beta = (0.8e-11 + Math.random() * 4e-11);
    //            const betaZ = (Math.random() * 1.8 + 0.2).toFixed(2);
    //            const delta = (3e-11 + Math.random() * 2e-10);
    //            const deltaZ = (Math.random() * 1.2).toFixed(2);
    //            const prob = Math.round(55 + Math.random() * 40);
    //            const epochs = Math.round(100 + Math.random() * 40);
    //            const epochVotes = Math.round(epochs * prob / 100);
    //            const cf = Math.round(68 + Math.random() * 27);
    //            let risk = 'LOW'; if (prob >= 75) risk = 'HIGH'; else if (prob >= 50) risk = 'MODERATE';
    //            const fname = selFile ? selFile.name : `${(patInfo.name || 'demo').replace(/\s+/g, '_')}_EEG.edf`;
    //            const demoData = {
    //                session_id: `EEG-${new Date().getFullYear()}-${String(allR.length + 100).padStart(3, '0')}`,
    //                risk, prob_pct: prob, confidence_pct: cf, demo: true,
    //                result: { file: fname, overall: prob >= 50 ? 'MDD' : 'Healthy', avg_prob: prob / 100, mdd_votes: epochVotes, total_epochs: epochs, confidence: 'High' },
    //                biomarkers: { alpha_asymmetry: parseFloat(faa), frontal_theta: fTheta, global_beta: beta, global_delta: delta },
    //                tech_info: { record_date: 'N/A (demo)', n_channels: 19, sfreq: 256, highpass: 1, lowpass: 45, duration_sec: 300 },
    //                extra: {
    //                    faa_z: faaZ, f_thetaz: fThetaZ, betaz: betaZ, deltaz: deltaZ,
    //                    pdr: `${(9 + Math.random() * 2.5).toFixed(1)} Hz, ~${(0.9 + Math.random() * 1.1).toFixed(2)} µV`,
    //                    symmetry: risk === 'HIGH' ? 'Marked right-dominant asymmetry' : risk === 'MODERATE' ? 'Mild right-dominant asymmetry' : 'Symmetric (within 20%)',
    //                    artifact: `${(2 + Math.random() * 6).toFixed(1)}%`
    //                }
    //            };
    //            lastApiResult = demoData;
    //            setTimeout(() => renderStep5(demoData), 500);
    //        }
    //    }, 700);
    //}

    // ── RENDER STEP 5 from API result ──
    function renderStep5(d) {
        const risk = d.risk || 'LOW';
        const prob = d.prob_pct || 0;
        const conf = d.confidence_pct || 0;
        const r = d.result || {};
        const bm = d.biomarkers || {};
        const ti = d.tech_info || {};
        const ex = d.extra || {};
        const isDemo = !!d.demo;

        // Risk badge
        const riskCls = { HIGH: 'bh', MODERATE: 'bm', LOW: 'bl' };
        const riskIco = { HIGH: '↗', MODERATE: '→', LOW: '↘' };
        G('rpt5RiskBadge').textContent = `${riskIco[risk] || ''} ${risk} RISK`;
        G('rpt5RiskBadge').className = `bdg ${riskCls[risk] || 'bl'}`;
        G('rpt5DemoBadge').style.display = isDemo ? '' : 'none';

        // Score card
        G('rpt5Prob').textContent = `${prob}%`;
        G('rpt5Conf').textContent = `${conf}%`;
        G('rpt5Verdict').textContent = r.overall === 'MDD' ? 'MDD Pattern Detected' : 'No MDD Pattern';
        G('rpt5VoteSummary').textContent = `${r.mdd_votes || 0} / ${r.total_epochs || 0} epochs voted MDD`;

        // Score card bg colour by risk
        const bgMap = { HIGH: 'linear-gradient(135deg,#7f1d1d,#b91c1c)', MODERATE: 'linear-gradient(135deg,#78350f,#d97706)', LOW: 'linear-gradient(135deg,#0d3d38,#1a6358)' };
        G('rpt5ScoreCard').style.background = bgMap[risk] || bgMap.LOW;

        // Biomarkers — use severity labels directly from API (matches PDF report)
        const faa = parseFloat(bm.alpha_asymmetry || ex.faa || 0);
        const faaZ = parseFloat(ex.faa_z || 0);
        const fThetaZ = parseFloat(ex.f_thetaz || 0);
        const betaZ = parseFloat(ex.betaz || 0);
        const deltaZ = parseFloat(ex.deltaz || 0);

        // Severity: use API labels if available, fallback to z-score calc
        function sevFromLabel(lbl) {
            if (!lbl) return { cls: 'nm', lbl: 'Within normal', c: '#22c55e' };
            if (lbl === 'Abnormal') return { cls: 'el', lbl: 'Abnormal', c: '#ef4444' };
            if (lbl === 'Borderline') return { cls: 'me', lbl: 'Borderline', c: '#f59e0b' };
            return { cls: 'nm', lbl: 'Normal', c: '#22c55e' };
        }
        const bmsData = [
            { name: 'Frontal Alpha Asymmetry (FAA)', val: `${faa.toFixed(4)} (log R–L)`, ref: '< 0.05', z: faaZ, sev: sevFromLabel(ex.sev_faa) },
            { name: 'Frontal Theta Power (Fz)', val: bm.frontal_theta ? (+bm.frontal_theta).toExponential(3) + ' µV²/Hz' : 'N/A', ref: 'Normative ±1 SD', z: fThetaZ, sev: sevFromLabel(ex.sev_theta) },
            { name: 'Global Beta Power', val: bm.global_beta ? (+bm.global_beta).toExponential(3) + ' µV²/Hz' : 'N/A', ref: 'Normative ±1 SD', z: betaZ, sev: sevFromLabel(ex.sev_beta) },
            { name: 'Global Delta Power', val: bm.global_delta ? (+bm.global_delta).toExponential(3) + ' µV²/Hz' : 'N/A', ref: 'Normative ±1 SD', z: deltaZ, sev: sevFromLabel(ex.sev_delta) },
        ];
        G('rpt5Biomarkers').innerHTML = bmsData.map(b => {
            const s = b.sev;
            // Progress bar = severity level: Normal→25%, Borderline→60%, Abnormal→100%
            const pct = s.cls === 'el' ? 100 : s.cls === 'me' ? 60 : 25;
            return `<div style="background:var(--g100);border-radius:10px;padding:14px 16px">
      <div style="font-size:.78rem;font-weight:600;color:var(--g600);margin-bottom:2px">${b.name}</div>
      <div style="font-size:.92rem;font-weight:700;color:var(--g800)">${b.val}</div>
      <div style="height:6px;background:var(--g200);border-radius:3px;margin:8px 0"><div style="height:100%;width:${pct}%;background:#ef4444;border-radius:3px;transition:width .6s"></div></div>
      <div style="font-size:.72rem;color:#ef4444;font-weight:600">${s.lbl} · Ref: ${b.ref} (${ex.condition || 'EC'})</div>
    </div>`;
        }).join('');

        // Technical info
        const techRows = [
            ['Recording Date', ti.record_date || 'N/A'],
            ['Channels', ti.n_channels ? `${ti.n_channels} channels` : 'N/A'],
            ['Sampling Rate', ti.sfreq ? `${ti.sfreq} Hz` : 'N/A'],
            ['Duration', ti.duration_sec ? `${(ti.duration_sec / 60).toFixed(1)} min` : 'N/A'],
            ['PDR', ex.pdr || 'N/A'],
            ['Symmetry', ex.symmetry || 'N/A'],
            ['Bandpass', ti.highpass && ti.lowpass ? `${ti.highpass}–${ti.lowpass} Hz` : 'N/A'],
            ['Artefact Index', ex.artifact || 'N/A'],
        ];
        G('rpt5Tech').innerHTML = techRows.map(([k, v]) => `<div><span style="color:var(--g400)">${k}:</span> <strong style="color:var(--g800)">${v}</strong></div>`).join('');

        // Finding text
        const findingMap = {
            HIGH: `FAA = ${faa.toFixed(4)} (notably elevated). Right-dominant frontal alpha asymmetry consistent with left-frontal hypoactivation characteristic of MDD. Elevated frontal theta (z = +${fThetaZ}) consistent with depressive rumination. Beta hyperactivity (z = +${betaZ}) suggests cortical hyperarousal.`,
            MODERATE: `FAA = ${faa.toFixed(4)} (mildly elevated). Mild right-frontal alpha asymmetry with borderline frontal theta elevation (z = +${fThetaZ}). Findings are suggestive but not conclusive of MDD neurophysiological pattern. Clinical correlation recommended.`,
            LOW: `FAA = ${faa.toFixed(4)} (within normal limits). Frontal alpha symmetry preserved. No significant frontal theta elevation detected. EEG biomarker profile does not strongly suggest MDD at this time.`
        };
        const fClsMap = { HIGH: 'high', MODERATE: 'mod', LOW: 'low' };
        G('rpt5Finding').className = `rpt-finding ${fClsMap[risk] || 'low'}`;
        G('rpt5Finding').textContent = findingMap[risk] || 'N/A';
        G('rpt5Sub').textContent = isDemo ? 'Demo results (model not loaded). Upload model to run real inference.' :
            `CNN-BiLSTM-Attention results · Session ${d.session_id || ''}`;

        // Store PDF URL for download button
        G('rpt5DlBtn').dataset.pdfUrl = d.report_url || '';
        G('rpt5DlBtn').dataset.sessionId = d.session_id || '';
        G('rpt5DlBtn').textContent = d.report_url ? '⬇ Download PDF Report' : '⬇ Download TXT Report';

        // Add to reports table
        const sessionId = d.session_id || `EEG-${new Date().getFullYear()}-${String(allR.length + 100).padStart(3, '0')}`;
        const nr = {
            id: sessionId, nm: patInfo.name || (user && user.role === 'doctor' ? 'New Patient' : 'You'),
            age: patInfo.age || 'N/A', sex: patInfo.sex || 'N/A', dob: patInfo.dob || 'N/A',
            recDate: patInfo.recDate || new Date().toISOString().slice(0, 10),
            dt: new Date().toISOString().slice(0, 10), tm: new Date().toTimeString().slice(0, 5),
            dur: ti.duration_sec ? `${(ti.duration_sec / 60).toFixed(1)}:00` : '5:00',
            res: risk, cf: conf,
            task: curTask === 'EC' ? 'Eyes Closed (EC) – resting state' : 'Eyes Open (EO) – resting state',
            reason: patInfo.reason || 'MDD Screening',
            hx: patInfo.medical_history || 'None',
            meds: patInfo.medications || 'None',
            prevEeg: patInfo.previous_eeg || 'Unknown',
            sleep: patInfo.sleep_deprived || 'No',
            faa: faa.toFixed(4), faaZ: faaZ.toString(), fTheta: bm.frontal_theta ? (+bm.frontal_theta).toExponential(3) : 'N/A',
            fThetaZ: fThetaZ.toString(), beta: bm.global_beta ? (+bm.global_beta).toExponential(3) : 'N/A',
            betaZ: betaZ.toString(), delta: bm.global_delta ? (+bm.global_delta).toExponential(3) : 'N/A',
            deltaZ: deltaZ.toString(), pdr: ex.pdr || 'N/A', sym: ex.symmetry || 'N/A', art: ex.artifact || 'N/A',
            prob: prob, epochs: r.total_epochs || 0, epochVotes: r.mdd_votes || 0,
            sourceFile: selFile ? selFile.name : `demo_eeg.edf`,
            pdfUrl: d.report_url || null,
        };
        // Save new record into the correct role-specific store (not shared between roles)
        if (user.role === 'doctor') {
            doctorR.unshift(nr); allR = doctorR; filtR = [...doctorR];
        } else {
            nr.nm = 'You';
            patientR.unshift(nr); allR = patientR; filtRP = [...patientR];
        }
        renDash(); renRep(); updateHighRisk();
        toast('Analysis complete! Report saved to My Reports.', 'tok');
        goSt(5);
    }

    // ── DOWNLOAD STEP 5 REPORT ──
    function dlRpt5() {
        // Try to get file path from the last inference result
        const filePath = lastApiResult ? lastApiResult.report_url : null;

        if (filePath) {
            // ── Real inference — use same server download method ──
            document.getElementById('hfReportFilePath').value = filePath;
            __doPostBack('btnDownloadReport', '');
        } else {
            // ── Demo mode fallback — generate TXT ──
            const r = lastApiResult ? allR[0] : null;
            if (r) dlRep(r); else toast('No report available.', 'ter');
        }
    }

    function stopAn() { if (anTm) clearInterval(anTm); if (wvTm) cancelAnimationFrame(wvTm); anTm = null; wvTm = null }

    // ── EEG WAVE ──
    function startWv() {
        const cv = G('eegWave'), ctx = cv.getContext('2d'), W = cv.width, H = cv.height;
        // All 19 standard 10-20 channels
        const chs = ['Fp1', 'Fp2', 'F7', 'F3', 'Fz', 'F4', 'F8', 'T3', 'C3', 'Cz', 'C4', 'T4', 'T5', 'P3', 'Pz', 'P4', 'T6', 'O1', 'O2'];
        // Colour by brain region
        const colMap = { Fp1: '#3dbdad', Fp2: '#3dbdad', F7: '#1565C0', F3: '#1565C0', Fz: '#1565C0', F4: '#1565C0', F8: '#1565C0', T3: '#E65100', C3: '#2E7D8C', Cz: '#2E7D8C', C4: '#2E7D8C', T4: '#E65100', T5: '#E65100', P3: '#2E7D32', Pz: '#2E7D32', P4: '#2E7D32', T6: '#E65100', O1: '#6A1B9A', O2: '#6A1B9A' };
        const cols = chs.map(c => colMap[c] || '#3dbdad');
        const offs = chs.map((_, i) => i * (H / chs.length) + (H / chs.length) / 2);
        const phs = chs.map(() => Math.random() * Math.PI * 2);
        const fqs = chs.map(() => 0.04 + Math.random() * .06);
        const amps = chs.map(() => 4 + Math.random() * 8);
        let t = 0;
        G('chG').innerHTML = chs.map((c, i) => `<div class="chi"><div class="chn" style="color:${cols[i]}">${c}</div><div class="chv" id="cv${c}">0.00 µV</div></div>`).join('');
        function draw() {
            ctx.fillStyle = '#0d3d38'; ctx.fillRect(0, 0, W, H);
            ctx.strokeStyle = 'rgba(255,255,255,0.04)'; ctx.lineWidth = 1;
            for (let x = 0; x < W; x += 40) { ctx.beginPath(); ctx.moveTo(x, 0); ctx.lineTo(x, H); ctx.stroke() }
            for (let y = 0; y < H; y += 20) { ctx.beginPath(); ctx.moveTo(0, y); ctx.lineTo(W, y); ctx.stroke() }
            chs.forEach((c, i) => {
                ctx.beginPath(); ctx.strokeStyle = cols[i]; ctx.lineWidth = 1.2; ctx.shadowBlur = 3; ctx.shadowColor = cols[i];
                const amp = amps[i] + Math.sin(t * .01 + i) * 2;
                for (let x = 0; x < W; x++) { const n = (Math.random() - .5) * 1.5; const y = offs[i] - Math.sin((x + t) * fqs[i] + phs[i]) * amp - Math.sin((x + t) * fqs[i] * 2.3 + phs[i] * 1.5) * (amp * .3) + n; x === 0 ? ctx.moveTo(x, y) : ctx.lineTo(x, y) }
                ctx.stroke(); ctx.shadowBlur = 0;
                const val = (Math.sin(t * fqs[i] + phs[i]) * amp * 1.2).toFixed(2); const el = document.getElementById('cv' + c); if (el) el.textContent = val + ' µV';
            });
            t += 2; wvTm = requestAnimationFrame(draw);
        }
        draw();
    }

    // ── REPORT VIEW (ACNS FORMAT) ──
    function vRep(id) {
        const map = window.__dpFileMap || {};
        const filePath = map[id];

        if (!filePath) {
            toast('No report file found for this session.', 'ter');
            return;
        }

        // Trigger server to open/stream the PDF
        document.getElementById('hfReportFilePath').value = filePath;
        __doPostBack('btnViewReport', '');
    }

    //function dlRep(r) {
    //    if (!r) { toast('Report not found.', 'ter'); return }
    //    toast('Generating ACNS-format report...', 'tok');
    //    setTimeout(() => {
    //        const isDoc = user.role === 'doctor';
    //        const prob = r.prob || Math.round(r.cf * 0.95);
    //        const faa = r.faa || r.aai || '0.24';
    //        const epochs = r.epochs || 120; const epochVotes = r.epochVotes || Math.round(epochs * prob / 100);
    //        const sep = '='.repeat(72); const sub = '-'.repeat(72);
    //        const txt = [
    //            `EEG-Based MDD Screening Report`,
    //            `ACNS Guideline 7 Format | Tatum WO et al. J Clin Neurophysiol 2016;33:328-332`,
    //            `CONFIDENTIAL – For Clinical Use Only`,
    //            `AI-assisted screening tool | Not a substitute for clinical diagnosis`,
    //            `Formal diagnosis requires DSM-5 / ICD-11 criteria`,
    //            ``, sep,
    //            `SECTION 1 – HISTORY`, sep,
    //            `Patient Name          : ${isDoc ? r.nm : '[Confidential]'}`,
    //            `Patient / Study ID    : ${r.pid}`,
    //            `Age                   : ${r.age || 'N/A'}`,
    //            `Sex                   : ${r.sex || 'N/A'}`,
    //            `Date of Birth         : ${r.dob || 'N/A'}`,
    //            `Report Date           : ${r.dt} ${r.tm}`,
    //            `Source File           : ${r.sourceFile || r.id + '.edf'}`,
    //            `Reason for EEG        : ${r.reason || 'MDD Screening'}`,
    //            `Previous EEG          : ${r.prevEeg || 'Unknown'}`,
    //            `Medical History       : ${r.hx || 'None'}`,
    //            `Current Medications   : ${r.meds || 'None'}`,
    //            ``, sep,
    //            `SECTION 2 – TECHNICAL DESCRIPTION`, sep,
    //            `Recording Date        : ${r.recDate || r.dt} ${r.tm}`,
    //            `Recording Duration    : ${r.dur} (5.0 min)`,
    //            `No. of Channels       : 20 (19 standard)`,
    //            `Electrode System      : 10-20 International System`,
    //            `Sampling Rate         : 256.0 Hz`,
    //            `Bandpass Filter       : 0.5 – 80.0 Hz`,
    //            `Recording Condition   : ${r.task || 'Eyes Closed (EC) – resting state'}`,
    //            `Sleep Deprived        : ${r.sleep || 'No'}`,
    //            `Hyperventilation      : Not applicable (remote recording)`,
    //            `Photic Stimulation    : Not applicable (remote recording)`,
    //            `Analysis Model        : CNN-BiLSTM-Attention (DeepNet v2.1)`,
    //            ``, sep,
    //            `SECTION 3 – EEG DESCRIPTION`, sep,
    //            `Background Activity`, sub,
    //            `Posterior Dominant Rhythm (PDR) : ${r.pdr || '10.5 Hz, ~1.45 µV'}`,
    //            `Background Symmetry             : ${r.sym || 'Symmetric (within 20%)'}`,
    //            `Recording Condition             : ${r.task || 'Eyes Closed (EC) – resting state'}`,
    //            `Artefact Assessment             : ${r.art || 'Minimal'}`,
    //            ``,
    //            `Quantitative EEG Biomarkers (normative values: EC condition)`, sub,
    //            ``,
    //            `1. Frontal Alpha Asymmetry (FAA)`,
    //            `   FAA = logα(F4) – logα(F3). Positive FAA = right-dominant alpha, left hypoactivation.`,
    //            `   FAA Score (log R – log L)  : ${faa}   (Ref: < 0.05)   Status: ${parseFloat(faa) > 0.3 ? 'Notably elevated' : parseFloat(faa) > 0.1 ? 'Mildly elevated' : 'Within normal'}`,
    //            `   Left frontal alpha (F3)    : ${r.faaL || '1.942e-11 µV²/Hz'}`,
    //            `   Right frontal alpha (F4)   : ${r.faaR || '3.446e-11 µV²/Hz'}`,
    //            `   z-score                    : +${r.faaZ || '1.37'}`,
    //            ``,
    //            `2. Frontal Midline Theta Power (Fz, 4–8 Hz)`,
    //            `   Frontal theta power (Fz)   : ${r.fTheta || '2.488e-11 µV²/Hz'}   z = +${r.fThetaZ || '1.86'}   Status: ${parseFloat(r.fThetaZ || 1.86) > 1.5 ? 'Notably elevated' : 'Mildly elevated'}`,
    //            `   Finding: Elevated frontal theta consistent with depressive rumination.`,
    //            ``,
    //            `3. Global Beta Power (13–30 Hz)`,
    //            `   Global beta power          : ${r.beta || '1.359e-11 µV²/Hz'}   z = +${r.betaZ || '1.12'}   Status: ${parseFloat(r.betaZ || 1.12) > 1.5 ? 'Notably elevated' : 'Mildly elevated'}`,
    //            `   Finding: Elevated beta consistent with cortical hyperarousal.`,
    //            ``,
    //            `4. Global Delta Power (0.5–4 Hz)`,
    //            `   Global delta power         : ${r.delta || '3.644e-11 µV²/Hz'}   z = +${r.deltaZ || '0.76'}   Status: Within normative range`,
    //            `   Finding: Elevated delta may reflect disrupted cortical arousal.`,
    //            ``, sep,
    //            `SECTION 4 – IMPRESSION`, sep,
    //            `${r.res === 'HIGH' ? 'ABNORMAL EEG – SUGGESTIVE OF MDD' : r.res === 'MODERATE' ? 'EEG – BORDERLINE FINDINGS' : 'NORMAL EEG – NO MDD PATTERN'}`,
    //            ``,
    //            `AI Probability Score  : ${prob}%`,
    //            `Epoch Votes           : ${epochVotes} / ${epochs} (${Math.round(epochVotes / epochs * 100)}%)`,
    //            `Confidence            : ${r.cf}%`,
    //            ``,
    //            `Findings (by importance):`,
    //            `  1. AI screening probability ${prob}% (${epochVotes}/${epochs} epochs, ${r.cf >= 85 ? 'high' : 'moderate'} confidence)`,
    //            `  2. Frontal Alpha Asymmetry (FAA = ${faa}) — ${parseFloat(faa) > 0.3 ? 'notably' : 'mildly'} elevated`,
    //            `  3. Frontal theta z = +${r.fThetaZ || '1.86'} — ${parseFloat(r.fThetaZ || 1.86) > 1.5 ? 'notably' : 'mildly'} elevated`,
    //            `  4. Global beta z = +${r.betaZ || '1.12'} — consistent with cortical hyperarousal`,
    //            `  5. Global delta z = +${r.deltaZ || '0.76'} — disrupted cortical arousal`,
    //            `  6. PDR: ${r.pdr || '10.5 Hz (normal: 8–13 Hz)'}`,
    //            `  7. Background symmetry: ${r.sym || 'Within normal limits'}`,
    //            `  8. Artefact level: Minimal`,
    //            ``, sep,
    //            `SECTION 5 – CLINICAL CORRELATION`, sep,
    //            `${r.res === 'HIGH' ?
    //                'This EEG shows features commonly associated with Major Depressive Disorder (MDD):\nAbnormal frontal alpha asymmetry (left-frontal hypoactivation); elevated frontal theta\n(depressive rumination); elevated beta (cortical hyperarousal/anxiety); elevated delta\n(disrupted sleep-related brain patterns). These findings do not confirm diagnosis alone\nbut provide objective neurophysiological support for clinical evaluation.' :
    //                r.res === 'MODERATE' ?
    //                    'This EEG shows mild features that may be associated with MDD or subclinical depressive\nstates. Borderline FAA and theta elevation noted. Clinical assessment is recommended.' :
    //                    'This EEG does not show significant neurophysiological features commonly associated\nwith MDD. Biomarker values are within normative ranges.'}`,
    //            ``,
    //            `Recommendations:`,
    //            `  • Structured clinical interview (SCID-5 / MINI) — Confirm DSM-5 MDD criteria`,
    //            `  • Validated rating scales (PHQ-9, BDI-II, HDRS) — Quantify symptom severity`,
    //            `  • Sleep assessment (polysomnography / actigraphy) — Rule out sleep disruption`,
    //            `  • Repeat qEEG after 8 weeks treatment — FAA normalisation = treatment marker`,
    //            ``, sep,
    //            `REFERENCES`, sep,
    //            `• Tatum WO et al. (2016). ACNS Guideline 7. J Clin Neurophysiol 33(4):328-332.`,
    //            `• American Psychiatric Association (2022). DSM-5-TR.`,
    //            `• Baskaran A et al. (2012). Neuropharmacology 63(4):507-513.`,
    //            `• Davidson RJ (1998). Psychophysiology 35(5):607-614.`,
    //            `• Knott V et al. (2001). Psychiatry Res Neuroimaging 106(2):123-140.`,
    //            ``,
    //            `Report prepared by : AI EEG Analysis System v1.0 (DeepNet v2.1)`,
    //            `Date               : ${r.dt} ${r.tm}`,
    //            `Reviewed by        : ________________________________   Date: ___________`,
    //        ].join('\n');
    //        const b = new Blob([txt], { type: 'text/plain' }); const a = document.createElement('a');
    //        a.href = URL.createObjectURL(b); a.download = `${r.id}_ACNS_MDD_Report.txt`; a.click(); URL.revokeObjectURL(a.href);
    //    }, 600);
    //}

    function dlRepById(pkId) {
        const map = window.__dpFileMap || {};
        //// ── TEMP DEBUG — remove after fixing ──
        //console.log('__dpFileMap:', JSON.stringify(map));
        //console.log('Looking for pkId:', pkId, typeof pkId);
        //alert('Map keys: ' + Object.keys(map).join(', ') + '\nLooking for: ' + pkId);
        //// ── END DEBUG ──
        const filePath = map[pkId];

        if (!filePath) {
            toast('No report file found for this session.', 'ter');
            return;
        }

        // Set the hidden field value and trigger the server postback
        document.getElementById('hfReportFilePath').value = filePath;

        __doPostBack('btnDownloadReport', '');
    }

    // ── TOAST ──
    function toast(msg, cls = 'tok') { const t = G('toast'); t.textContent = msg; t.className = 'toast show ' + cls; setTimeout(() => { t.className = 'toast' }, 3200) }
    function G(id) { return document.getElementById(id) }

    window.addEventListener('load', function () {
        var lowPct = parseFloat(document.getElementById('hfLowPct').value) || 0;
        var highPct = parseFloat(document.getElementById('hfHighPct').value) || 0;

        var lowBar = G('riskLowBar'); if (lowBar) lowBar.style.width = (lowPct * 0.8) + 'px';
        var highBar = G('riskHighBar'); if (highBar) highBar.style.width = (highPct * 0.8) + 'px';
        var lowEl = G('riskLowPct'); if (lowEl) lowEl.textContent = lowPct + '% Low';
        var highEl = G('riskHighPct'); if (highEl) highEl.textContent = highPct + '% High';

        // ── Stay on correct auth form after postback ──────────────────
        var activeForm = G('hfActiveAuthForm').value;
        if (activeForm === 'register') {
            showReg();   // stay on register form if register postback failed
        } else {
            showLg();    // default — show login form
        }

        if (G('hfSelectedRole').value === '0') {
            G('hfSelectedRole').value = '1';
        }

        if (G('hfUserLoggedIn').value === '1') {
            user.role = G('hfUserRole').value;
            user.nm = G('hfUserName').value;
            user.ini = user.nm.split(' ').map(w => w[0]).slice(0, 2).join('').toUpperCase();
            user.dept = user.role === 'doctor' ? 'Neurology Dept.' : 'Patient Account';
            launch();

            const resultJson = G('hfInferenceResult').value;
            if (resultJson) {
                try {
                    const data = JSON.parse(resultJson);
                    if (data.error) {
                        navTo('newSession');
                        goSt(3);  // ← go back to step 3 upload page instead of staying on step 4
                        G('upErr').textContent = '❌ ' + data.error;
                        G('upErr').style.display = 'block';
                    } else {
                        navTo('newSession');
                        lastApiResult = data;
                        goSt(5);
                        renderStep5(data);
                    }
                } catch (e) {
                    navTo('newSession');
                    goSt(4);
                    G('anErr').style.display = 'flex';
                    G('anErrMsg').textContent = 'Inference returned invalid data.';
                }
            } 
        }
    });
    window.addEventListener('load', initRadios);
</script>
</form>
</body>
</html>
