# UEFIファームウェア仕様書
* UEFIイメージのエントリポイント
  * `4.1.1. EFI_IMAGE_ENTRY_POINT` に以下の定義がされており、UefiMain()はこの仕様に則っていることがわかる
```c
typedef
EFI_STATUS
(EFIAPI *EFI_IMAGE_ENTRY_POINT) (
  IN EFI_HANDLE                  ImageHandle,
  IN EFI_SYSTEM_TABLE            *SystemTable
  );
```
* SystemTableの説明部分<br>
https://uefi.org/specs/UEFI/2.10/04_EFI_System_Table.html<br>
