# Exercício: Correção e Refatoração do Data Source `aws_ami` e Parametrização

## Objetivo
Diagnosticar e corrigir os erros semânticos no bloco `data "aws_ami" "ubuntu"` em `main.tf`, validar o comportamento em tempo de execução com `terraform plan`, e utilizar os arquivos `variables.tf` e `outputs.tf` para tornar a configuração reutilizável e observável.

## Requisitos
1. **Corrigir o filtro do `data "aws_ami"`:**
   - Consulte a documentação oficial do data source `aws_ami` e da API `DescribeImages` da AWS para identificar qual é a chave de filtro (`name`) correta para buscar uma AMI pelo seu nome (`ubuntu/images/...`).
2. **Verificar o `owners` oficial da Canonical:**
   - Pesquise na documentação oficial da Canonical (Ubuntu Cloud Images) ou nos tutoriais oficiais da HashiCorp qual é o ID de conta AWS oficial da Canonical e substitua o valor incorreto em `owners`.
   - Reflita sobre o risco de segurança (supply chain) ao utilizar um ID de proprietário não verificado.
3. **Validar em duas camadas:**
   - Execute `terraform validate` para confirmar a validade sintática.
   - Execute `terraform plan` (com credenciais AWS configuradas) e observe como o data source é resolvido em tempo de planejamento, verificando se a AMI correta é encontrada na região `sa-east-1`.
4. **Parametrizar e expor saídas:**
   - Mova valores fixos (como a região da AWS, o tipo da instância e o nome da tag) para declarações de entrada em `variables.tf`, utilizando descrições e tipos explícitos.
   - Exponha em `outputs.tf` o ID da AMI resolvida pelo data source e o IP público (ou ID) da instância declarada.

## Documentação Oficial de Referência
- Terraform Registry — Data Source `aws_ami`: https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/ami
- AWS EC2 API — `DescribeImages` (filtros suportados): https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_DescribeImages.html
- Canonical / Ubuntu — Finding Ubuntu Images on AWS: https://documentation.ubuntu.com/aws/aws-how-to/instances/find-ubuntu-images/
- Terraform — Input Variables: https://developer.hashicorp.com/terraform/language/values/variables
- Terraform — Output Values: https://developer.hashicorp.com/terraform/language/values/outputs
- Terraform — `terraform plan` e Debugging (`TF_LOG`): https://developer.hashicorp.com/terraform/cli/commands/plan
