# BaselScript: справочник. H. Безопасность и криптография

Метки: **[док]** FOR_AI/semantics/12_security_crypto.md, **[контракт]** `actions.def`. Запуском в нашем сеансе не проверялось.

Два разных уровня, не смешивать: `CRYPTO_*` (шифрование данных приложения) и `SQL_SECURITY_*` (состояние безопасности интерпретатора, работает с системной базой `baselscript.db`, `db_use` не нужен).

## CRYPTO_*
| Команда | Синтаксис | Результат |
|---|---|---|
| CRYPTO_ENCRYPT | `CRYPTO_ENCRYPT value=<v> key=<k> OUTPUT(#out)` | `#_crypto_result` ("1" = успех), `#_crypto_error` |
| CRYPTO_DECRYPT | `CRYPTO_DECRYPT value=<v> key=<k> OUTPUT(#out)` | то же |
| CRYPTO_FILTER_CSV | `CRYPTO_FILTER_CSV input=A.csv output=B.csv dir=#_directory_files key=#k query=#q columns=#cols` | `#_crypto_filter_result`, `#_crypto_filter_error` |
| CRYPTO_REKEY_DATABASE | перешифровка полей базы новым ключом | `#_crypto_rekey_result`, `#_crypto_rekey_count`, `#_crypto_rekey_error` |
Непустой `OUTPUT` не доказывает успех: всегда проверять `#_crypto_result`. Мастер-пароль не хранить в открытом виде: проверять расшифровкой известного контрольного значения. Перед `REKEY` делать копию базы. [док]

## SQL_SECURITY_*
`SQL_SECURITY_ADD_PROTECTED_SCRIPT master=<s> script=<s> OUTPUT(#x)`, `..._SET_PROTECTED_SCRIPTS`, `..._INIT_PROTECTED_SCRIPTS OUTPUT(#x)`, `..._IS_UNLOCKED`, `..._NEEDS_ACCESS_KEY`, `..._ACCESS_ENABLED`, `..._VERIFY_ACCESS_KEY`, `..._SET_ACCESS_KEY`, `..._CHANGE_ACCESS_KEY`, `..._DISABLE_ACCESS_KEY`. Параметры, кроме отмеченных, в документации не описаны. Перед любой `SQL_*` проверяются права скрипта (`CheckSqlAccess`). [код]
