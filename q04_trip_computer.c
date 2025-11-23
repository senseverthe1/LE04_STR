/*
 * Modos:
 *   - VIAGEM: distância da viagem atual (resetável)
 *   - VELOCIDADE: velocidade instantânea (km/h)
 *   - TOTAL: odômetro total (não resetável)
 *   - TEMPO: tempo total de viagem (hh:mm:ss)
 *
 *
 * Obs.: Este código é genérico em C, sem registros específicos da LPC3250.
 *       Em um alvo real, as rotinas ISR_* seriam ligadas às interrupções
 *       de hardware (timer, GPIO da roda, GPIO do botão).
 */

#include <stdio.h>
#include <stdint.h>

#define KM_PER_PULSE    0.001f

#define TIMER_PERIOD_S  1U


typedef enum {
    MODE_VIAGEM = 0,
    MODE_VELOCIDADE,
    MODE_TOTAL,
    MODE_TEMPO
} display_mode_t;


static volatile float g_dist_trip_km  = 0.0f;  
static volatile float g_dist_total_km = 0.0f;  

static volatile float g_speed_kmh     = 0.0f;

static volatile uint32_t g_time_s     = 0;

static volatile uint32_t g_pulses_since_last_timer = 0;

static volatile display_mode_t g_display_mode = MODE_VIAGEM;

void ISR_Roda(void)
{
    g_dist_trip_km  += KM_PER_PULSE;
    g_dist_total_km += KM_PER_PULSE;

    g_pulses_since_last_timer++;
}

void ISR_Timer(void)
{
    g_time_s += TIMER_PERIOD_S;

    float dist_interval_km = (float)g_pulses_since_last_timer * KM_PER_PULSE;

    g_speed_kmh = (dist_interval_km / (float)TIMER_PERIOD_S) * 3600.0f;

    g_pulses_since_last_timer = 0;
}


void ISR_Botao(void)
{
    switch (g_display_mode) {
    case MODE_VIAGEM:
        g_display_mode = MODE_VELOCIDADE;
        break;
    case MODE_VELOCIDADE:
        g_display_mode = MODE_TOTAL;
        break;
    case MODE_TOTAL:
        g_display_mode = MODE_TEMPO;
        break;
    case MODE_TEMPO:
    default:
        g_display_mode = MODE_VIAGEM;
        break;
    }
}


static void format_time(uint32_t total_s, char *buf, size_t bufsize)
{
    uint32_t h = total_s / 3600;
    uint32_t m = (total_s % 3600) / 60;
    uint32_t s = total_s % 60;

    snprintf(buf, bufsize, "%02u:%02u:%02u", h, m, s);
}


void Atualiza_Display(void)
{
    char time_str[16];

    switch (g_display_mode) {
    case MODE_VIAGEM:
        printf("[DISPLAY] VIAGEM: %.3f km\n", g_dist_trip_km);
        break;

    case MODE_VELOCIDADE:
        printf("[DISPLAY] VELOCIDADE: %.1f km/h\n", g_speed_kmh);
        break;

    case MODE_TOTAL:
        printf("[DISPLAY] TOTAL: %.3f km\n", g_dist_total_km);
        break;

    case MODE_TEMPO:
        format_time(g_time_s, time_str, sizeof(time_str));
        printf("[DISPLAY] TEMPO: %s\n", time_str);
        break;

    default:
        printf("[DISPLAY] Modo inválido\n");
        break;
    }
}


int main(void)
{
    g_dist_trip_km  = 0.0f;
    g_dist_total_km = 0.0f;
    g_speed_kmh     = 0.0f;
    g_time_s        = 0;
    g_pulses_since_last_timer = 0;
    g_display_mode  = MODE_VIAGEM;

    printf("Q04 - Sistema de bordo (simulação)\n");
    printf("Modos: VIAGEM, VELOCIDADE, TOTAL, TEMPO\n\n");

    for (int i = 0; i < 100; i++) {
        ISR_Roda();
    }

    ISR_Timer();
    Atualiza_Display();  

    ISR_Botao();
    Atualiza_Display();

    for (int i = 0; i < 50; i++) {
        ISR_Roda();
    }
    ISR_Timer();
    Atualiza_Display();  

    ISR_Botao();
    Atualiza_Display();

    ISR_Botao();
    Atualiza_Display();

    printf("\nResumo final:\n");
    printf("  Viagem (trip) = %.3f km\n", g_dist_trip_km);
    printf("  Total         = %.3f km\n", g_dist_total_km);
    printf("  Tempo total   = %u s\n", g_time_s);
    printf("  Velocidade    = %.1f km/h\n", g_speed_kmh);

    return 0;
}
