
class Program
{
  static void Main(string[] args)
  {

    double[] dailyReturns =
    {
      0, 0, -0.006253657, -0.00361612, -0.004777986,
     -0.026842209, 0.000095331, 0, 0, -0.004793408
    };

    double twrResult = CalculateTWR(dailyReturns);
    Console.WriteLine(twrResult);
  }
  public static double CalculateTWR(double[] dailyReturns)
  {
    double totalTwr = 1;
    foreach (double r in dailyReturns)
    {

      totalTwr *= (1 + r);
    }
    return totalTwr - 1;
  }
}
