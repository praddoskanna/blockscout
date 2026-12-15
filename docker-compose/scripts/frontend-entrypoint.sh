#!/bin/bash
set -e

node -e '
const fs = require("fs");
const path = require("path");

function buildFooterBlock(v) {
  const socials = [
    ["Telegram", "https://t.me/ozonechainlabs", "/assets/social-icons/telegram.png"],
    ["Twitter", "https://x.com/Ozone_chain", "/assets/social-icons/twitter.png"],
    ["Discord", "https://discord.com/invite/xfG5rgQps3", "/assets/social-icons/discord.png"],
    ["Medium", "https://medium.com/@Ozone_chain", "/assets/social-icons/medium.png"],
    ["Instagram", "https://www.instagram.com/ozone_chain/", "/assets/social-icons/instagram.png"],
    ["GitHub", "https://github.com/Ozone-chain", "/assets/social-icons/github.png"]
  ];
  const socialNodes = socials.map(([label, href, src]) =>
    `(0,${v.jsx})(${v.link},{className:"ozone-social-btn",href:"${href}",target:"_blank",rel:"noopener noreferrer","aria-label":"${label}",display:"inline-flex",alignItems:"center",justifyContent:"center",borderRadius:"full",_hover:{opacity:0.9,transform:"translateY(-1px)"},children:(0,${v.jsx})("img",{src:"${src}",alt:"${label}",style:{width:"38px",height:"38px",display:"block"}})})`
  ).join(",");

  return `${v.fn}=${v.useCb}(${v.arg}=>(0,${v.jsxs})(${v.box},{gridArea:${v.arg},children:[(0,${v.jsx})("img",{src:"/assets/configs/network_logo_dark.png",alt:"Ozone Chain",style:{height:"40px",width:"auto",objectFit:"contain",marginBottom:"16px"}}),(0,${v.jsx})(${v.text},{fontSize:"sm",lineHeight:"1.6",color:"#D8E9DC",mb:3,children:"Ozone Chain is the World\\u2019s first Quantum Resistant Blockchain that has integrated bleeding edge Quantum security technologies in its design."}),(0,${v.jsx})(${v.text},{fontSize:"sm",lineHeight:"1.6",color:"#D8E9DC",mb:5,children:"Ozone Scan is the leading \\u201CBlock Explorer\\u201D of Ozone Chain. It lets users to view public data on transactions, smart contracts, addresses and more on the Ozone Blockchain"}),(0,${v.jsxs})(${v.flex},{gap:3,flexWrap:"wrap",mb:6,children:[${socialNodes}]}),(0,${v.jsxs})(${v.flex},{columnGap:2,textStyle:"xs",alignItems:"center",color:"#B9D1BF",children:[(0,${v.jsx})("span",{children:"Powered by"}),(0,${v.jsx})(${v.link},{href:"https://www.blockscout.com",target:"_blank",display:"inline-flex",color:"#FFFFFF",_hover:{color:"#91E465"},children:(0,${v.jsx})(${v.icon},{name:"networks/logo-placeholder",width:"80px",height:4})})]}),(0,${v.jsxs})(${v.box},{mt:3,alignItems:"start",textStyle:"xs",color:"#A7C1AE",children:[t&&(0,${v.jsxs})(${v.text},{children:["Backend: ",(0,${v.jsx})(${v.link},{href:t,target:"_blank",children:${v.backendVer}})]}),${v.feVer}&&(0,${v.jsxs})(${v.text},{children:["Frontend: ",${v.feVer}]}),(0,${v.jsxs})(${v.text},{children:["Copyright ",${v.copySym}," Blockscout Limited 2023-",new Date().getFullYear()]})]})]}),[t,${v.backendVer},${v.feVer}])`;
}

function walk(d) {
  for (const e of fs.readdirSync(d, { withFileTypes: true })) {
    const p = path.join(d, e.name);
    if (e.isDirectory()) walk(p);
    else if (p.endsWith(".js")) {
      let s = fs.readFileSync(p, "utf8");
      let changed = false;

      const oldTitle = "\"/\":\"%network_name% blockchain explorer - View %network_name% stats\"";
      const newTitle = "\"/\":\"Ozone Scan - Block Explorer of Ozone Chain\"";
      if (s.includes(oldTitle)) {
        s = s.replaceAll(oldTitle, newTitle);
        changed = true;
      }

      if (s.includes("heroBanner") && s.includes("chain.name")) {
        const updated = s
          .replaceAll("chain.name, \" explorer\"", "chain.name, \" Explorer\"")
          .replaceAll("chain.name,\" explorer\"", "chain.name,\" Explorer\"")
          .replaceAll("chain.name} explorer`", "chain.name} Explorer`")
          .replaceAll("chain.name,\" blockchain explorer\"", "chain.name,\" Blockchain Explorer\"")
          .replaceAll("chain.name} blockchain explorer`", "chain.name} Blockchain Explorer`");
        if (updated !== s) {
          s = updated;
          changed = true;
        }
      }

      // Move Add-to-MetaMask button from Footer to TopBar near Settings
      if (s.includes("theme.topbar.bg")) {
        // Client bundle (_app)
        const oldClientBtn = "(0,i.jsxs)(A.$n,{variant:\"outline\",size:\"sm\",onClick:r,children:[(0,i.jsx)(v.A,{name:C.o[t].icon,boxSize:5}),\"Add \",d.A.chain.name]})";
        const newClientBtn = "(0,i.jsxs)(A.$n,{variant:\"outline\",size:\"xs\",mr:3,onClick:r,children:[(0,i.jsx)(v.A,{name:C.o[t].icon,boxSize:4}),\"Add \",d.A.chain.name]})";
        if (s.includes(oldClientBtn)) {
          s = s.replace(oldClientBtn, newClientBtn);
          changed = true;
        }
        const oldClientFooterRow = "children:[!d.A.UI.indexingAlert.intTxs.isHidden&&(0,i.jsx)(L,{}),(0,i.jsx)(S,{})]";
        const newClientFooterRow = "children:[!d.A.UI.indexingAlert.intTxs.isHidden&&(0,i.jsx)(L,{})]";
        if (s.includes(oldClientFooterRow)) {
          s = s.replace(oldClientFooterRow, newClientFooterRow);
          changed = true;
        }
        const oldClientTopbar = "(0,i.jsx)(eg,{}),!!d.A.UI.featuredNetworks.items";
        const newClientTopbar = "(0,i.jsx)(S,{}),(0,i.jsx)(eg,{}),!!d.A.UI.featuredNetworks.items";
        if (s.includes(oldClientTopbar)) {
          s = s.replace(oldClientTopbar, newClientTopbar);
          changed = true;
        }

        // Server bundle (2386.js)
        const oldServerBtn = "(0,i.jsxs)(h.$n,{variant:\"outline\",size:\"sm\",onClick:a,children:[(0,i.jsx)(u.A,{name:d.o[t].icon,boxSize:5}),\"Add \",s.A.chain.name]})";
        const newServerBtn = "(0,i.jsxs)(h.$n,{variant:\"outline\",size:\"xs\",mr:3,onClick:a,children:[(0,i.jsx)(u.A,{name:d.o[t].icon,boxSize:4}),\"Add \",s.A.chain.name]})";
        if (s.includes(oldServerBtn)) {
          s = s.replace(oldServerBtn, newServerBtn);
          changed = true;
        }
        const oldServerFooterRow = "children:[!c.A.UI.indexingAlert.intTxs.isHidden&&(0,i.jsx)(y.A,{}),(0,i.jsx)(f.A,{})]";
        const newServerFooterRow = "children:[!c.A.UI.indexingAlert.intTxs.isHidden&&(0,i.jsx)(y.A,{})]";
        if (s.includes(oldServerFooterRow)) {
          s = s.replace(oldServerFooterRow, newServerFooterRow);
          changed = true;
        }
        const oldServerTopbarDeps = "p=a(63381),m=e([n,d,h,u,p]);[n,d,h,u,p]=m.then?(await m)():m;";
        const newServerTopbarDeps = "p=a(63381),f=a(4953),m=e([n,d,h,u,p,f]);[n,d,h,u,p,f]=m.then?(await m)():m;";
        if (s.includes(oldServerTopbarDeps)) {
          s = s.replace(oldServerTopbarDeps, newServerTopbarDeps);
          const oldServerTopbar = "(0,i.jsx)(u.A,{}),!!l.A.UI.featuredNetworks.items";
          const newServerTopbar = "(0,i.jsx)(f.A,{}),(0,i.jsx)(u.A,{}),!!l.A.UI.featuredNetworks.items";
          if (s.includes(oldServerTopbar)) {
            s = s.replace(oldServerTopbar, newServerTopbar);
          }
          changed = true;
        }
      }

      if (s.includes("Made with") && s.includes("borderTopColor:\"border.divider\"")) {
        const footerLinksRe = /r=\[\{icon:"edit",iconSize:"16px",text:"Submit an issue",url:[\s\S]*?0xfB4aF6A8592041E9BcE186E5aC4BDbd2B137aD11"\}\]/;
        if (footerLinksRe.test(s)) {
          const ozoneIssueUrl = "https://github.com/Ozone-chain/ozonechain_quantum/issues/new?labels=BlockScout&body=%2ADescribe+your+issue+here.%2A%0A%0A%23%23%23+Environment%0A%2A+Elixir+Version%3A+1.14.5%0A%2A+Erlang+Version%3A+25%0A%2A+BlockScout+Version%3A+5.1.5%0A%0A%2A+User+Agent%3A+%60Mozilla%2F5.0+%28Windows+NT+10.0%3B+Win64%3B+x64%29+AppleWebKit%2F537.36+%28KHTML%2C+like+Gecko%29+Chrome%2F159.0.0.0+Safari%2F537.36%60%0A%0A%23%23%23+Steps+to+reproduce%0A%0A%2ATell+us+how+to+reproduce+this+issue.+If+possible%2C+push+up+a+branch+to+your+fork+with+a+regression+test+we+can+run+to+reproduce+locally.%2A%0A%0A%23%23%23+Expected+Behaviour%0A%0A%2ATell+us+what+should+happen.%2A%0A%0A%23%23%23+Actual+Behaviour%0A%0A%2ATell+us+what+happens+instead.%2A%0A&title=Ozone%3A+%3CIssue+Title%3E";
          const newLinks = `r=[{icon:"edit",iconSize:"16px",text:"Submit an issue",url:"${ozoneIssueUrl}"},{icon:"social/git",iconSize:"18px",text:"Contribute",url:"https://github.com/Ozone-chain/ozonechain_quantum"}]`;
          s = s.replace(footerLinksRe, newLinks);
          changed = true;
        }

        const oldFooterProps = "{as:\"footer\",borderTopWidth:\"1px\",borderTopColor:\"border.divider\"}";
        const newFooterProps = "{as:\"footer\",bg:\"#213629\",color:\"#E7F2E8\",borderTopWidth:\"1px\",borderTopColor:\"#2C4535\",css:{\"& a:not(.ozone-social-btn)\":{color:\"#D4E7D8\"},\"& a:not(.ozone-social-btn):hover\":{color:\"#91E465\"},\"& a.ozone-social-btn\":{color:\"#FFFFFF\"},\"& button\":{color:\"#E7F2E8\",borderColor:\"#85DC52\"},\"& button:hover\":{color:\"#91E465\",borderColor:\"#91E465\"}}}";
        if (s.includes(oldFooterProps)) {
          s = s.replace(oldFooterProps, newFooterProps);
          changed = true;
        }

        const clientRe2 = /k=n\.useCallback\(r=>\{let n=\{base:"blue\.600",_dark:"white"\};return\(0,i\.jsxs\)\(a\.a,\{gridArea:r,children:\[\(0,i\.jsxs\)\(o\.s,\{columnGap:2,textStyle:"xs",alignItems:"center",children:\[\(0,i\.jsx\)\("span",\{children:"Made with"\}\).*?\[t,null==e\?void 0:e\.backend_version,y\]\)/;
        const serverRe = /E=o\(\)\.useCallback\(a=>\{let r=\{base:"blue\.600",_dark:"white"\};return\(0,i\.jsxs\)\(s\.Box,\{gridArea:a,children:\[\(0,i\.jsxs\)\(s\.Flex,\{columnGap:2,textStyle:"xs",alignItems:"center",children:\[\(0,i\.jsx\)\("span",\{children:"Made with"\}\).*?\[t,e\?\.backend_version,w\]\)/;

        if (clientRe2.test(s)) {
          s = s.replace(clientRe2, buildFooterBlock({
            fn: "k", useCb: "n.useCallback", arg: "r", jsx: "i.jsx", jsxs: "i.jsxs",
            box: "a.a", flex: "o.s", text: "s.E", link: "g.N_", icon: "v.A",
            backendVer: "null==e?void 0:e.backend_version", feVer: "y", copySym: "b.C"
          }));
          changed = true;
        } else if (serverRe.test(s)) {
          s = s.replace(serverRe, buildFooterBlock({
            fn: "E", useCb: "o().useCallback", arg: "a", jsx: "i.jsx", jsxs: "i.jsxs",
            box: "s.Box", flex: "s.Flex", text: "s.Text", link: "p.N_", icon: "x.A",
            backendVer: "e?.backend_version", feVer: "w", copySym: "g.C"
          }));
          changed = true;
        }
      }

      if (changed) {
        fs.writeFileSync(p, s);
        console.log("Applied Ozone Scan overrides in", p);
      }
    }
  }
}
walk("/app/.next");
'

exec ./entrypoint.sh "$@"
