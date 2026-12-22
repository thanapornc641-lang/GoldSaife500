
#property strict
#property version "1.00"
#property description "GoldSafe500 - XAUUSD MT5"

#include <Trade/Trade.mqh>

CTrade trade;

//--- Risk settings
input double RiskPercent = 0.5;
input double DailyLossLimit = 1.0;
input double WeeklyLossLimit = 3.0;
input double MaxDrawdown = 5.0;

//--- Strategy settings
input int FastEMA = 20;
input int SlowEMA = 50;
input int TrendEMA = 200;
input int ATRPeriod = 14;

input double ATRMultiplier = 1.5;
input double RewardRisk = 2.0;

input ulong MagicNumber = 26012201;

//--- Indicator handles
int hFastEMA;
int hSlowEMA;
int hTrendEMA;
int hATR;

//--- Initialization
int OnInit()
{
   hFastEMA = iMA(_Symbol, PERIOD_M15,
                  FastEMA, 0, MODE_EMA, PRICE_CLOSE);

   hSlowEMA = iMA(_Symbol, PERIOD_M15,
                  SlowEMA, 0, MODE_EMA, PRICE_CLOSE);

   hTrendEMA = iMA(_Symbol, PERIOD_H1,
                   TrendEMA, 0, MODE_EMA, PRICE_CLOSE);

   hATR = iATR(_Symbol, PERIOD_M15, ATRPeriod);

   if(hFastEMA == INVALID_HANDLE ||
      hSlowEMA == INVALID_HANDLE ||
      hTrendEMA == INVALID_HANDLE ||
      hATR == INVALID_HANDLE)
   {
      Print("Indicator initialization failed");
      return INIT_FAILED;
   }

   trade.SetExpertMagicNumber(MagicNumber);

   Print("GoldSafe500 initialized");

   return INIT_SUCCEEDED;
}

//--- Release indicators
void OnDeinit(const int reason)
{
   IndicatorRelease(hFastEMA);
   IndicatorRelease(hSlowEMA);
   IndicatorRelease(hTrendEMA);
   IndicatorRelease(hATR);
}

//--- Main function
void OnTick()
{
   // Trading logic will be added in the next step.
}
