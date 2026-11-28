# Portfólio acadêmico de C e MySQL

Versões revisadas de sete atividades sobre programação estruturada, banco de dados e controle de acesso.

- `c/` contém quatro programas independentes sobre operadores, laços, vetores e cálculo salarial didático. A leitura valida formato e limites. O cálculo salarial usa centavos e horas inteiras.
- `sql/` contém três laboratórios sobre consultas de RH, contas a receber e privilégios por função. Os registros são fictícios.

## Executar

Compile cada programa com C11. Exemplo com Zig:

```sh
zig cc -std=c11 -Wall -Wextra c/operadores.c -o operadores
```

Use MySQL 8.0.16 ou superior em ambiente de laboratório. No cliente MySQL, execute `source sql/funcionarios.sql` antes de `source sql/controle_acesso.sql`. O roteiro `sql/loja.sql` é independente. As funções de acesso não são atribuídas automaticamente a contas.

## Segurança e reaproveitamento

A validação de entrada em C pode ser reutilizada nos próximos exercícios. A modelagem de privilégios e o registro transacional podem servir de base para um laboratório de auditoria. O ajuste salarial automático do relatório original não está habilitado nesta versão.

Os documentos acadêmicos e capturas originais ficam fora desta publicação.

