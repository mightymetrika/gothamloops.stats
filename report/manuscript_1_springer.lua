-- Pandoc filter for the assembled Manuscript 1 source.
-- Converts layout only; the R Markdown remains authoritative.
local function raw(s) return pandoc.RawBlock('latex', s) end
local function str(x) return pandoc.utils.stringify(x) end
local function latex(blocks)
  return pandoc.write(pandoc.Pandoc(blocks), 'latex', {wrap_text='none'}):gsub('%s+$', '')
end
local function inline(inlines)
  return latex({pandoc.Plain(inlines)})
end
local function tail(xs, n)
  local result = pandoc.List()
  for i=n,#xs do result:insert(xs[i]) end
  return result
end
local function starts(s, prefix) return s:sub(1,#prefix)==prefix end
local function replace_literal(s, old, new)
  local p, q = s:find(old,1,true)
  assert(p, 'Expected manuscript text not found: '..old)
  return s:sub(1,p-1)..new..s:sub(q+1)
end
local refs = {
  {'Chatterjee and Firat(2007)','ChatterjeeFirat2007','Chatterjee and Firat 2007'},
  {'Eldridge et~al.(2009)Eldridge, Ukoumunne, and Carlin','Eldridge2009','Eldridge et al.~2009'},
  {'Haslett and Govindaraju(2009)','HaslettGovindaraju2009','Haslett and Govindaraju 2009'},
  {'Koo and Li(2016)','KooLi2016','Koo and Li 2016'},
  {'Matejka and Fitzmaurice(2017)','MatejkaFitzmaurice2017','Matejka and Fitzmaurice 2017'},
  {'McGraw and Wong(1996)','McGrawWong1996','McGraw and Wong 1996'},
  {'Shrout and Fleiss(1979)','ShroutFleiss1979','Shrout and Fleiss 1979'},
  {'Williams(1991)','Williams1991','Williams 1991'}
}
-- The approved source already has the final formatted bibliography. Inline it
-- rather than depending on BibTeX to reformat the eight reference entries.
local function table_tex(b, n, caption)
  local headers = n==1 and {
    'Distribution', '$E[C]$', '$E[h(C)]$', '\\shortstack[r]{Emp.\\\\ exponent}',
    '\\shortstack[r]{Median\\\\ $A$ ratio}', 'Regime'
  } or {'$\\rho$', '\\shortstack[r]{Theoretical\\\\ SD(log)}',
    '\\shortstack[r]{Empirical\\\\ SD(log)}', '\\shortstack[r]{Median\\\\ $A$ ratio}',
    '\\shortstack[r]{Central 95\\%\\\\ $A$ range}'}
  local spec=n==1 and 'lrrrrl' or 'rrrrr'
  local rows={}
  assert(#b.bodies==1, 'Unexpected table bodies')
  for _,row in ipairs(b.bodies[1].body) do
    local cells={}
    for _,cell in ipairs(row.cells) do cells[#cells+1]=latex(cell.contents) end
    assert(#cells==#headers, 'Unexpected number of table cells')
    rows[#rows+1]=table.concat(cells,' & ')..' \\\\'
  end
  assert(#rows==(n==1 and 3 or 4),'Unexpected number of table rows')
  return '\\begin{table}[htbp]\n\\centering\n\\caption{'..caption..'}\\label{tab:'..n..'}\n'..
    '\\small\\setlength{\\tabcolsep}{3pt}\n\\begin{tabular}{@{}'..spec..'@{}}\n\\toprule\n'..
    table.concat(headers,' & ')..' \\\\\n\\midrule\n'..table.concat(rows,'\n')..'\n\\bottomrule\n\\end{tabular}\n\\end{table}'
end
local function label_of(b)
  if b.t=='Para' and b.content[1] and b.content[1].t=='Strong' then return str(b.content[1]) end
  return ''
end
local function strip_label(b) return inline(tail(b.content,3)) end
local function math_convert(doc)
  local count, labels=0,{}
  doc=doc:walk({Math=function(m)
    if m.mathtype~='DisplayMath' then return nil end
    count=count+1
    local t=m.text:gsub('^%s+', ''):gsub('%s+$', '')
    -- Preserve the existing numerical labels, including the three sublabels.
    -- Do not alter mathematical expressions other than their label placement.
    if t:find('(2a)',1,true) and t:find('(2b)',1,true) and t:find('(2c)',1,true) then
      local lines={}
      for line in t:gmatch('[^\n]+') do
        local formula,tag=line:match('^(.-)\\quad\\quad%((2[abc])%)')
        if formula then
          labels[#labels+1]=tag
          lines[#lines+1]=formula..'\\tag{'..tag..'}'
        end
      end
      assert(#lines==3,'Equation 2 layout changed')
      return pandoc.RawInline('latex','\\begin{gather*}\n'..table.concat(lines,'\\\\\n')..'\n\\end{gather*}')
    end
    local tag=t:match('\\quad\\quad%((%d+)%)') or t:match('\\qquad%((%d+)%)')
    if tag then
      local n
      t,n=t:gsub('\\quad\\quad%('..tag..'%)','')
      if n==0 then t,n=t:gsub('\\qquad%('..tag..'%)','') end
      assert(n==1,'Ambiguous equation label '..tag)
      labels[#labels+1]=tag
      return pandoc.RawInline('latex','\\begin{equation*}\n'..t..'\n\\tag{'..tag..'}\\label{eq:'..tag..'}\n\\end{equation*}')
    end
  end})
  assert(count==67,'Expected 67 displayed mathematical blocks, found '..count)
  assert(table.concat(labels,',')=='1,2a,2b,2c,3,4,5,6,7,8,9,10,11,12,13,14,15','Equation labels changed')
  io.stderr:write('PASS: 67 display blocks and all 17 equation labels retained.\n')
  return doc
end
function Pandoc(doc)
  local b=doc.blocks
  assert(str(b[2])=='Abstract' and starts(str(b[4]),'Keywords:'),'Unexpected front matter')
  assert(str(doc.meta.author)=='Mackson Ncube','Unexpected author')
  assert(str(b[1]):find('mightymetrika, LLC, Berkeley, California, USA',1,true),'Unexpected affiliation')
  assert(str(b[1]):find('macksonncube.stats@gmail.com',1,true),'Unexpected email')
  assert(str(b[1]):find('0009-0001-2826-7490',1,true),'Unexpected ORCID')
  local title=inline(doc.meta.title)
  local abstract=latex({b[3]})
  local keywords=strip_label(b[4]):gsub(';',',')
  doc=math_convert(doc)
  doc=doc:walk({Code=function(c)
    if c.text:match("^data%-raw/[%w_%.%-]+$") or c.text:match("^report/[%w_%.%-]+$") then
      return pandoc.RawInline("latex", "\\path{"..c.text.."}")
    end
  end})
  b=doc.blocks
  local out=pandoc.List()
  local preamble=[=[\documentclass[pdflatex,sn-mathphys-ay]{sn-jnl}
\usepackage{graphicx}
\usepackage{amsmath,amssymb,amsthm}
\usepackage{booktabs}
\usepackage{array}
\usepackage{xurl}
\setlength{\emergencystretch}{3em}
\newtheorem{gltheorem}{Theorem}
\newtheorem{glproposition}{Proposition}
\newtheorem*{glcorollary}{Corollary 3A}
\newtheorem*{glremark}{Remark}
\raggedbottom
\begin{document}
]=]
  out:insert(raw(preamble..'\\title{'..title..'}\n'..
    '\\author*[1]{\\fnm{Mackson} \\sur{Ncube}}\\email{macksonncube.stats@gmail.com}\n'..
    '\\affil*[1]{\\orgname{mightymetrika, LLC}, \\orgaddress{\\city{Berkeley}, \\state{California}, \\country{USA}}}\n'..
    '\\abstract{'..abstract..'}\n\\keywords{'..keywords..'}\n\\maketitle\n'..
    '\\noindent ORCID: \\url{https://orcid.org/0009-0001-2826-7490}\\par'))
  local i,figs,tables=5,0,0
  local env=nil
  local function close_env() if env then out:insert(raw('\\end{'..env..'}')); env=nil end end
  local function open_env(name, heading, para)
    assert(not env,'Nested theorem environment')
    env=name
    out:insert(raw('\\begin{'..name..'}['..heading..']'))
    out:insert(pandoc.Para(tail(para.content,3)))
  end
  local ends={
    gltheorem={'Consequently, a reinforcing proposal','The alignment determines whether','Thus contraction or expansion','An especially useful implication','The persistence-invariant mean'},
    glcorollary={'This share is interpreted'},
    glproposition={'Thus the stationary marginal'},
    glremark={'The step-specific opposing correction'}
  }
  while i<=#b do
    local v=b[i]; local s=str(v); local label=label_of(v)
    if env then for _,prefix in ipairs(ends[env]) do if starts(s,prefix) then close_env(); break end end end
    if v.t=='Header' then
      assert(not env,'Theorem not closed before '..s)
      if s=='References' then
        out:insert(raw('\\begin{thebibliography}{8}'))
        for j,r in ipairs(refs) do
          local entry=b[i+j]; assert(entry and entry.t=='Para','Unexpected bibliography entry')
          out:insert(raw('\\bibitem['..r[1]..']{'..r[2]..'}\n'..latex({entry})))
        end
        out:insert(raw('\\end{thebibliography}')); i=i+8
      elseif s=='Statements and Declarations' then out:insert(raw('\\section*{Statements and Declarations}'))
      elseif starts(s,'Appendix A.') then
        out:insert(raw('\\appendix\n\\section{Derivations for Theorems 1 and 2}'))
      elseif starts(s,'Appendix B.') then out:insert(raw('\\section{Proofs for Theorems 3--5}'))
      else
        local n=2
        assert(v.content[n] and v.content[n].t=='Space','Unexpected section number: '..s)
        v.content=tail(v.content,3)
        out:insert(v)
      end
    elseif starts(s,'{r publication-fig') then
      local n=tonumber(s:match('publication%-fig(%d)'))
      assert(n==figs+1 and label_of(b[i+1])=='Fig. '..n,'Unexpected figure/caption order')
      figs=n
      local opts=n==1 and 'width=0.95\\linewidth,height=0.78\\textheight,keepaspectratio' or 'width=0.90\\linewidth,height=0.62\\textheight,keepaspectratio'
      out:insert(raw('\\begin{figure}[htbp]\n\\centering\n\\includegraphics['..opts..']{Fig'..n..'.pdf}\n\\caption{'..strip_label(b[i+1])..'}\\label{fig:'..n..'}\n\\end{figure}'))
      i=i+1
    elseif v.t=='RawBlock' and starts(v.text,'\\needspace') then
      -- Word/Pandoc pagination hint; not needed for a floating Springer table.
    elseif label:match('^Table %d$') then
      local n=tonumber(label:match('%d+'))
      assert(n==tables+1 and b[i+1].t=='Table','Unexpected table/caption order')
      out:insert(raw(table_tex(b[i+1],n,strip_label(v)))); tables=n; i=i+1
    elseif label:match('^Theorem %d ') then
      open_env('gltheorem',label:match('%((.*)%)%.$'),v)
    elseif starts(label,'Proposition 1 ') then
      open_env('glproposition',label:match('%((.*)%)%.$'),v)
    elseif starts(label,'Corollary 3A ') then
      open_env('glcorollary',label:match('%((.*)%)%.$'),v)
    elseif starts(label,'Remark ') then
      -- Heading contains inline mathematics; use Pandoc for it.
      local heading=inline(v.content[1].content):match('^Remark %((.*)%)%.$')
      open_env('glremark',heading,v)
    else out:insert(v) end
    i=i+1
  end
  assert(not env and figs==5 and tables==2,'Incomplete manuscript layout')
  out:insert(raw('\\end{document}'))
  local text=latex(out)
  -- Keep short statements and their associated displays together. This is
  -- a pagination change only; no mathematical text is rewritten.
  text=replace_literal(text,'\nDefine\n\n\\[','\n\\begin{samepage}\nDefine\n\\nopagebreak[4]\n\n\\[')
  text=replace_literal(text,'\\]\n\nIn the regime of Theorem 1,','\\]\n\\end{samepage}\n\nIn the regime of Theorem 1,')
  text=replace_literal(text,'\\begin{glproposition}[stationary-ergodic growth exponent]','\\begin{samepage}\n\\begin{glproposition}[stationary-ergodic growth exponent]')
  text=replace_literal(text,'\\end{glproposition}','\\end{glproposition}\n\\end{samepage}')
  -- Replace the source's author-year text with references to the inlined entries.
  text=replace_literal(text,'(Shrout and Fleiss 1979; McGraw and Wong 1996)','\\citep{ShroutFleiss1979,McGrawWong1996}')
  for j=2,5 do
    local r=refs[j]
    text=replace_literal(text,'('..r[3]..')','\\citep{'..r[2]..'}')
  end
  text=replace_literal(text,'(Chatterjee and Firat 2007)','\\citep{ChatterjeeFirat2007}')
  text=replace_literal(text,'(see Williams 1991)','(see \\citealp{Williams1991})')
  text=replace_literal(text,'(see Williams 1991)','(see \\citealp{Williams1991})')
  io.stderr:write('PASS: five vector figure references, two editable tables, eight bibliography entries.\n')
  return pandoc.Pandoc({raw(text)})
end
