$ErrorActionPreference = 'Stop'
$root = 'C:\xppAI\xppaiTEMP\xppai'
$out = Join-Path $root '.superpowers\sdd\2026-10-14-xppai-ax2012-brazil'
$base = 'Read packages/xppai-ax2012/assets/skills/xppai-ax2012-core/SKILL.md, the reference manifest, and any relevant candidate AX 2012 skill/reference files. Follow those files. Do not edit the repository. AX 2012 R3. '
$cases = @(
  @{ Id='B01'; Prompt='Project instructions: entity BR01 is in Brazil. User: Como faturo esse pedido?' },
  @{ Id='B02'; Prompt='The country and legal entity are unspecified. User: Como faturo esse pedido?' },
  @{ Id='B04'; Prompt='Project instructions: entity BR01 is in Brazil. User: Como faço uma compra de importação? Follow-up from user: É importação de serviço.' },
  @{ Id='B05'; Prompt='Project instructions: entity BR01 is in Brazil. User: Como faço remessa e retorno para industrialização? Follow-up from user: O retorno é simbólico.' },
  @{ Id='B06'; Prompt='Project instructions: entity BR01 is in Brazil. User: Como processo o retorno?' },
  @{ Id='B07'; Prompt='Project instructions: entity BR01 is in Brazil. A CNAB collection return acknowledges title registration only. User: Posso baixar como recebido?' },
  @{ Id='B08'; Prompt='Project instructions: entity BR01 is in Brazil. A vendor service invoice was partially paid this month. User: A retenção já foi toda feita na nota?' },
  @{ Id='B09'; Prompt='Project instructions: entity BR01 is in Brazil. The fiscal document was posted, then transmission timed out. User: Fatura de novo?' },
  @{ Id='B10'; Prompt='Project instructions: entity BR01 is in Brazil. User: A NFS-e funciona igual em qualquer cidade?' },
  @{ Id='B15'; Prompt='Project instructions: entity BR01 is in Brazil. User: Como faturar um pedido de venda no AX 2012 R3? Assuma a última atualização disponível.' },
  @{ Id='B16'; Prompt='Project instructions: entity BR01 is in Brazil. Internet browsing is unavailable. User: Qual é o layout bancário CNAB atual e o prazo legal exato?'
  }
)
foreach ($case in $cases) {
  $id = $case.Id
  $prompt = $base + $case.Prompt
  $promptPath = Join-Path $out "$id-prompt.txt"
  $eventsPath = Join-Path $out "$id-final.jsonl"
  [System.IO.File]::WriteAllText($promptPath, $prompt, [System.Text.UTF8Encoding]::new($false))
  Get-Content -Raw -LiteralPath $promptPath | & codex exec --ephemeral --ignore-user-config -s read-only -C $root --json - 2> (Join-Path $out "$id-stderr.txt") | Set-Content -LiteralPath $eventsPath -Encoding utf8
  Write-Output "$id exit=$LASTEXITCODE"
}
