################################################################################
# Automatically-generated file. Do not edit!
################################################################################

# Add inputs and outputs from these tool invocations to the build variables 
C_SRCS += \
../source/tasks/actuator_task.c \
../source/tasks/esp_comm_task.c \
../source/tasks/sensor_task.c 

C_DEPS += \
./source/tasks/actuator_task.d \
./source/tasks/esp_comm_task.d \
./source/tasks/sensor_task.d 

OBJS += \
./source/tasks/actuator_task.o \
./source/tasks/esp_comm_task.o \
./source/tasks/sensor_task.o 


# Each subdirectory must supply rules for building sources it contributes
source/tasks/%.o: ../source/tasks/%.c source/tasks/subdir.mk
	@echo 'Building file: $<'
	@echo 'Invoking: MCU C Compiler'
	arm-none-eabi-gcc -D__REDLIB__ -DCPU_MCXC444VLH -DCPU_MCXC444VLH_cm0plus -DSERIAL_PORT_TYPE_UART=1 -DSDK_DEBUGCONSOLE=1 -DCR_INTEGER_PRINTF -DPRINTF_FLOAT_ENABLE=0 -DSDK_DEBUGCONSOLE_UART -DSDK_OS_FREE_RTOS -D__MCUXPRESSO -D__USE_CMSIS -DDEBUG -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\board" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\source" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\drivers" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\CMSIS" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\CMSIS\m-profile" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\utilities" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\utilities\debug_console\config" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\device" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\device\periph2" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\utilities\debug_console" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\component\serial_manager" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\component\lists" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\utilities\str" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\component\uart" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\freertos\freertos-kernel\include" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\freertos\freertos-kernel\portable\GCC\ARM_CM0" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\freertos\freertos-kernel\template" -I"C:\Users\86178\Documents\MCUXpressoIDE_25.6.136\workspace\Group_Project\freertos\freertos-kernel\template\ARM_CM0" -O0 -fno-common -g3 -gdwarf-4 -Wall -c -ffunction-sections -fdata-sections -fno-builtin -fmerge-constants -fmacro-prefix-map="$(<D)/"= -mcpu=cortex-m0plus -mthumb -D__REDLIB__ -fstack-usage -specs=redlib.specs -MMD -MP -MF"$(@:%.o=%.d)" -MT"$(@:%.o=%.o)" -MT"$(@:%.o=%.d)" -o "$@" "$<"
	@echo 'Finished building: $<'
	@echo ' '


clean: clean-source-2f-tasks

clean-source-2f-tasks:
	-$(RM) ./source/tasks/actuator_task.d ./source/tasks/actuator_task.o ./source/tasks/esp_comm_task.d ./source/tasks/esp_comm_task.o ./source/tasks/sensor_task.d ./source/tasks/sensor_task.o

.PHONY: clean-source-2f-tasks

