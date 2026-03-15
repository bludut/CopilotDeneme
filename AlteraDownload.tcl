# Altera (Intel) FPGA için bit dosyası yükleme TCL scripti
# Quartus Prime TCL komutları kullanılır
# Kullanıcı, bit dosyası yolunu ve cihaz indexini değiştirebilir

set device_index 1         ;# FPGA zincir sırası (0, 1, 2, ...)
set bit_file "path/to/your/file.sof"

# Donanım bağlantısını aç
set hardware_name [lindex [get_hardware_names] 0]
set hardware [get_hardware_names $hardware_name]
open_hardware -hardware_name $hardware

# Cihazı seç
set device [lindex [get_device_names -hardware_name $hardware] $device_index]

# Bit dosyasını yükle
program_device -hardware_name $hardware -device_name $device -operation "P;${bit_file}"

# Donanım bağlantısını kapat
close_hardware -hardware_name $hardware
