// project_config.h
#ifndef PROJECT_CONFIG_H
#define PROJECT_CONFIG_H

#include "FreeRTOS.h"
#include "task.h"
#include "queue.h"
#include "semphr.h"
#include "board.h"
#include "fsl_gpio.h"
#include "fsl_lpuart.h"
#include <string.h>

// 硬件配置
#define LED_GPIO          GPIOC
#define LED_PIN           1U
#define BUZZER_GPIO       GPIOC
#define BUZZER_PIN        2U

// UART配置 - 使用板载定义的UART
#define ESP32_UART        LPUART0
#define ESP32_UART_CLK    kCLOCK_Lpuart0

// 数据结构定义
typedef struct {
    float temperature;
    float humidity;
    uint32_t distance;
    uint32_t light;
} SensorData_t;

typedef struct {
    uint8_t led_cmd;
    uint8_t buzzer_cmd;
} GPTCommand_t;

// 全局变量声明
extern QueueHandle_t xSensorQueue;
extern QueueHandle_t xGPTQueue;
extern SemaphoreHandle_t xUARTMutex;
extern SemaphoreHandle_t xUltrasonicSemaphore;

// 函数声明
void Send_To_ESP32(const char *data);
int Receive_From_ESP32(char *buffer, uint32_t size);
void Parse_GPT_Response(const char *json, GPTCommand_t *cmd);
uint32_t Read_Light_Sensor(void);
void Read_DHT11_From_ESP32(float *temp, float *humidity);
uint32_t Get_Ultrasonic_Distance(void);
void Calculate_Distance(void);
void Ultrasonic_ISR(void);

#endif
