# 第二题 Text Mining 实现方案

Implement code to perform the following tasks:

1. [Collect](https://biopython.org/docs/1.76/api/Bio.Entrez.html) Pubmed medline abstracts on "medulloblastoma" published by any author with surname "Shih" between 2010 and 2020. Save the data to disk as a CSV table.
2. Import the CSV table and build a SQLite database.
3. Obtain the PMIDs and titles of publications that mention the *MYC* gene in the abstract.

## 筛选条件（SQL 伪代码）

1 3 可以写成 SQL 伪代码理解。2 非常容易理解，不解释。

```sql
-- 1. 收集符合主题、日期和作者条件的 PubMed 记录，保存为 CSV
SELECT p.pmid, p.title, p.abstract
FROM pubmed_records AS p
WHERE MATCHES_PUBMED_TOPIC(p, 'medulloblastoma')
  AND p.publication_date BETWEEN '2010-01-01' AND '2020-12-31'
  AND EXISTS (
      SELECT 1
      FROM pubmed_authors AS a
      WHERE a.pmid = p.pmid AND LOWER(a.last_name) = 'shih'
  );

-- 2. 将 CSV 导入 SQLite 的 articles 表，再筛选摘要并导出 TSV
SELECT pmid, title
FROM articles
WHERE MATCHES_REGEX(abstract, '\bMYC\b')
ORDER BY CAST(pmid AS INTEGER);
```

第一段的表名和两个 `MATCHES_*` 函数用于表达逻辑。实际实现中，PubMed 负责主题和日期检索，Python 核对作者姓氏。导入 SQLite 后，Python 对读取出来的摘要做正则匹配。

```mermaid
flowchart TD
    A[PubMed ESearch 检索 PMID] --> B[EFetch 分批获取记录 XML]
    B --> C[核对作者姓氏并提取标题和摘要]
    C --> D[写入 articles.csv]
    D --> E[从 CSV 导入 SQLite]
    E --> F[读取摘要并匹配 MYC]
    F --> G[输出 myc_articles.tsv]
```

## 1. 检索 PubMed 并保存 CSV

用 Biopython 的 `Bio.Entrez` 调用 PubMed E-utilities。`ESearch` 用下面的查询获取 PMID，`EFetch` 按批返回 XML。

```text
medulloblastoma AND Shih[au] AND 2010/01/01:2020/12/31[dp]
```

下面的示例用 `ESearch` 取最多 20 个 PMID，再用一次 `EFetch` 取回这些 PMID 对应的记录。运行前把示例邮箱换成自己的联系邮箱。

```python
from Bio import Entrez

Entrez.email = "your_email@example.com"
# query 是 Python str，内容遵循 PubMed 检索语法：AND 连接条件，
# [au] 指作者字段，[dp] 指发表日期字段，冒号连接日期范围的两端。
query = "medulloblastoma AND Shih[au] AND 2010/01/01:2020/12/31[dp]"

with Entrez.esearch(db="pubmed", term=query, retmax=20) as handle:
    search_result = Entrez.read(handle)

total_hits = int(search_result["Count"])
pmids = search_result["IdList"]

if pmids:
    with Entrez.efetch(db="pubmed", id=",".join(pmids), retmode="xml") as handle:
        pubmed_xml = handle.read()
```

`Count` 是查询的总命中数，`IdList` 是本次返回的 PMID。完整实现会按 `retstart` 和 `retmax` 分页取完 PMID，再分批获取 XML。作者姓氏核对和 CSV 导出接在 XML 解析之后。[Biopython `Bio.Entrez` API 文档](https://biopython.org/docs/latest/api/Bio.Entrez.html)

- `medulloblastoma` 使用 PubMed 的默认主题映射。`[dp]` 按发表日期查询，范围包含 2010 和 2020 两年。
- `Shih[au]` 用于检索候选记录。拿到 XML 后，遍历所有作者，要求至少一个 `LastName` 与 `Shih` 完全一致，比较时忽略大小写。
- CSV 包含 `pmid`、`title`、`abstract` 三列。提取时保留标题和摘要中的内联标记所包裹的文字，多段摘要按原顺序拼接。无摘要的记录保留在 CSV，摘要列为空。使用 Python 的 `csv` 模块处理逗号、引号和换行。

[PubMed 检索帮助](https://pubmed.ncbi.nlm.nih.gov/help/) · [NCBI E-utilities 文档](https://www.ncbi.nlm.nih.gov/books/NBK25501/)

## 2. 从 CSV 建立 SQLite 数据库

使用 `csv.DictReader` 重新读取 `articles.csv`，用标准库 `sqlite3` 在一个事务中导入 `articles` 表。表包含 `pmid TEXT PRIMARY KEY`、`title TEXT` 和 `abstract TEXT`。每次运行重建这张表，使数据库反映当次 CSV 的内容。导入后核对表行数与 CSV 数据行数。

## 3. 筛选摘要并导出 TSV

从 SQLite 读取摘要，用区分大小写的正则 `\bMYC\b` 匹配独立基因符号。它会命中 `MYC`、`MYC-driven` 和 `c-MYC`，也会跳过 `MYCN`、`MYCL` 及 `mycobacterium`。这个规则把大写基因符号作为筛选口径。运行后人工抽查命中的上下文，以及 `c-Myc` 等大小写变体是否带来实质漏检，再决定是否扩展规则。

最终输出 UTF-8 编码的 `myc_articles.tsv`，表头为 `pmid` 和 `title`，使用 Tab 分列。按 PMID 数值升序输出，便于复核。检查每个输出 PMID 都能在数据库中找到、对应摘要满足匹配条件，并确认结果无重复。CSV 和 SQLite 文件供中间步骤核对，TSV 是题目指定的结果文件。
