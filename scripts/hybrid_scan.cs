using System;
using System.Diagnostics;

class HybridScan
{
    static int Main(string[] args)
    {
        int N = args.Length > 0 ? int.Parse(args[0]) : 1000000;
        int Y0 = 5000;
        Console.WriteLine("N=" + N + " Y0=" + Y0);
        var sw = Stopwatch.StartNew();

        // smallest prime factor
        int[] spf = new int[N + 1];
        for (int i = 0; i <= N; i++) spf[i] = i;
        for (int p = 2; (long)p * p <= N; p++)
        {
            if (spf[p] == p)
                for (long m = (long)p * p; m <= N; m += p)
                    if (spf[m] == m) spf[m] = p;
        }
        Console.WriteLine("spf " + sw.Elapsed.TotalSeconds.ToString("F1"));

        float[] h = new float[N + 1];
        float[] a = new float[N + 1];
        h[1] = 1f; a[1] = 1f;
        for (int n = 2; n <= N; n++)
        {
            int x = n;
            double val = 1.0, aval = 1.0;
            while (x > 1)
            {
                int p = spf[x];
                int e = 0;
                while (x % p == 0) { x /= p; e++; }
                double pe = Math.Pow(p, e);
                if (p == 2)
                {
                    val *= 1.0 / pe;
                    aval *= 1.0 / pe;
                }
                else
                {
                    val *= (-1.0 / (p - 1)) / pe;
                    aval *= (1.0 / (p - 1)) / pe;
                }
            }
            h[n] = (float)val;
            a[n] = (float)aval;
        }
        Console.WriteLine("h/a " + sw.Elapsed.TotalSeconds.ToString("F1"));

        // exact A,V up to Y0
        int M = Math.Min(Y0, N);
        int[] mu = new int[M + 1];
        for (int i = 0; i <= M; i++) mu[i] = 1;
        mu[0] = 0;
        bool[] isp = new bool[M + 1];
        for (int i = 0; i <= M; i++) isp[i] = true;
        if (M >= 0) isp[0] = false;
        if (M >= 1) isp[1] = false;
        for (int p = 2; p <= M; p++)
            if (isp[p])
            {
                for (int m = p; m <= M; m += p)
                {
                    if (m != p) isp[m] = false;
                    mu[m] = -mu[m];
                }
                for (long m = (long)p * p; m <= M; m += (long)p * p) mu[m] = 0;
            }
        double[] Aex = new double[M + 1];
        double[] Vex = new double[M + 1];
        for (int y = 1; y <= M; y++)
        {
            double s = 0;
            for (int j = 1; j <= y; j++) if (mu[j] != 0) s += mu[j] / (double)j;
            Aex[y] = s;
            double v = 0;
            for (int j = 1; j <= y; j++) if (mu[j] != 0) v += mu[j] / (double)j * Math.Log(y / (double)j);
            Vex[y] = v;
        }
        Console.WriteLine("A/V exact " + sw.Elapsed.TotalSeconds.ToString("F1"));

        float[] Vt = new float[N + 1];
        float[] At = new float[N + 1];
        for (int y = 1; y <= N; y++)
        {
            if (y <= M)
            {
                Vt[y] = (float)Math.Abs(Vex[y] - 1.0);
                At[y] = (float)Math.Abs(Aex[y]);
            }
            else
            {
                double ly = Math.Log(y);
                double cv = 1.0 / 389.0;
                double ca = y >= 96955 ? 1.0 / 69.0 : (y >= 24270 ? 1.0 / 40.0 : (y >= 3470 ? 1.0 / 25.0 : 1.0 / 12.0));
                Vt[y] = (float)(cv / ly);
                At[y] = (float)(ca / ly);
            }
        }
        Console.WriteLine("tables " + sw.Elapsed.TotalSeconds.ToString("F1"));

        double[] CV = new double[N + 1];
        double[] CA = new double[N + 1];
        for (int r = 1; r <= N; r++)
        {
            double ar = a[r];
            if (ar == 0) continue;
            int L = N / r;
            for (int q = 1; q <= L; q++)
            {
                int d = r * q;
                CV[d] += ar * Vt[q];
                CA[d] += ar * At[q];
            }
        }
        Console.WriteLine("conv " + sw.Elapsed.TotalSeconds.ToString("F1"));

        double[] H = new double[N + 1];
        for (int i = 1; i <= N; i++) H[i] = H[i - 1] + h[i];
        double best = -1; int arg = 0;
        for (int D = 5000; D <= N; D++)
        {
            double den = H[D] - 1.0;
            if (den <= 0) continue;
            double err = CV[D] + Math.Log(D) * CA[D];
            double ratio = err / den;
            if (ratio > best) { best = ratio; arg = D; }
        }
        Console.WriteLine("max ratio " + best.ToString("R") + " at D=" + arg);
        Console.WriteLine("total " + sw.Elapsed.TotalSeconds.ToString("F1"));
        return 0;
    }
}
