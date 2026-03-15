# CopilotDeneme

Bu projede Vivado ve Altera (Intel) FPGA'lar için otomatik programlama scriptleri bulunmaktadır.

## Dosyalar

### Download.tcl
Vivado ortamında Xilinx FPGA'ya MCS dosyası yüklemek için kullanılır. Script başında `chain_index` ile FPGA zincir sırası ve `mcs_file` ile yüklenecek dosya yolu ayarlanabilir.

### run_download.bat
Vivado'nun batch modunda Download.tcl dosyasını çalıştırmak için kullanılır. Vivado'nun kurulu olduğu dizin dosya içinde güncellenmelidir.

### AlteraDownload.tcl
Quartus Prime ortamında Altera (Intel) FPGA'ya .sof (bitstream) dosyası yüklemek için kullanılır. Script başında `device_index` ile FPGA zincir sırası ve `bit_file` ile yüklenecek dosya yolu ayarlanabilir.

### run_altera_download.bat
Quartus Prime'ın batch modunda AlteraDownload.tcl dosyasını çalıştırmak için kullanılır. Quartus'un kurulu olduğu dizin dosya içinde güncellenmelidir.

## Kullanım
- Scriptlerde ilgili dosya yolları ve cihaz indeksleri kullanıcı tarafından düzenlenmelidir.
- .bat dosyaları ile scriptler kolayca çalıştırılabilir.

## Notlar
- Scriptler otomasyon ve kolay programlama amacıyla hazırlanmıştır.
- Her iki platformda da batch modda çalıştırma desteği vardır.
